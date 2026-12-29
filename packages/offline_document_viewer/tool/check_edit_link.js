#!/usr/bin/env node
/* Checks in a real browser that every drawn paragraph of a Word or PowerPoint
 * file carries its place in the file, and that new bytes are drawn in place.
 *
 *   node tool/check_edit_link.js <letter.docx> <edited letter.docx> \
 *                                <deck.pptx> <edited deck.pptx> [picture folder]
 *
 * The edited files are the same documents with one changed paragraph. With a
 * folder, it also gets a picture of each format while editing, and the drawn
 * texts, which test/services/edit/drawn_text_test.dart of the app reads.
 * Needs Playwright with Chromium; PLAYWRIGHT can name its folder. */
'use strict';
const fs = require('fs');
const http = require('http');
const path = require('path');
const { execFileSync } = require('child_process');
const { chromium } = require(process.env.PLAYWRIGHT || 'playwright');

const assets = path.join(__dirname, '..', 'assets');
const [docx, docxEdited, pptx, pptxEdited, pictures] = process.argv.slice(2);
const mime = { '.js': 'text/javascript', '.html': 'text/html', '.css': 'text/css' };
let failed = 0;

function check(name, ok, details) {
  console.log((ok ? '  ok    ' : '  FAIL  ') + name + (ok ? '' : ' — ' + details));
  if (!ok) failed++;
}

function part(file, name) {
  return execFileSync('unzip', ['-p', file, name], { maxBuffer: 1 << 28 }).toString();
}

/* The page as the app puts it together: the shell, its scripts next to it, the
   engines in engine/ and no network. */
function serve(format) {
  const engines = path.join(assets, 'engines', format);
  return http.createServer(function (request, response) {
    const name = decodeURIComponent(request.url.split('?')[0]).slice(1);
    const file = name.startsWith('engine/')
      ? path.join(engines, name.slice(7))
      : name.startsWith('fonts/')
        ? path.join(assets, name)
        : path.join(assets, 'viewers', name);
    if (!fs.existsSync(file)) {
      response.statusCode = 404;
      return response.end();
    }
    response.setHeader('content-type', mime[path.extname(file)] || 'application/octet-stream');
    let body = fs.readFileSync(file);
    if (file.endsWith('.html')) {
      body = body.toString().replace('__CSP__', "default-src 'none'; script-src 'self'; " +
        "style-src 'self' 'unsafe-inline'; font-src 'self'; img-src 'self' data: blob:; connect-src 'self'");
    }
    response.end(body);
  });
}

async function open(browser, format, port) {
  const page = await browser.newPage({ viewport: { width: 412, height: 780 }, deviceScaleFactor: 2 });
  const messages = [];
  await page.exposeFunction('__message', function (m) { messages.push(JSON.parse(m)); });
  await page.addInitScript(function () {
    window.flutter_inappwebview = { callHandler: function (_, m) { window.__message(m); } };
  });
  page.on('pageerror', function (e) { messages.push({ type: 'pageerror', payload: { detail: e.message } }); });
  await page.goto('http://localhost:' + port + '/' + format + '.html');
  return {
    page: page,
    messages: messages,
    receive: function (type, payload) {
      return page.evaluate(function (m) { window.__evrakReceive(m); }, { type: type, payload: payload });
    },
    draw: async function (file) {
      messages.length = 0;
      const bytes = Buffer.isBuffer(file) ? file : fs.readFileSync(file);
      await this.receive('bytesBegin', { total: bytes.length });
      await this.receive('bytesChunk', { data: bytes.toString('base64') });
      await this.receive('bytesEnd');
      const started = Date.now();
      while (Date.now() - started < 15000) {
        const answer = messages.find(function (m) { return m.type === 'rendered' || m.type === 'error'; });
        if (answer) return Object.assign({ waited: Date.now() - started }, answer);
        await page.waitForTimeout(10);
      }
      return { type: 'nothing', payload: {} };
    },
    paragraphs: function () {
      return page.evaluate(function () {
        return Array.from(document.querySelectorAll('[data-p]')).map(function (e) {
          return { id: e.dataset.p, text: e.textContent, inNote: !!e.closest('header, footer, ol') };
        });
      });
    }
  };
}

