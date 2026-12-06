// Headless, offline test of book-search.html (Chromium over CDP, fresh profile).
// Run without network:   unshare -rn sh -c 'ip link set lo up; node test_book.mjs [shots-dir]'
import { spawn } from 'node:child_process';
import { mkdtempSync, readFileSync, writeFileSync, existsSync, mkdirSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join, dirname } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';

const HERE = dirname(fileURLToPath(import.meta.url));
const SHOTS = process.argv[2] || join(HERE, 'shots');
mkdirSync(SHOTS, { recursive: true });
const profile = mkdtempSync(join(tmpdir(), 'booktest-'));
const chrome = spawn('chromium', ['--headless=new', '--no-sandbox', '--disable-gpu', '--no-first-run',
  '--remote-debugging-port=0', `--user-data-dir=${profile}`, '--window-size=1500,950', 'about:blank'], { stdio: 'ignore' });
const sleep = ms => new Promise(r => setTimeout(r, ms));
let port = null;
for (let i = 0; i < 100 && !port; i++) {
  await sleep(100);
  const f = join(profile, 'DevToolsActivePort');
  if (existsSync(f)) port = readFileSync(f, 'utf8').split('\n')[0];
}
if (!port) throw new Error('chromium did not start');
const targets = await (await fetch(`http://127.0.0.1:${port}/json`)).json();
const page = targets.find(t => t.type === 'page');
const ws = new WebSocket(page.webSocketDebuggerUrl);
await new Promise(r => ws.addEventListener('open', r));
let id = 0; const pending = new Map();
ws.addEventListener('message', ev => { const m = JSON.parse(ev.data); if (m.id && pending.has(m.id)) { pending.get(m.id)(m); pending.delete(m.id); } });
const send = (method, params = {}) => new Promise(r => { const i = ++id; pending.set(i, r); ws.send(JSON.stringify({ id: i, method, params })); });
const ev = async expr => { const r = await send('Runtime.evaluate', { expression: expr, returnByValue: true, awaitPromise: true }); if (r.result.exceptionDetails) throw new Error(JSON.stringify(r.result.exceptionDetails)); return r.result.result.value; };
const shot = async name => { const r = await send('Page.captureScreenshot', { format: 'png' }); writeFileSync(join(SHOTS, name), Buffer.from(r.result.data, 'base64')); };

await send('Page.enable');
const url = pathToFileURL(join(HERE, 'book-search.html')).href;
await send('Page.navigate', { url });
for (let i = 0; i < 50; i++) { await sleep(100); if (await ev('!!(window.__book)')) break; }
const t0 = await ev('performance.now()');

let fail = 0;
const check = (name, ok, info) => { console.log((ok ? 'PASS ' : 'FAIL ') + name + (info ? '  ' + info : '')); if (!ok) fail++; };
const top = q => ev(`(() => { const t=performance.now(); const r = __book.search(${JSON.stringify(q)}); const ms=performance.now()-t;
  return { n: r.hits.length, ms, top: r.hits.slice(0, 5).map(h => { const p = __book.PAGES[h.k]; return { pdf: p.pdf, printed: p.printed, ch: p.ch, sec: p.sec }; }) }; })()`);

const cases = [
  ['softness factor', r => r.top[0].ch === 'ch02' && /Reverse Recovery/i.test(r.top[0].sec)],
  ['"transformer utilization factor"', r => r.top.some(p => p.ch === 'ch03' && /Performance Parameters/.test(p.sec))],
  ['Example 3.2', r => r.top[0].pdf === 110],
  ['harmonic factor', r => r.top.some(p => /Performance Parameters/.test(p.sec))],
  ['discontinuous', r => r.n > 20],
  ['ripple factor', r => r.n > 10],
  ['single-phase full-wave', r => r.n > 10],
  ['efﬁciency rectifier', r => r.n > 5],            // ligature in the query
  ['Figure 5.3', r => r.top[0].ch === 'ch05'],
];
for (const [q, pred] of cases) {
  const r = await top(q);
  check(`search ${q}`, r.n > 0 && pred(r), `${r.n} pages, ${r.ms.toFixed(0)} ms, top: ` + r.top.slice(0, 3).map(p => `p.${p.printed} ${p.ch} ${p.sec}`).join(' | '));
}

