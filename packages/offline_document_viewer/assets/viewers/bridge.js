/* Dart ↔ JS köprüsü — tüm görüntüleyici kabukları bunu paylaşır.
 *
 * Belge byte'larını almanın iki yolu var ve hangisinin çalıştığı platforma
 * bağlı:
 *
 *   1. `fetch('./doc.bin')` — Android'de WebViewAssetLoader gerçek bir https
 *      origin verdiği için sorunsuz.
 *   2. Dart'ın parça parça gönderdiği base64 — iOS'ta `file://` origin'inden
 *      `fetch` CORS tarafından engelleniyor. `allowFileAccessFromFileURLs`
 *      açmak yerine byte'ları köprüden geçiriyoruz: güvenlik ayarını
 *      gevşetmeden aynı sonuç.
 *
 * Kabuk hangisinin kullanıldığını bilmez; yalnızca `Bridge.start(render)`
 * çağırır ve byte'lar geldiğinde render eder.
 */
(function (global) {
  'use strict';

  const handlers = Object.create(null);
  let onBytes = null;
  const chunks = [];
  let expectedBytes = 0;
  let isEditing = false;
  let editedId = null;

  function toDart(type, payload) {
    const message = JSON.stringify({ type: type, payload: payload || {} });
    if (global.flutter_inappwebview && global.flutter_inappwebview.callHandler) {
      global.flutter_inappwebview.callHandler('evrak', message);
    }
  }

  function fail(code, detail) {
    toDart('error', { code: code, detail: String(detail || '') });
  }

  /* base64 → Uint8Array. atob tek seferde büyük dizgede yavaş; parçalar
     zaten küçük geldiği için parça başına dönüştürüyoruz. */
  function decodeChunk(base64) {
    const binary = global.atob(base64);
    const out = new Uint8Array(binary.length);
    for (let i = 0; i < binary.length; i++) {
      out[i] = binary.charCodeAt(i);
    }
    return out;
  }

  function assemble() {
    let total = 0;
    for (let i = 0; i < chunks.length; i++) {
      total += chunks[i].length;
    }
    const merged = new Uint8Array(total);
    let offset = 0;
    for (let i = 0; i < chunks.length; i++) {
      merged.set(chunks[i], offset);
      offset += chunks[i].length;
    }
    chunks.length = 0;
    return merged;
  }

  async function deliver(bytes) {
    try {
      await onBytes(bytes);
    } catch (e) {
      fail('render_failed', (e && e.stack) || e);
    }
  }

  /* The engines write the place of a paragraph in the file as data-p. One that
     goes on on the next page is there twice; the app needs its whole text. */
  function sendEditTap(target) {
    const tapped = target.closest && target.closest('[data-p]');
    if (!tapped) {
      if (showsSomething(target)) {
        toDart('editTap', { id: '', text: '' });
      }
      return;
    }
    editedId = tapped.getAttribute('data-p');
    const text = markEdited().map(function (element) {
      return element.textContent;
    }).join('');
    toDart('editTap', { id: editedId, text: text });
  }

  /** True for a header, picture or chart, false for an empty place. */
  function showsSomething(target) {
    if (target.closest && target.closest('img, svg, canvas')) {
      return true;
    }
    return Array.prototype.some.call(target.childNodes, function (node) {
      return node.nodeType === 3 && node.nodeValue.trim() !== '';
    });
  }

  /** Marks the paragraph that is being changed, and returns its elements. */
  function markEdited() {
    const elements = [];
    global.document.querySelectorAll('[data-p]').forEach(function (element) {
      const isEdited = element.getAttribute('data-p') === editedId;
      element.classList.toggle('editing-now', isEdited);
      if (isEdited) {
        elements.push(element);
      }
    });
    return elements;
  }

  /* The keyboard takes a part of the page. The next frame, because the shells
     fit the page to its new size first. */
  global.addEventListener('resize', function () {
    global.requestAnimationFrame(function () {
      const edited = global.document.querySelector('.editing-now');
      if (edited) {
        edited.scrollIntoView({ block: 'nearest', inline: 'nearest' });
      }
    });
  });

  handlers.editMode = function (payload) {
    isEditing = !!payload.on;
    global.document.documentElement.classList.toggle('editing', isEditing);
    editedId = null;
    markEdited();
  };

  const Bridge = {
    /** Dart'tan gelen mesaj tipine dinleyici bağlar. */
    on: function (type, handler) {
      handlers[type] = handler;
    },

    /** Dart'a mesaj gönderir. */
    send: function (type, payload) {
      // A changed document has new elements.
      if (type === 'rendered' && editedId !== null) {
        markEdited();
      }
      toDart(type, payload);
    },

    /** Dart'ın çağırdığı tek giriş noktası. */
    receive: function (raw) {
      let message;
      try {
        message = typeof raw === 'string' ? JSON.parse(raw) : raw;
      } catch (e) {
        return fail('bad_message', e);
      }

      switch (message.type) {
        case 'bytesBegin':
          chunks.length = 0;
          expectedBytes = message.payload.total || 0;
          return;

        case 'bytesChunk':
          chunks.push(decodeChunk(message.payload.data));
          return;

        case 'bytesEnd': {
          const bytes = assemble();
          if (expectedBytes && bytes.length !== expectedBytes) {
            return fail(
              'transfer_incomplete',
              bytes.length + ' / ' + expectedBytes
            );
          }
          return void deliver(bytes);
        }

        default: {
          const handler = handlers[message.type];
          if (handler) {
            try {
              handler(message.payload || {});
            } catch (e) {
              fail('handler_failed', (e && e.stack) || e);
            }
          }
        }
      }
    },

    /**
     * Kabuk hazır olduğunda çağrılır.
     *
     * Önce doğrudan `fetch` denenir (Android yolu); engellenirse Dart'a
     * "byte'ları sen gönder" denir (iOS yolu). Hangi yolun kullanıldığı
     * Dart tarafında ölçülüyor.
     */
    start: function (render) {
      onBytes = render;
      global.fetch('./doc.bin')
        .then(function (response) {
          if (!response.ok) {
            throw new Error('HTTP ' + response.status);
          }
          return response.arrayBuffer();
        })
        .then(function (buffer) {
          toDart('transport', { mode: 'fetch' });
          return deliver(new Uint8Array(buffer));
        })
        .catch(function () {
          // file:// origin'inde fetch engelli — köprüden bekle.
          toDart('transport', { mode: 'bridge' });
          toDart('needBytes', {});
        });

      /* Belgeye dokunmak kabuğu açıp kapatıyor — okurken metin kahraman,
         gerektiğinde kontroller geri geliyor. Seçim yapılıyorsa sinyal
         gönderilmiyor; kullanıcı metin seçerken kabuk zıplamamalı. */
      global.document.addEventListener('click', function (event) {
        const selection = global.getSelection();
        if (selection && String(selection).length > 0) {
          return;
        }
        toDart('toggleChrome', {});
      });

      /* While editing, before the page gets the click: the charts of a slide
         keep it to themselves. */
      global.document.addEventListener('click', function (event) {
        if (isEditing) {
          event.preventDefault();
          event.stopPropagation();
          sendEditTap(event.target);
        }
      }, true);

      toDart('ready', {});
    }
  };

  /* Search, the same for every shell: the shell finds the places, this walks
     through them and tells Dart which one is shown. */
  let hits = [];
  let current = -1;

  function show(index) {
    if (hits[current]) {
      hits[current].classList.remove('current');
    }
    current = index;
    const hit = hits[current];
    if (hit) {
      hit.classList.add('current');
      hit.scrollIntoView({ block: 'center', inline: 'nearest' });
    }
    toDart('searchResult', { hits: hits.length, current: current });
  }

  /** Lower case that keeps the length, so positions stay valid. The Turkish
      dotted I is the one letter that would become two characters. */
  Bridge.fold = function (text) {
    return String(text || '').replace(/\u0130/g, 'i').toLowerCase();
  };

  /** Takes the elements that match the search and shows the first one. */
  Bridge.setHits = function (elements) {
    hits.forEach(function (hit) {
      hit.classList.remove('current');
    });
    hits = Array.prototype.slice.call(elements);
    current = -1;
    show(hits.length ? 0 : -1);
  };

  /** Marks every occurrence of [text] inside [root]. */
  Bridge.searchText = function (root, text) {
    const query = Bridge.fold(text);
    root.querySelectorAll('mark.hit').forEach(function (mark) {
      const parent = mark.parentNode;
      parent.replaceChild(document.createTextNode(mark.textContent), mark);
      parent.normalize();
    });

    const targets = [];
    if (query) {
      const walker = document.createTreeWalker(root, NodeFilter.SHOW_TEXT);
      while (walker.nextNode()) {
        const parent = walker.currentNode.parentNode;
        if (!/^(STYLE|SCRIPT)$/i.test(parent.nodeName) &&
            Bridge.fold(walker.currentNode.nodeValue).indexOf(query) >= 0) {
          targets.push(walker.currentNode);
        }
      }
    }
    targets.forEach(function (node) {
      const value = node.nodeValue;
      const lower = Bridge.fold(value);
      const fragment = document.createDocumentFragment();
      let cursor = 0;
      let found = lower.indexOf(query, cursor);
      while (found >= 0) {
        fragment.appendChild(document.createTextNode(value.slice(cursor, found)));
        const mark = document.createElement('mark');
        mark.className = 'hit';
        mark.textContent = value.slice(found, found + query.length);
        fragment.appendChild(mark);
        cursor = found + query.length;
        found = lower.indexOf(query, cursor);
      }
      fragment.appendChild(document.createTextNode(value.slice(cursor)));
      node.parentNode.replaceChild(fragment, node);
    });
    Bridge.setHits(root.querySelectorAll('mark.hit'));
  };

  Bridge.on('searchStep', function (payload) {
    if (hits.length) {
      show((current + payload.delta + hits.length) % hits.length);
    }
  });

  global.Bridge = Bridge;
  // Dart tarafı bu adı çağırıyor; adı değiştirmek köprüyü kırar.
  global.__evrakReceive = Bridge.receive;
})(window);