function plain(text) {
  return text.replace(/<[^>]*>/g, '').replace(/&lt;/g, '<').replace(/&gt;/g, '>')
    .replace(/&quot;/g, '"').replace(/&apos;/g, "'").replace(/&#(\d+);/g, function (_, n) { return String.fromCodePoint(+n); })
    .replace(/&amp;/g, '&').replace(/[\s\u00a0\u00ad\u2011-]/g, '');
}

/* The text of every paragraph in the XML, in the order in which the app counts. */
function textsOf(xml, tag) {
  const result = [];
  const open = [];
  const pattern = new RegExp('<(/?)' + tag + '(?=[\\s>/])[^>]*?(/?)>', 'g');
  let match;
  while ((match = pattern.exec(xml))) {
    if (match[1]) {
      const at = open.pop();
      result[at.index] = plain(xml.slice(at.start, match.index)
        .replace(/<(w:instrText|w:delText|a:fld|wp:posOffset|wp14:[a-zA-Z]+)\b[^>]*>[^<]*<\/\1>/g, ''));
    } else {
      result.push('');
      if (!match[2]) open.push({ index: result.length - 1, start: pattern.lastIndex });
    }
  }
  return result;
}

async function common(view, format, first, edited, isRight) {
  const drawn = await view.draw(first);
  check(format + ' is drawn', drawn.type === 'rendered', JSON.stringify(drawn));
  const before = await view.paragraphs();
  check(format + ': paragraphs carry their place', before.length > 0 && before.every(isRight),
    JSON.stringify(before.filter(function (p) { return !isRight(p); }).slice(0, 5)));

  const taps = function () { return view.messages.filter(function (m) { return m.type === 'editTap'; }); };
  const target = before.find(function (p) { return p.text.trim().length > 8; });
  const box = '[data-p="' + target.id + '"]';
  await view.page.click(box, { position: { x: 4, y: 4 } });
  check(format + ': a tap does not edit before editing starts',
    taps().length === 0 && view.messages.some(function (m) { return m.type === 'toggleChrome'; }), 'edited');
  await view.receive('editMode', { on: true });
  view.messages.length = 0;
  await view.page.click(box, { position: { x: 4, y: 4 } });
  await view.page.waitForTimeout(30);
  const joined = before.filter(function (p) { return p.id === target.id; }).map(function (p) { return p.text; }).join('');
  check(format + ': a tap sends the paragraph',
    taps().length === 1 && taps()[0].payload.id === target.id && taps()[0].payload.text === joined &&
    !view.messages.some(function (m) { return m.type === 'toggleChrome'; }),
    JSON.stringify(view.messages));
  if (pictures) {
    await view.page.screenshot({ path: path.join(pictures, format + '-editing.png') });
    const drawnTexts = {};
    before.forEach(function (p) { drawnTexts[p.id] = (drawnTexts[p.id] || '') + p.text; });
    fs.writeFileSync(path.join(pictures, 'drawn-' + format + '.json'), JSON.stringify(drawnTexts, null, 1) + '\n');
  }

  await view.page.evaluate(function () { window.scrollTo(0, 333); });
  const y = await view.page.evaluate(function () { return window.scrollY; });
  const again = await view.draw(edited);
  check(format + ': new bytes are drawn', again.type === 'rendered', JSON.stringify(again));
  const after = await view.paragraphs();
  const yAfter = await view.page.evaluate(function () { return window.scrollY; });
  const changed = after.filter(function (p, i) { return !before[i] || p.text !== before[i].text; });
  check(format + ': the new text is shown', changed.length > 0, 'nothing changed');
  check(format + ': the place in the document stays', y > 0 && Math.abs(yAfter - y) <= 4, y + ' → ' + yAfter);
  check(format + ': the marks stay on', await view.page.evaluate(function () {
    return getComputedStyle(document.querySelector('[data-p]:not(.editing-now)')).outlineStyle === 'dashed';
  }), 'no outline');
  const marked = function () {
    return view.page.evaluate(function () {
      return Array.from(document.querySelectorAll('.editing-now')).map(function (e) { return e.getAttribute('data-p'); });
    });
  };
  const now = await marked();
  check(format + ': the tapped paragraph stays marked', now.length > 0 && now.every(function (id) { return id === target.id; }), now);

  // The keyboard takes the lower half of the page.
  const size = view.page.viewportSize();
  const low = await view.page.evaluate(function () {
    const seen = Array.from(document.querySelectorAll('[data-p]')).map(function (e) {
      const r = e.getBoundingClientRect();
      return { id: e.getAttribute('data-p'), text: e.textContent.trim(), x: r.x + 4, y: r.y + r.height / 2, bottom: r.bottom };
    }).filter(function (e) { return e.text && e.y > innerHeight * 0.55 && e.bottom < innerHeight; });
    return seen.pop();
  });
  if (low) {
    await view.page.mouse.click(low.x, low.y);
    await view.page.setViewportSize({ width: size.width, height: Math.round(size.height * 0.4) });
    await view.page.waitForTimeout(100);
    const place = await view.page.evaluate(function () {
      const r = document.querySelector('.editing-now').getBoundingClientRect();
      return { top: Math.round(r.top), bottom: Math.round(r.bottom), height: innerHeight };
    });
    check(format + ': the keyboard does not cover the tapped paragraph', place.top >= -1 && place.bottom <= place.height + 1, JSON.stringify(place));
    await view.page.setViewportSize(size);
    await view.page.waitForTimeout(100);
  } else {
    check(format + ': has a paragraph low on the page', false, 'none');
  }
  await view.receive('editMode', { on: true });
  check(format + ': closing the panel takes the mark off', (await marked()).length === 0, 'still marked');

  console.log('        ' + format + ' drew the change in ' + again.payload.ms + ' ms (message after ' + again.waited + ' ms)');

  const broken = await view.draw(Buffer.from('not a document'));
  const kept = await view.paragraphs();
  check(format + ': a file that can not be drawn keeps the old view',
    broken.type === 'error' && JSON.stringify(kept) === JSON.stringify(after), JSON.stringify(broken));
  const third = await view.draw(edited);
  check(format + ': and the next one is drawn', third.type === 'rendered' &&
    JSON.stringify(await view.paragraphs()) === JSON.stringify(after), JSON.stringify(third));
  return before;
}

async function main() {
  const browser = await chromium.launch();
  const jobs = [
    async function () {
      const server = serve('docx').listen(0);
      const view = await open(browser, 'docx', server.address().port);
      const texts = textsOf(part(docx, 'word/document.xml'), 'w:p');
      await common(view, 'docx', docx, docxEdited, function (p) {
        // The page adds the numbers of notes and leaves out text boxes.
        return !p.inNote && +p.id < texts.length && texts[+p.id].includes(plain(p.text).slice(0, 8));
      });
      const notes = await view.page.evaluate(function () {
        return Array.from(document.querySelectorAll('header p, footer p, section > ol p'))
          .filter(function (e) { return e.hasAttribute('data-p'); }).length;
      });
      check('docx: headers, footers and notes have no place', notes === 0, notes);
      server.close();
    },
    async function () {
      const server = serve('pptx').listen(0);
      const view = await open(browser, 'pptx', server.address().port);
      const texts = {};
      const before = await common(view, 'pptx', pptx, pptxEdited, function (p) {
        const at = p.id.split('#');
        texts[at[0]] = texts[at[0]] || textsOf(part(pptx, at[0]), 'a:p');
        return plain(p.text).endsWith(texts[at[0]][+at[1]]);
      });
      const targets = {};
      part(pptx, 'ppt/_rels/presentation.xml.rels').replace(/<Relationship [^>]*>/g, function (r) {
        targets[/Id="([^"]*)"/.exec(r)[1]] = 'ppt/' + /Target="([^"]*)"/.exec(r)[1];
      });
      const wanted = [];
      part(pptx, 'ppt/presentation.xml').replace(/<p:sldId [^>]*r:id="([^"]*)"/g, function (_, id) { wanted.push(targets[id]); });
      const shown = before.map(function (p) { return p.id.split('#')[0]; })
        .filter(function (p, i, all) { return i === 0 || all[i - 1] !== p; });
      check('pptx: the slides are in the order of the deck', JSON.stringify(shown) === JSON.stringify(wanted), shown + ' / ' + wanted);
      server.close();
    }
  ];
  await Promise.all(jobs.map(function (job) { return job(); }));
  await browser.close();
  process.exit(failed ? 1 : 0);
}

main();
