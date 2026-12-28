/* OpenDocument text and presentations (.odt, .odp).
 *
 * The content is shown as flowing text with its headings, lists, tables,
 * pictures and character formatting. Pages and free positions are left out.
 * Everything is built with DOM calls, so nothing in a document can become
 * markup or a script.
 */
(function () {
  'use strict';

  const stage = document.getElementById('stage');
  const styles = Object.create(null);
  let zip = null;

  function attribute(node, name) {
    // Attributes are found by their local name; prefixes may differ.
    for (let i = 0; i < node.attributes.length; i++) {
      if (node.attributes[i].localName === name) {
        return node.attributes[i].value;
      }
    }
    return null;
  }

  async function readXml(path) {
    const file = zip.file(path);
    return file
      ? new DOMParser().parseFromString(await file.async('string'), 'text/xml')
      : null;
  }

  function collectStyles(xml) {
    if (!xml) {
      return;
    }
    Array.prototype.forEach.call(
      xml.getElementsByTagNameNS('*', 'style'),
      function (style) {
        const css = {};
        Array.prototype.forEach.call(style.children, function (properties) {
          const get = attribute.bind(null, properties);
          if (properties.localName === 'text-properties') {
            css.fontWeight = get('font-weight');
            css.fontStyle = get('font-style');
            css.color = get('color');
            // Relative sizes belong to a parent style that is not known here.
            css.fontSize = /pt$/.test(get('font-size') || '') ? get('font-size') : null;
            if (get('text-underline-style') && get('text-underline-style') !== 'none') {
              css.textDecoration = 'underline';
            } else if (get('text-line-through-style') && get('text-line-through-style') !== 'none') {
              css.textDecoration = 'line-through';
            }
          } else if (properties.localName === 'paragraph-properties') {
            css.textAlign = get('text-align');
          }
        });
        styles[attribute(style, 'name')] = {
          css: css,
          parent: attribute(style, 'parent-style-name')
        };
      }
    );
  }

  function applyStyle(element, name) {
    const chain = [];
    while (name && styles[name] && chain.length < 10) {
      chain.unshift(styles[name].css);
      name = styles[name].parent;
    }
    chain.forEach(function (css) {
      Object.keys(css).forEach(function (key) {
        if (css[key]) {
          element.style[key] = css[key];
        }
      });
    });
  }

  function add(parent, tag, source) {
    const element = document.createElement(tag);
    if (source) {
      applyStyle(element, attribute(source, 'style-name'));
    }
    parent.appendChild(element);
    return element;
  }

  async function addImage(node, parent) {
    const path = (attribute(node, 'href') || '').replace(/^\.\//, '');
    const file = zip.file(path);
    const type = { png: 'png', jpg: 'jpeg', jpeg: 'jpeg', gif: 'gif', webp: 'webp', bmp: 'bmp' }[
      path.split('.').pop().toLowerCase()
    ];
    if (file && type) {
      const image = add(parent, 'img');
      image.alt = '';
      image.src = 'data:image/' + type + ';base64,' + (await file.async('base64'));
    }
  }

  async function convertChildren(node, parent) {
    for (const child of Array.from(node.childNodes)) {
      await convert(child, parent);
    }
  }

  async function convert(node, parent) {
    if (node.nodeType === Node.TEXT_NODE) {
      // Line breaks between the tags of the file are no content.
      if (/^(p|h|span|a)$/.test(node.parentNode.localName)) {
        parent.appendChild(document.createTextNode(node.nodeValue));
      }
      return;
    }
    if (node.nodeType !== Node.ELEMENT_NODE) {
      return;
    }
    switch (node.localName) {
      case 'h': {
        const level = Math.min(Number(attribute(node, 'outline-level')) || 1, 3);
        return convertChildren(node, add(parent, 'h' + level, node));
      }
      case 'p':
        // Empty paragraphs keep their line.
        return node.childNodes.length
          ? convertChildren(node, add(parent, 'p', node))
          : void add(parent, 'br');
      case 'span':
        return convertChildren(node, add(parent, 'span', node));
      case 's':
        parent.appendChild(
          document.createTextNode('\u00a0'.repeat(Number(attribute(node, 'c')) || 1))
        );
        return;
      case 'tab':
        add(parent, 'span').className = 'tab';
        return;
      case 'line-break':
        add(parent, 'br');
        return;
      case 'list':
        return convertChildren(node, add(parent, 'ul'));
      case 'list-item':
      case 'list-header':
        return convertChildren(node, add(parent, 'li'));
      case 'table':
        return convertChildren(node, add(parent, 'table'));
      case 'table-row':
        return convertChildren(node, add(parent, 'tr'));
      case 'table-cell': {
        const cell = add(parent, 'td');
        cell.colSpan = Number(attribute(node, 'number-columns-spanned')) || 1;
        cell.rowSpan = Number(attribute(node, 'number-rows-spanned')) || 1;
        return convertChildren(node, cell);
      }
      case 'page': {
        if (parent.children.length) {
          add(parent, 'hr').className = 'page-break';
        }
        return convertChildren(node, add(parent, 'section'));
      }
      case 'frame':
        if (attribute(node, 'class') === 'title') {
          add(parent, 'h2').textContent = node.textContent.trim();
          return;
        }
        // A frame holds the same picture in several formats, or a table with a
        // picture of it. The first one is the original.
        for (const child of Array.from(node.children)) {
          if (/^(text-box|image|table)$/.test(child.localName)) {
            return convert(child, parent);
          }
        }
        return;
      case 'image':
        return addImage(node, parent);
      // Speaker notes, comments, deleted text and index settings.
      case 'notes':
      case 'annotation':
      case 'tracked-changes':
      case 'forms':
      case 'sequence-decls':
        return;
      default:
        return convertChildren(node, parent);
    }
  }

  async function render(bytes) {
    const started = performance.now();
    zip = await JSZip.loadAsync(bytes);
    const content = await readXml('content.xml');
    collectStyles(await readXml('styles.xml'));
    collectStyles(content);

    stage.innerHTML = '';
    await convert(content.getElementsByTagNameNS('*', 'body')[0], stage);

    const outline = [];
    stage.querySelectorAll('h1, h2, h3').forEach(function (heading) {
      const text = heading.textContent.trim();
      if (text) {
        heading.setAttribute('data-outline', String(outline.length));
        outline.push(text);
      }
    });
    Bridge.send('rendered', {
      ms: Math.round(performance.now() - started),
      units: stage.querySelectorAll('section').length || 1,
      styled: true,
      outline: outline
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
