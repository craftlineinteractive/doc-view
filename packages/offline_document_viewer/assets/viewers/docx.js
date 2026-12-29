/* docx kabuğunun mantığı.
 *
 * docx-preview bu kopyada üç yama taşıyor (themeFill, themeTint/Shade,
 * `w:val="auto"` tema rengini ezme) — ayrıntı vendor/PATCHES-docx-preview.md.
 */
(function () {
  'use strict';

  const stage = document.getElementById('stage');

  /* Word sayfası sabit genişlikte (A4 ≈ 794 px); telefon ekranı ~390 px.
     Ölçekleyerek sığdırıyoruz — yatay kaydırma bir belge okuyucuda kabul
     edilemez. Ölçek düzeni bozmuyor, yalnızca küçültüyor; kullanıcı
     yakınlaştırma jestiyle büyütebiliyor. */
  function fitToWidth() {
    const wrapper = stage.querySelector('.docx-wrapper');
    if (!wrapper) {
      return;
    }
    const page = wrapper.querySelector('section');
    if (!page) {
      return;
    }

    // Reset styles to accurately measure natural dimensions
    wrapper.style.transform = '';
    wrapper.style.transformOrigin = 'top left';
    wrapper.style.width = '';
    wrapper.style.height = '';
    stage.style.height = '';
    stage.style.width = '';
    stage.style.overflow = '';

    const pageWidth = page.offsetWidth;
    if (!pageWidth) {
      return;
    }
    const available = document.documentElement.clientWidth;
    if (pageWidth <= available) {
      return;
    }
    const scale = available / pageWidth;

    wrapper.style.transformOrigin = 'top left';
    wrapper.style.transform = 'scale(' + scale + ')';
    // Stage height holds the visually scaled height so all pages are visible without cutoff or blank screen
    stage.style.height = (Math.ceil(wrapper.offsetHeight * scale) + 48) + 'px';
    stage.style.width = available + 'px';
    stage.style.overflow = 'hidden';
  }

  /** Anahat için başlıkları toplar — görüntüleyicideki "İçindekiler". */
  function collectOutline() {
    // docx-preview writes headings as paragraphs with the name of their style.
    const headings = stage.querySelectorAll(
      'p.docx_title, p[class^="docx_heading"]'
    );
    const labels = [];
    headings.forEach(function (node) {
      const text = (node.textContent || '').trim();
      if (text) {
        node.setAttribute('data-outline', String(labels.length));
        labels.push(text);
      }
    });
    return labels;
  }

  async function render(bytes) {
    const started = performance.now();

    /* Drawn next to the shown document and then put in its place, so that a
       change does not make the page blink, and a file that can't be drawn
       leaves the old one. */
    const fresh = document.createElement('div');
    fresh.className = 'fresh';
    document.body.appendChild(fresh);
    try {
      await draw(bytes, fresh);
    } catch (e) {
      fresh.remove();
      throw e;
    }
    const x = window.scrollX;
    const y = window.scrollY;
    stage.replaceChildren.apply(stage, Array.from(fresh.childNodes));
    fresh.remove();

    fitToWidth();
    window.scrollTo(x, y);
    const outline = collectOutline();

    Bridge.send('rendered', {
      ms: Math.round(performance.now() - started),
      units: stage.querySelectorAll('.docx-wrapper > section').length || 1,
      styled: true,
      outline: outline
    });
  }

  window.addEventListener('resize', fitToWidth);

  function draw(bytes, into) {
    return docx.renderAsync(bytes, into, null, {
      className: 'docx',
      inWrapper: true,
      breakPages: true,
      experimental: true,
      // Görselleri data URI olarak göm: blob URL'leri sıkı CSP altında
      // engellenebiliyor, data: img-src'de açıkça izinli.
      useBase64URL: true,
      renderHeaders: true,
      renderFooters: true,
      renderFootnotes: true
    });
  }

  Bridge.on('goto', function (payload) {
    const target = stage.querySelector('[data-outline="' + payload.index + '"]');
    if (target) {
      target.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
  });

  Bridge.on('search', function (payload) {
    Bridge.searchText(stage, payload.query);
  });

  Bridge.start(render);
})();