// UI: type, Enter opens the first hit in the reader
const typeQuery = async q => {
  await ev(`(() => { const i = document.querySelector('#q'); i.value=''; i.focus(); })()`);
  await send('Input.insertText', { text: q });
  await sleep(250);
  await send('Input.dispatchKeyEvent', { type: 'keyDown', key: 'Enter', code: 'Enter', windowsVirtualKeyCode: 13 });
  await send('Input.dispatchKeyEvent', { type: 'keyUp', key: 'Enter', code: 'Enter', windowsVirtualKeyCode: 13 });
  await sleep(250);
};
await typeQuery('softness factor');
check('Enter opens first hit', await ev(`/Reverse Recovery/.test(document.querySelector('.rhead .sec').textContent) && document.querySelectorAll('.ptext mark').length > 0`));
await shot('01-softness.png');
await typeQuery('Example 3.2');
check('Example 3.2 jump card + reader', await ev(`document.querySelector('.jump') !== null && /pdf 110/.test(document.querySelector('.rbar .pn').textContent)`));
await shot('02-example.png');
await typeQuery('"transformer utilization factor"');
await shot('03-tuf.png');
// "/" focuses search
await ev(`document.activeElement.blur()`);
await send('Input.dispatchKeyEvent', { type: 'keyDown', key: '/', code: 'Slash', text: '/' });
await send('Input.dispatchKeyEvent', { type: 'keyUp', key: '/', code: 'Slash' });
check('"/" focuses search', await ev(`document.activeElement.id === 'q'`));
// filters
await ev(`(() => { document.querySelector('#fpr').checked = true; document.querySelector('#fpr').dispatchEvent(new Event('change')); })()`);
await typeQuery('buck');
check('Problems filter', await ev(`[...document.querySelectorAll('.res .where')].every(w => /Problems/.test(w.textContent)) && document.querySelectorAll('.res').length > 0`));
await ev(`(() => { document.querySelector('#fpr').checked = false; document.querySelector('#fpr').dispatchEvent(new Event('change')); })()`);
// tabs + dark theme
await ev(`document.querySelector('[data-tab=toc]').click()`);
await ev(`document.querySelectorAll('.toc-ch')[2].open = true`);
await shot('04-toc.png');
await ev(`document.querySelector('#q').value=''; document.querySelector('[data-tab=examples]').click()`);
check('Examples list', await ev(`document.querySelectorAll('.row').length`) > 100);
await ev(`document.querySelector('#theme').click()`);
await shot('05-examples-dark.png');
await ev(`document.querySelector('#theme').click()`);
// page jump
await typeQuery('p 108');
check('p 108 jump', await ev(`/p\\. 108/.test(document.querySelector('.rbar .pn').textContent)`));

// PDF link: resolve the reader's link and open it in Chromium's viewer
const pdfUrl = await ev(`(() => { __book.showPage(110); return document.querySelector('#openpdf').href; })()`);
check('PDF link form', /^file:\/\/\/.*%20Power%20Electronics\/Literature\/.*\.pdf#page=110$/.test(pdfUrl), pdfUrl.slice(0, 60) + '…' + pdfUrl.slice(-16));
check('PDF file exists', existsSync(decodeURIComponent(new URL(pdfUrl).pathname)));
await send('Page.navigate', { url: pdfUrl });
await sleep(4000);
await shot('06-pdf-page110.png');
console.log(`loaded in ${t0.toFixed(0)} ms; ${fail ? fail + ' FAILED' : 'all passed'}; screenshots in ${SHOTS}`);
ws.close(); chrome.kill(); await sleep(300);
try { rmSync(profile, { recursive: true, force: true }); } catch (e) { }
process.exit(fail ? 1 : 0);
