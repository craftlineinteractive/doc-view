/* Shell for formats converted to HTML on the Dart side (RTF, and the legacy
 * binary formats shown as text).
 *
 * There is no rendering engine here: the markup is already in the page. This
 * script only reports readiness, builds an outline and implements search, so
 * the host application gets the same controller surface as every other format.
 */
(function () {
  'use strict';

  const stage = document.getElementById('stage');

  function collectOutline() {
    const labels = [];
    stage.querySelectorAll('h1, h2, h3').forEach(function (node) {
      const text = (node.textContent || '').trim();
      if (text) {
        node.setAttribute('data-outline', String(labels.length));
        labels.push(text);
      }
    });
    return labels;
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

  /* The markup is already present, so the bytes handshake is skipped: report
     immediately rather than waiting for a transfer that will never come. */
  Bridge.on('noop', function () {});
  Bridge.send('ready', {});
  Bridge.send('rendered', {
    ms: 0,
    units: stage.querySelectorAll('p, li').length,
    styled: true,
    outline: collectOutline()
  });

  document.addEventListener('click', function () {
    const selection = window.getSelection();
    if (selection && String(selection).length > 0) {
      return;
    }
    Bridge.send('toggleChrome', {});
  });
})();
