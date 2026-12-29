/* pptx kabuğunun mantığı.
 *
 * PPTXjs bu kopyada beş yama taşıyor (madde imi buFont mirası, Wingdings
 * dingbat dönüşümü, XML karakter referansı, eksik docProps/app.xml'de çökme,
 * numCol/vert) — ayrıntı vendor/pptxjs/PATCHES.md.
 *
 * PPTXjs bir dosya girdisine bağlanmayı bekliyor; byte'lar köprüden geldiği
 * için gizli bir input'a DataTransfer ile yazıp change olayını tetikliyoruz.
 */
(function () {
  'use strict';

  const stage = document.getElementById('stage');
  let settleTimer = null;
  let startedAt = 0;
  let previous = null;
  let scroll = { x: 0, y: 0 };

  /* A change is drawn while the slides from before stay on top of it, so that
     the page does not blink. PPTXjs finds its elements by id and takes the
     first one, so the old slides come after the stage. */
  function keepPrevious() {
    scroll = { x: window.scrollX, y: window.scrollY };
    previous = document.createElement('div');
    previous.className = 'stage previous';
    previous.append.apply(previous, Array.from(stage.childNodes));
    previous.querySelector('#all_slides_warpper').removeAttribute('id');
    document.body.appendChild(previous);
  }

  function dropPrevious() {
    if (previous) {
      previous.remove();
      previous = null;
    }
  }

  function fail(code, detail) {
    if (!startedAt) {
      return;
    }
    startedAt = 0;
    clearTimeout(settleTimer);
    if (previous) {
      stage.replaceChildren.apply(stage, Array.from(previous.childNodes));
      stage.querySelector('.slides').id = 'all_slides_warpper';
      dropPrevious();
      window.scrollTo(scroll.x, scroll.y);
    }
    Bridge.send('error', { code: code, detail: detail });
  }

  // PPTXjs reads the file in a callback, so its faults only arrive here.
  window.addEventListener('error', function (event) {
    if (previous) {
      fail('render_failed', event.message);
    }
  });

  /* PPTXjs senkron bir "bitti" sinyali vermiyor: slaytlar DOM'a düştükçe
     sayacı sıfırlıyoruz, 400 ms sessizlik render'ın bittiği anlamına geliyor. */
  function watchForCompletion() {
    const observer = new MutationObserver(function () {
      if (!startedAt) {
        return;
      }
      clearTimeout(settleTimer);
      settleTimer = setTimeout(function () {
        const slides = stage.querySelectorAll('.slide');
        if (!slides.length) {
          return fail('no_slides', 'PPTXjs DOM\'a slayt basmadı');
        }
        const isChange = !!previous;
        dropPrevious();
        fitToWidth(slides);
        if (isChange) {
          window.scrollTo(scroll.x, scroll.y);
        }
        const outline = [];
        slides.forEach(function (slide, index) {
          slide.setAttribute('data-slide', String(index));
          // The title of the slide, or else its first text. An empty entry gets
          // a name in the language of the user on the Dart side.
          const boxes = slide.querySelectorAll(
            '.content[_type="title"], .content[_type="ctrTitle"], .content'
          );
          let text = '';
          for (let i = 0; i < boxes.length && !text; i++) {
            const isTitle = /title/i.test(boxes[i].getAttribute('_type') || '');
            if (isTitle) {
              text = boxes[i].textContent.trim();
            }
          }
          for (let i = 0; i < boxes.length && !text; i++) {
            text = boxes[i].textContent.trim();
          }
          outline.push(text.replace(/\s+/g, ' ').slice(0, 60));
        });
        Bridge.send('rendered', {
          ms: Math.round(performance.now() - startedAt),
          units: slides.length,
          styled: true,
          outline: outline
        });
        startedAt = 0;
      }, previous ? 60 : 400);
    });
    observer.observe(stage, { childList: true, subtree: true });
  }
  watchForCompletion();

  /* Slaytları ekrana sığdır ve CSS ölçeklemeden kaynaklanan hayali
     kaydırma boşluklarını/beyaz boşlukları yok et.
     Her slaytı tam ölçeklenmiş yükseklikte taşma-kırpılmış bir sarmalayıcıya
     alıyoruz, böylece tarayıcı layout kutusu görsel kutuyla birebir örtüşür. */
  function fitToWidth(slides) {
    const available = document.documentElement.clientWidth;
    slides.forEach(function (slide) {
      const naturalWidth = slide.dataset.naturalWidth ? parseFloat(slide.dataset.naturalWidth) : slide.offsetWidth;
      const naturalHeight = slide.dataset.naturalHeight ? parseFloat(slide.dataset.naturalHeight) : slide.offsetHeight;
      if (!slide.dataset.naturalWidth && naturalWidth) {
        slide.dataset.naturalWidth = naturalWidth;
        slide.dataset.naturalHeight = naturalHeight;
      }

      const width = naturalWidth || 960;
      const height = naturalHeight || 720;
      const scale = available < width ? available / width : 1;
      const scaledWidth = Math.round(width * scale);
      const scaledHeight = Math.round(height * scale);

      let wrapper = slide.parentElement;
      if (!wrapper || !wrapper.classList.contains('slide-wrapper')) {
        wrapper = document.createElement('div');
        wrapper.className = 'slide-wrapper';
        slide.parentNode.insertBefore(wrapper, slide);
        wrapper.appendChild(slide);
      }

      wrapper.style.width = scaledWidth + 'px';
      wrapper.style.height = scaledHeight + 'px';
      wrapper.style.margin = '0 auto 16px auto';
      wrapper.style.overflow = 'hidden';
      wrapper.style.position = 'relative';

      slide.style.position = 'absolute';
      slide.style.top = '0';
      slide.style.left = '0';
      slide.style.transformOrigin = 'top left';
      slide.style.transform = 'scale(' + scale + ')';
      slide.style.margin = '0';
    });

    // PPTXjs gives its container the height of the unscaled slides. That would
    // leave a long empty area after the last slide.
    document.getElementById('all_slides_warpper').style.height = 'auto';
  }

  window.addEventListener('resize', function () {
    const slides = stage.querySelectorAll('.slide');
    if (slides.length) {
      fitToWidth(slides);
    }
  });

  function render(bytes) {
    // PPTXjs would find the input of the version before, with the old file.
    const old = document.getElementById('pptx-source');
    if (old) {
      old.remove();
    }
    if (stage.querySelector('.slide')) {
      keepPrevious();
    }
    startedAt = performance.now();

    const input = document.createElement('input');
    input.type = 'file';
    input.id = 'pptx-source';
    input.style.display = 'none';
    document.body.appendChild(input);

    // PPTXjs MIME'ı tam eşleşme ile kontrol ediyor.
    const file = new File([bytes], 'doc.pptx', {
      type: 'application/vnd.openxmlformats-officedocument.presentationml.presentation'
    });
    const transfer = new DataTransfer();
    transfer.items.add(file);
    input.files = transfer.files;

    window.jQuery('#stage').pptxToHtml({
      fileInputId: 'pptx-source',
      slideMode: false,
      keyBoardShortCut: false,
      mediaProcess: true,
      themeProcess: true
    });

    input.dispatchEvent(new Event('change', { bubbles: true }));
  }

  Bridge.on('goto', function (payload) {
    const target = stage.querySelector('[data-slide="' + payload.index + '"]');
    if (target) {
      target.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
  });

  Bridge.on('search', function (payload) {
    Bridge.searchText(stage, payload.query);
  });

  Bridge.start(render);
})();
