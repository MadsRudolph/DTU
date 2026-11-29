// Builds the shareable 34840 exam kit (one zip) from the repo and the Obsidian vault.
// Only READS the repo and the vault; everything is written to a staging folder outside
// the repo and zipped into ~/Downloads. Run it through build_kit.sh (installs the npm
// packages into ~/.cache/34840-exam-kit-build the first time).
//
//   node build_kit.mjs [--date 2026-11-29] [--stage DIR] [--out ZIP] [--deps DIR]
//
// Markdown -> PDF: markdown-it + KaTeX (rendered here) + Mermaid (rendered in the page),
// printed by headless Chromium through puppeteer-core. Light theme, A4.
import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';
import { execFileSync } from 'node:child_process';
import { createRequire } from 'node:module';
import { fileURLToPath, pathToFileURL } from 'node:url';

// ---------- arguments and paths ----------
const args = Object.fromEntries(process.argv.slice(2).reduce((a, v, i, all) => {
  if (v.startsWith('--')) a.push([v.slice(2), all[i + 1] && !all[i + 1].startsWith('--') ? all[i + 1] : true]);
  return a;
}, []));
const HERE = path.dirname(fileURLToPath(import.meta.url));
const REPO = path.resolve(HERE, '../../../..');
const E = path.join(REPO, '5. Semester/Acoustics and Noise Control');
const V = path.join(REPO, 'Obsidian/Courses/34840 Fundamentals of Acoustics and Noise Control');
const DATE = args.date || new Date().toISOString().slice(0, 10);
const KIT = `34840_Exam_Kit_${DATE}`;
const DEPS = args.deps || path.join(os.homedir(), '.cache/34840-exam-kit-build');
const STAGE_ROOT = args.stage || path.join(os.tmpdir(), '34840-exam-kit-stage');
const STAGE = path.join(STAGE_ROOT, KIT);
const OUT = args.out || path.join(os.homedir(), 'Downloads', `${KIT}.zip`);
const CHROME = args.chrome || process.env.CHROME || '/usr/bin/chromium';
const CHECKS = args.checks || '174';

const require = createRequire(path.join(DEPS, 'package.json'));
const MarkdownIt = require('markdown-it');
const katex = require('katex');
const puppeteer = require('puppeteer-core');
const KATEX_CSS = pathToFileURL(require.resolve('katex/dist/katex.min.css')).href;
const MERMAID_JS = pathToFileURL(require.resolve('mermaid/dist/mermaid.min.js')).href;

const warnings = [];
const warn = m => { warnings.push(m); console.warn('WARN ' + m); };
const must = p => { if (!fs.existsSync(p)) throw new Error('missing source: ' + p); return p; };
const mkdirp = d => fs.mkdirSync(d, { recursive: true });
const copy = (src, dst) => { mkdirp(path.dirname(dst)); fs.copyFileSync(must(src), dst); };

// Apply literal replacements; complain if one no longer matches (the source changed).
function replaceAll(text, pairs, where) {
  for (const [from, to] of pairs) {
    if (from instanceof RegExp) {
      if (!from.test(text)) warn(`${where}: pattern ${from} not found`);
      text = text.replace(from, to);
    } else {
      if (!text.includes(from)) warn(`${where}: "${from.slice(0, 60)}" not found`);
      text = text.split(from).join(to);
    }
  }
  return text;
}

// ---------- 1. staging ----------
fs.rmSync(STAGE, { recursive: true, force: true });
mkdirp(STAGE);
const S = (...p) => path.join(STAGE, ...p);
console.log('Staging in ' + STAGE);

// 01 formula app: copy, check it is self-contained, point its note links at the kit PDFs.
{
  let html = fs.readFileSync(must(path.join(E, 'Exam/formulas/acoustics-formulas.html')), 'utf8');
  const ext = [...html.matchAll(/<(?:script|link|img|iframe)\b[^>]*\b(?:src|href)\s*=\s*["']([^"']+)["']/gi)].map(m => m[1]);
  if (ext.length) warn('formula app references external files: ' + ext.join(', '));
  if (/@import\s+url\(\s*['"]?https?:/i.test(html) || /url\(\s*['"]?https?:/i.test(html)) warn('formula app CSS loads from the web');
  html = replaceAll(html, [
    [/COURSE_DIR\s*=\s*'[^']*'/, "COURSE_DIR = ''"],
    ["const obsidian = rel => 'obsidian://open?path=' + encodeURIComponent(COURSE_DIR + rel);",
     "const obsidian = rel => { const f = rel.split('/').pop().replace(/\\.md$/, '.pdf'); " +
     "const d = rel.startsWith('Lecture Notes/') ? '05_Lecture_notes' : rel.startsWith('Exercises/') ? '06_Worked_weeks' : " +
     "/Cheat Sheet|Quick Tables/.test(f) ? '03_Cheat_sheets' : '04_Exam_prep'; " +
     "return '../' + d + '/' + encodeURIComponent(d === '03_Cheat_sheets' ? f.replace(/\\.pdf$/, '.html') : f); };"],
    ["'In Obsidian: '", "'Notes (PDF): '"],
  ], 'formula app');
  if (/\/home\/|obsidian:\/\//.test(html)) warn('formula app still contains a local path or obsidian:// link');
  mkdirp(S('01_Formula_app'));
  fs.writeFileSync(S('01_Formula_app/acoustics-formulas.html'), html);
}

// 02 MATLAB
{
  const tk = path.join(E, 'Exam/toolkit');
  const tfiles = fs.readdirSync(tk).filter(f => /^T\d\d_.*\.m$/.test(f)).sort();
  if (tfiles.length !== 20) warn(`expected 20 toolkit templates, found ${tfiles.length}`);
  for (const f of [...tfiles, 'run_all_checks.m']) copy(path.join(tk, f), S('02_MATLAB/toolkit', f));
  fs.writeFileSync(S('02_MATLAB/toolkit/README.md'), replaceAll(fs.readFileSync(path.join(tk, 'README.md'), 'utf8'), [
    ['cd "5. Semester/Acoustics and Noise Control/Exam/toolkit"', 'cd 02_MATLAB/toolkit'],
  ], 'toolkit README'));

  const mm = path.join(E, 'Exam/matlab');
  const blankName = s => s.replace(/Name: Mads Rudolph/g, 'Name: ____________');
  fs.mkdirSync(S('02_MATLAB/matlab/Practice'), { recursive: true });
  fs.writeFileSync(S('02_MATLAB/matlab/EXAM.m'), blankName(fs.readFileSync(path.join(mm, 'EXAM.m'), 'utf8')));
  // .mlx is a zip: rewrite the name in its XML parts, keep everything else byte-identical.
  execFileSync('python3', ['-I', '-c', `
import sys, zipfile, re
src, dst = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(src) as zi, zipfile.ZipFile(dst, 'w', zipfile.ZIP_DEFLATED) as zo:
    for info in zi.infolist():
        data = zi.read(info.filename)
        if info.filename.endswith('.xml'):
            t = data.decode('utf-8')
            t = t.replace('Name: Mads Rudolph', 'Name: ____________')
            t = re.sub(r'(<dc:creator>|<cp:lastModifiedBy>)[^<]*(</)', r'\\1\\2', t)
            data = t.encode('utf-8')
        zo.writestr(info, data)
`, path.join(mm, 'EXAM.mlx'), S('02_MATLAB/matlab/EXAM.mlx')]);
  copy(path.join(mm, 'make_handin_pdf.m'), S('02_MATLAB/matlab/make_handin_pdf.m'));
  for (const y of ['2022', '2023', '2024']) for (const x of ['m', 'mlx'])
    copy(path.join(mm, `Practice/Exam_${y}.${x}`), S(`02_MATLAB/matlab/Practice/Exam_${y}.${x}`));
  fs.writeFileSync(S('02_MATLAB/matlab/README.md'), replaceAll(fs.readFileSync(path.join(mm, 'README.md'), 'utf8'), [
    ['`../formulas/acoustics-formulas.html`', '`../../01_Formula_app/acoustics-formulas.html`'],
    [/open the paper from `Obsidian\/Courses\/[^`]*`/, 'open the paper (DTU Learn, old exams)'],
    ['then compare with `Exercises/34840_Exam_2024_part1_solution.pdf`', 'then compare with the official part 1 solution from Learn'],
    [/ MATLAB on the Desktop PC uses online licensing;[^\n]*/, ' See `00_README.md` (Offline test) if MATLAB uses online licensing.'],
    ['on the exam laptop', 'on the computer you take to the exam'],
  ], 'matlab README'));
  copy(path.join(E, 'Exam/offline_check.sh'), S('02_MATLAB/offline_check.sh'));
  fs.chmodSync(S('02_MATLAB/offline_check.sh'), 0o755);

  // Week scripts: figures went into the author's vault; send them to weeks/figures/ instead.
  const wk = path.join(E, 'Matlab');
  const weeks = fs.readdirSync(wk).filter(f => /^Week\d+_.*\.m$/.test(f));
  if (weeks.length !== 12) warn(`expected 12 week scripts, found ${weeks.length}`);
  const vaultDir = /fullfile\(\s*(?:getenv\('HOME'\)\s*,\s*'DTU'|'\.\.'\s*,\s*'\.\.'\s*,\s*'\.\.')\s*,\s*'Obsidian'[\s\S]*?'Images'\s*,\s*'(Lecture\d+)'\s*\)/g;
  for (const f of weeks) {
    let t = fs.readFileSync(path.join(wk, f), 'utf8');
    t = t.replace(vaultDir, "fullfile(pwd, 'figures', '$1')");
    t = t.replace(/^(%.*)vault Images\/(Lecture\d+)\/?/gm, '$1figures/$2/');
    t = t.replace(/^(%.*)go to the vault: Images\/(Lecture\d+)\/?/gm, '$1go to figures/$2/');
    if (/Obsidian'|getenv\('HOME'\)/.test(t)) warn(`${f}: still points into the vault`);
    mkdirp(S('02_MATLAB/weeks'));
    fs.writeFileSync(S('02_MATLAB/weeks', f), t);
  }
  copy(path.join(wk, 'OldExams_Part1_2022_2024.m'), S('02_MATLAB/old_exams/OldExams_Part1_2022_2024.m'));
}

// 03 cheat sheets: built further down as screen pages (HTML), not the dense print PDFs.

// ---------- 2. Markdown -> HTML ----------
const allVaultFiles = (() => {
  const out = [];
  const walk = d => { for (const e of fs.readdirSync(d, { withFileTypes: true })) {
    if (e.name.startsWith('.')) continue;
    const p = path.join(d, e.name);
    e.isDirectory() ? walk(p) : out.push(p);
  } };
  walk(V); return out;
})();
const findInVault = name => {
  const base = path.basename(name);
  const hits = allVaultFiles.filter(p => path.basename(p) === base);
  if (hits.length > 1) { const exact = hits.find(p => p.endsWith(name)); if (exact) return exact; }
  return hits[0];
};

// Paths in the notes that point into the author's repo -> the kit's folders.
const PATH_REWRITES = [
  [/~\/DTU\/"5\. Semester\/Acoustics and Noise Control\/Exam\/offline_check\.sh"/g, '02_MATLAB/offline_check.sh'],
  [/~\/DTU\/"?5\. Semester\/Acoustics and Noise Control\/Exam\/matlab"?/g, '02_MATLAB/matlab'],
  [/~\/DTU\/5\. Semester\/Acoustics and Noise Control\/Exam\/toolkit\/?/g, '02_MATLAB/toolkit/'],
  [/5\. Semester\/Acoustics and Noise Control\/Exam\/toolkit/g, '02_MATLAB/toolkit'],
  [/5\. Semester\/Acoustics and Noise Control\/Exam\/matlab/g, '02_MATLAB/matlab'],
  [/(?:5\. Semester\/Acoustics and Noise Control\/)?Exam\/formulas\/acoustics-formulas\.html/g, '01_Formula_app/acoustics-formulas.html'],
  [/5\. Semester\/Acoustics and Noise Control\/Exam\/offline_check\.sh/g, '02_MATLAB/offline_check.sh'],
  [/(?:5\. Semester\/Acoustics and Noise Control\/)?Exam\/offline_test\//g, '02_MATLAB/offline_test/'],
  [/5\. Semester\/Acoustics and Noise Control\/Matlab\/OldExams_Part1/g, '02_MATLAB/old_exams/OldExams_Part1'],
  [/5\. Semester\/Acoustics and Noise Control\/Matlab\//g, '02_MATLAB/weeks/'],
];

// The exam-day checklist has lines about the author's own PCs; the README has a generic version.
function filterChecklist(md) {
  const lines = md.split('\n'); const out = [];
  for (let i = 0; i < lines.length; i++) {
    const l = lines[i];
    if (/^> \[!danger\] Test MATLAB offline/.test(l)) {
      while (i + 1 < lines.length && /^>/.test(lines[i + 1])) i++;
      out.push('> [!danger] Test MATLAB offline before the exam, not on the day',
        '> Many MATLAB installs use online licensing and may not start with Wi-Fi off. Start MATLAB once with Wi-Fi off, run `run_all_checks` in `02_MATLAB/toolkit` and make a test hand-in PDF. If it fails, re-activate MATLAB with an offline licence file while you are still online. Details: **Offline test** in `00_README.md`.');
      continue;
    }
    if (/Copy the toolkit locally|Obsidian vault opens offline/.test(l)) continue;
    out.push(l);
  }
  return replaceAll(out.join('\n'), [
    [/ \(both tools are installed on the Desktop PC; check the laptop with (`[^`]+`)\)/, ' (check that both are installed: $1)'],
    [' (already done by you for problem 1)', ''],
    ['Open Obsidian on ', 'Open '],
  ], 'checklist');
}

const ALLOWED_TAGS = 'br|sub|sup|b|i|u|em|strong|span|div|details|summary|kbd|mark|img|a|small|table|thead|tbody|tr|td|th|p|ul|ol|li|hr|code|pre|center|s|del|ins';
const strayLt = new RegExp(`<(?!\\/?(?:${ALLOWED_TAGS})\\b)`, 'g');
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');

function renderMath(tex, display, where) {
  try { return katex.renderToString(tex, { displayMode: display, throwOnError: true, strict: 'ignore', trust: false, output: 'html' }); }
  catch (e) {
    warn(`${where}: KaTeX could not render "${tex.slice(0, 80)}": ${e.message.split('\n')[0]}`);
    return katex.renderToString(tex, { displayMode: display, throwOnError: false, strict: 'ignore', output: 'html' });
  }
}

function mdToHtml(md, where, opts = {}) {
  md = md.replace(/^---\n[\s\S]*?\n---\n/, '');
  for (const [re, to] of PATH_REWRITES) md = md.replace(re, to);

  const store = []; // placeholders -> final HTML
  const ph = html => `@@K${store.push(html) - 1}@@`;

  // 2a. fenced code blocks (with optional blockquote prefix): mermaid -> placeholder, others untouched.
  const lines = md.split('\n'); const segs = []; let buf = [];
  for (let i = 0; i < lines.length; i++) {
    const m = lines[i].match(/^((?:\s*>)*\s*)(```+|~~~+)\s*([\w-]*)/);
    if (!m) { buf.push(lines[i]); continue; }
    const [, prefix, fence, lang] = m; const body = []; let j = i + 1;
    const pre = new RegExp('^' + prefix.replace(/[.*+?^${}()|[\]\\]/g, '\\$&').replace(/\s+/g, '\\s*'));
    while (j < lines.length && !lines[j].replace(pre, '').trim().startsWith(fence)) { body.push(lines[j].replace(pre, '')); j++; }
    segs.push({ text: buf.join('\n') }); buf = [];
    if (lang === 'mermaid') segs.push({ raw: prefix + ph(`<div class="mermaid-wrap"><pre class="mermaid">${esc(body.join('\n'))}</pre></div>`) });
    else segs.push({ raw: lines.slice(i, j + 1).join('\n') });
    i = j;
  }
  segs.push({ text: buf.join('\n') });

  // 2b. inside text: protect inline code, then maths, embeds, wikilinks, stray '<'.
  const textOut = segs.map(sg => {
    if (sg.raw !== undefined) return sg.raw;
    let t = sg.text; const codes = [];
    t = t.replace(/(`+)([\s\S]*?[^`])\1(?!`)/g, m => `@@C${codes.push(m) - 1}@@`);
    t = t.replace(/\\\$/g, '@@DOLLAR@@');
    t = t.replace(/\$\$([\s\S]+?)\$\$/g, (m, tex) => ph(renderMath(tex.replace(/\n(?:[ \t]*>)+[ \t]?/g, '\n').trim(), true, where)));
    t = t.replace(/\$(?=\S)((?:[^$\n]|\n(?!\s*\n))+?)(?<=\S)\$(?!\d)/g, (m, tex) => ph(renderMath(tex.replace(/\n(?:[ \t]*>)+[ \t]?/g, ' '), false, where)));
    t = t.replace(/!\[\[([^\]|]+?)(?:\\?\|(\d+)(?:x\d+)?)?\]\]/g, (m, target, w) => {
      const f = findInVault(target.trim());
      if (!f) { warn(`${where}: embed not found: ${target}`); return `*(figure ${esc(path.basename(target))} not included)*`; }
      if (!/\.(png|jpe?g|svg|gif|webp)$/i.test(f)) { warn(`${where}: non-image embed ${target}`); return esc(path.basename(target)); }
      return ph(`<img class="embed" src="${pathToFileURL(f).href}"${w ? ` style="width:${w}px"` : ''} alt="">`);
    });
    t = t.replace(/\[\[([^\]]+?)\]\]/g, (m, inner) => {
      const [target, alias] = inner.split(/\\?\|/);
      let label = alias;
      if (!label) { const [note, head] = target.split('#'); label = note ? (head ? `${note} › ${head}` : note) : head; }
      const href = opts.link && opts.link(target.trim());
      return href ? `<a class="wl" href="${esc(href)}">${label.replace(strayLt, '&lt;')}</a>` : `<span class="wl">${label.replace(strayLt, '&lt;')}</span>`;
    });
    t = t.replace(strayLt, '&lt;');
    t = t.replace(/@@DOLLAR@@/g, '\\$');
    t = t.replace(/@@C(\d+)@@/g, (m, i) => codes[+i]);
    return t;
  }).join('\n');

  // 2c. markdown-it with Obsidian callouts.
  const mdit = new MarkdownIt({ html: true, linkify: false, typographer: false, breaks: true });
  mdit.core.ruler.after('block', 'callouts', state => {
    const tk = state.tokens;
    for (let i = 0; i < tk.length; i++) {
      if (tk[i].type !== 'blockquote_open' || tk[i + 1]?.type !== 'paragraph_open' || tk[i + 2]?.type !== 'inline') continue;
      const m = tk[i + 2].content.match(/^\[!([\w-]+)\]([+-]?)[ \t]*(.*)(?:\n|$)/);
      if (!m) continue;
      const type = m[1].toLowerCase();
      const title = m[3].trim() || type[0].toUpperCase() + type.slice(1);
      tk[i].attrJoin('class', `callout callout-${type}`);
      const titleTok = new state.Token('html_block', '', 0);
      titleTok.content = `<div class="callout-title">${mdit.renderInline(title)}</div>\n`;
      const rest = tk[i + 2].content.slice(m[0].length);
      if (rest.trim()) { tk[i + 2].content = rest; tk.splice(i + 1, 0, titleTok); }
      else { tk.splice(i + 1, 3, titleTok); }
    }
  });
  let html = mdit.render(textOut);
  html = html.replace(/<li>\[ \]\s*/g, '<li class="task">\u2610 ').replace(/<li>\[[xX]\]\s*/g, '<li class="task">\u2611 ');
  html = html.replace(/@@K(\d+)@@/g, (m, i) => store[+i]);
  if (/@@K\d+@@/.test(html)) html = html.replace(/@@K(\d+)@@/g, (m, i) => store[+i]); // placeholders inside callout titles
  return html;
}

const CSS = `
@page { size: A4; margin: 16mm 15mm 18mm 15mm; }
:root { color-scheme: light; }
html { background: #fff; }
body { font-family: 'Noto Sans', 'Liberation Sans', 'Adwaita Sans', sans-serif; font-size: 10pt; line-height: 1.45; color: #1d1f23; background: #fff; margin: 0; }
h1 { font-size: 19pt; margin: 0 0 10pt; padding-bottom: 5pt; border-bottom: 2px solid #2b5797; color: #16325c; }
h2 { font-size: 14pt; margin: 16pt 0 6pt; color: #16325c; border-bottom: 1px solid #d5dbe5; padding-bottom: 2pt; break-after: avoid; }
h3 { font-size: 11.5pt; margin: 12pt 0 4pt; color: #1f3f73; break-after: avoid; }
h4, h5 { font-size: 10.5pt; margin: 10pt 0 3pt; break-after: avoid; }
p { margin: 4pt 0 6pt; }
a { color: #2b5797; text-decoration: none; }
.wl { color: #2b5797; }
code { font-family: 'JetBrainsMono NF', 'Liberation Mono', monospace; font-size: 8.6pt; background: #f1f3f6; padding: 0 2px; border-radius: 3px; }
pre { background: #f6f7f9; border: 1px solid #e1e4e8; border-radius: 4px; padding: 6pt 8pt; white-space: pre-wrap; word-break: break-word; font-size: 8.4pt; break-inside: avoid; }
pre code { background: none; padding: 0; }
table { border-collapse: collapse; margin: 6pt 0 8pt; font-size: 9pt; max-width: 100%; }
th, td { border: 1px solid #cdd3dc; padding: 3pt 5pt; vertical-align: top; }
th { background: #eef2f8; text-align: left; }
tr { break-inside: avoid; }
blockquote { margin: 6pt 0; padding: 2pt 10pt; border-left: 3px solid #c8ced8; color: #3a3f47; }
.callout { --c: #4a7bd0; --bg: #f1f5fc; border-left: 4px solid var(--c); background: var(--bg); border-radius: 4px; padding: 5pt 10pt 4pt; margin: 8pt 0; color: #1d1f23; break-inside: avoid-page; }
.callout-title { font-weight: 700; color: var(--c); margin: 0 0 3pt; }
.callout-title p { display: inline; }
.callout-note, .callout-info { --c: #2f6fd6; --bg: #eff5ff; }
.callout-abstract, .callout-summary { --c: #138d90; --bg: #edf8f8; }
.callout-tip, .callout-important { --c: #0f8a6a; --bg: #eaf7f2; }
.callout-success { --c: #2f8a3a; --bg: #eef8ef; }
.callout-question { --c: #b4690e; --bg: #fdf5e9; }
.callout-warning, .callout-todo { --c: #c26a00; --bg: #fff5e6; }
.callout-danger { --c: #c62f2f; --bg: #fdeeee; }
.callout-example { --c: #7349b8; --bg: #f4effb; }
.callout-quote { --c: #6b7280; --bg: #f4f5f7; }
img.embed { display: block; max-width: 100%; max-height: 120mm; margin: 6pt auto; break-inside: avoid; }
.mermaid-wrap { margin: 8pt 0; text-align: center; break-inside: avoid; }
.mermaid-wrap svg { max-width: 100% !important; height: auto; max-height: 200mm; }
pre.mermaid { background: none; border: none; }
.katex { font-size: 1.05em; }
.katex-display { margin: 5pt 0; overflow: hidden; }
ul, ol { margin: 3pt 0 6pt; padding-left: 18pt; }
li { margin: 1pt 0; }
hr { border: none; border-top: 1px solid #d5dbe5; margin: 10pt 0; }
li.task { list-style: none; margin-left: -14pt; }
`;

function page(title, body) {
  return `<!doctype html><html lang="en"><head><meta charset="utf-8"><title>${esc(title)}</title>
<link rel="stylesheet" href="${KATEX_CSS}"><style>${CSS}</style></head>
<body>${body}
<script src="${MERMAID_JS}"></script>
<script>
(async () => {
  try {
    mermaid.initialize({ startOnLoad: false, theme: 'default', securityLevel: 'loose', flowchart: { htmlLabels: true, useMaxWidth: true }, gantt: { useMaxWidth: true } });
    const n = document.querySelectorAll('pre.mermaid');
    if (n.length) await mermaid.run({ nodes: n });
    window.__mermaidErrors = [...document.querySelectorAll('pre.mermaid')].filter(p => !p.querySelector('svg')).length;
  } catch (e) { window.__mermaidErrors = String(e); }
  await document.fonts.ready;
  window.__ready = true;
})();
</script></body></html>`;
}

// ---------- 3. which notes go where ----------
const docs = [];
const add = (src, dir, name, filter) => docs.push({ src, dir, name: name || path.basename(src).replace(/\.md$/, ''), filter });
for (const n of ['MC Bank - 34840', 'Old Exams 2022-2024 - Worked', 'Exam Day Checklist - 34840'])
  add(path.join(V, 'Exam Prep', n + '.md'), '04_Exam_prep', n, n.startsWith('Exam Day') ? filterChecklist : null);
const byNumber = (dir, re) => fs.readdirSync(dir).filter(f => re.test(f)).sort((a, b) => +a.match(re)[1] - +b.match(re)[1]);
const lect = byNumber(path.join(V, 'Lecture Notes'), /^Lecture (\d+) - .*\.md$/);
const week = byNumber(path.join(V, 'Exercises/Work'), /^Week (\d+) - .*\.md$/);
if (lect.length !== 12) warn(`expected 12 lecture notes, found ${lect.length}`);
if (week.length !== 12) warn(`expected 12 week notes, found ${week.length}`);
lect.forEach(f => add(path.join(V, 'Lecture Notes', f), '05_Lecture_notes'));
week.forEach(f => add(path.join(V, 'Exercises/Work', f), '06_Worked_weeks', null, /^Week 4 /.test(f) ? md => replaceAll(md, [
  [/Run `python3 '5\. Semester\/Acoustics and Noise Control\/Week4\/check_week4\.py'` from the repository root\.[^\n]*/,
   'Run `02_MATLAB/weeks/Week4_Impedance_Intensity_Power.m` in MATLAB to reproduce the numbers.'],
], 'Week 4') : null));

// README (also as PDF)
const readme = fs.readFileSync(path.join(HERE, 'kit_README.md'), 'utf8').replace(/\{\{DATE\}\}/g, DATE).replace(/\{\{CHECKS\}\}/g, CHECKS);
fs.writeFileSync(S('00_README.md'), readme);
docs.unshift({ text: readme, dir: '.', name: 'README', title: '34840 Exam Kit' });

// ---------- 4. print ----------
const TMP = fs.mkdtempSync(path.join(os.tmpdir(), 'kit-html-'));
const browser = await puppeteer.launch({ executablePath: CHROME, headless: true, args: ['--no-sandbox', '--allow-file-access-from-files', '--font-render-hinting=none'],
  env: { ...process.env, TMPDIR: '/tmp' } }); // Chromium's socket path breaks on a long TMPDIR
try {
  for (const d of docs) {
    let md = d.text ?? fs.readFileSync(must(d.src), 'utf8');
    if (d.filter) md = d.filter(md);
    const body = mdToHtml(md, d.name);
    const htmlFile = path.join(TMP, d.name.replace(/[^\w.-]+/g, '_') + '.html');
    fs.writeFileSync(htmlFile, page(d.title || d.name, body));
    const pg = await browser.newPage();
    pg.on('pageerror', e => warn(`${d.name}: page error ${e.message}`));
    pg.on('requestfailed', r => warn(`${d.name}: failed to load ${r.url().slice(0, 120)}`));
    await pg.goto(pathToFileURL(htmlFile).href, { waitUntil: 'load' });
    await pg.waitForFunction('window.__ready === true', { timeout: 120000 });
    const merr = await pg.evaluate('window.__mermaidErrors');
    if (merr) warn(`${d.name}: mermaid problem: ${merr}`);
    const broken = await pg.evaluate(() => [...document.images].filter(i => !i.complete || !i.naturalWidth).map(i => i.src));
    if (broken.length) warn(`${d.name}: images not loaded: ${broken.join(', ')}`);
    const out = S(d.dir, d.name + '.pdf');
    mkdirp(path.dirname(out));
    await pg.pdf({
      path: out, format: 'A4', printBackground: true, preferCSSPageSize: true,
      displayHeaderFooter: true, headerTemplate: '<span></span>',
      footerTemplate: `<div style="font-size:7.5pt;color:#888;width:100%;padding:0 15mm;display:flex;justify-content:space-between;font-family:sans-serif"><span>34840 exam kit · ${esc(d.title || d.name)}</span><span><span class="pageNumber"></span> / <span class="totalPages"></span></span></div>`,
    });
    await pg.close();
    console.log('PDF ' + path.relative(STAGE, out));
  }
} finally { await browser.close(); fs.rmSync(TMP, { recursive: true, force: true }); }

// ---------- 4b. cheat sheets as screen pages ----------
// One self-contained HTML file each (KaTeX fonts inlined, no scripts from outside): sidebar with
// the sections, a filter box, wide tables. Meant to sit next to MATLAB on a laptop, not to be printed.
const katexCssInline = (() => {
  const dir = path.dirname(require.resolve('katex/dist/katex.min.css'));
  return fs.readFileSync(path.join(dir, 'katex.min.css'), 'utf8')
    .replace(/src:url\(fonts\/([^)]+?\.woff2)\) format\("woff2"\)[^;}]*/g, (m, f) =>
      `src:url(data:font/woff2;base64,${fs.readFileSync(path.join(dir, 'fonts', f)).toString('base64')}) format("woff2")`);
})();
if (/url\(fonts\//.test(katexCssInline)) warn('KaTeX CSS still references font files');

const kitHref = target => {
  const name = target.split('#')[0].replace(/\.(pdf|md)$/i, '').trim();
  if (/^(Cheat Sheet|Quick Tables) - 34840$/.test(name)) return encodeURIComponent(name) + '.html';
  const d = docs.find(x => x.name === name && x.dir !== '.');
  return d ? `../${d.dir}/${encodeURIComponent(name)}.pdf` : null;
};

const SCREEN_CSS = `
:root { color-scheme: light dark; --bg:#fbfbfa; --fg:#1d1f23; --mut:#5d6470; --line:#d9dee6; --head:#16325c; --acc:#2b5797; --th:#eef2f8; --side:#f2f4f7; --zebra:#f7f8fa; --code:#eef0f3; --hit:#fff1a8; }
@media (prefers-color-scheme: dark) { :root { --bg:#16181c; --fg:#e4e6ea; --mut:#9aa3af; --line:#333a44; --head:#9cc0ff; --acc:#8ab4ff; --th:#232a35; --side:#1d2026; --zebra:#1b1e23; --code:#262b33; --hit:#5a4b00; } }
* { box-sizing: border-box; }
html { scroll-behavior: smooth; scroll-padding-top: 12px; }
body { margin: 0; background: var(--bg); color: var(--fg); font: 16px/1.55 'Noto Sans','Liberation Sans','Segoe UI',system-ui,sans-serif; }
.wrap { display: grid; grid-template-columns: 290px minmax(0, 1fr); min-height: 100vh; }
nav { position: sticky; top: 0; height: 100vh; overflow-y: auto; background: var(--side); border-right: 1px solid var(--line); padding: 16px 14px 24px; font-size: 14px; }
nav .title { font-weight: 700; color: var(--head); font-size: 16px; margin: 0 0 4px; }
nav .other { display: block; margin: 0 0 12px; font-size: 13px; }
nav input { width: 100%; padding: 7px 9px; font: inherit; border: 1px solid var(--line); border-radius: 6px; background: var(--bg); color: var(--fg); margin-bottom: 10px; }
nav ol { list-style: none; margin: 0; padding: 0; }
nav li a { display: block; padding: 4px 8px; border-radius: 5px; color: var(--fg); text-decoration: none; line-height: 1.3; }
nav li a:hover { background: var(--th); }
nav li a.on { background: var(--acc); color: #fff; }
nav li.hide { display: none; }
nav .hint { color: var(--mut); font-size: 12px; margin-top: 12px; }
main { padding: 22px 40px 80px; max-width: 1250px; }
h1 { font-size: 28px; color: var(--head); margin: 0 0 14px; }
section { border-top: 1px solid var(--line); padding-top: 6px; margin-top: 18px; }
section.hide { display: none; }
h2 { font-size: 22px; color: var(--head); margin: 10px 0 10px; }
h3 { font-size: 18px; color: var(--head); margin: 18px 0 8px; }
p { margin: 6px 0 10px; }
a { color: var(--acc); }
.wl { color: var(--acc); }
code { font-family: 'JetBrainsMono NF','Liberation Mono',Consolas,monospace; font-size: .88em; background: var(--code); padding: 1px 4px; border-radius: 4px; }
table { border-collapse: collapse; margin: 8px 0 14px; font-size: 15px; }
th, td { border: 1px solid var(--line); padding: 6px 10px; vertical-align: top; text-align: left; }
th { background: var(--th); position: sticky; top: 0; }
tbody tr:nth-child(even) { background: var(--zebra); }
.tw { overflow-x: auto; }
blockquote { margin: 10px 0; padding: 4px 14px; border-left: 3px solid var(--line); }
.callout { --c:#2f6fd6; border-left: 4px solid var(--c); background: color-mix(in srgb, var(--c) 9%, var(--bg)); border-radius: 6px; padding: 8px 14px 6px; margin: 12px 0; }
.callout-title { font-weight: 700; color: var(--c); margin-bottom: 4px; }
.callout-title p { display: inline; }
.callout-tip, .callout-important { --c:#0f8a6a; } .callout-warning, .callout-todo { --c:#c26a00; } .callout-danger { --c:#c62f2f; }
.callout-example { --c:#7349b8; } .callout-question { --c:#b4690e; } .callout-success { --c:#2f8a3a; } .callout-abstract, .callout-summary { --c:#138d90; }
.katex { font-size: 1.08em; }
.katex-display { overflow-x: auto; overflow-y: hidden; padding: 2px 0; }
mark { background: var(--hit); color: inherit; }
ul, ol { padding-left: 24px; }
@media (max-width: 900px) { .wrap { grid-template-columns: 1fr; } nav { position: static; height: auto; } main { padding: 16px; } }
`;

const SCREEN_JS = `
(() => {
  const secs = [...document.querySelectorAll('main section')];
  const links = [...document.querySelectorAll('nav li a')];
  const box = document.getElementById('q');
  const strip = () => document.querySelectorAll('mark').forEach(m => m.replaceWith(...m.childNodes));
  function mark(el, q) {
    const w = document.createTreeWalker(el, NodeFilter.SHOW_TEXT, { acceptNode: n =>
      n.parentElement.closest('.katex, script, style') ? NodeFilter.FILTER_REJECT : NodeFilter.FILTER_ACCEPT });
    const hits = []; let n; while ((n = w.nextNode())) if (n.data.toLowerCase().includes(q)) hits.push(n);
    for (const t of hits) { const i = t.data.toLowerCase().indexOf(q); const r = t.splitText(i); r.splitText(q.length);
      const m = document.createElement('mark'); r.replaceWith(m); m.appendChild(r); }
  }
  box.addEventListener('input', () => {
    strip(); document.querySelectorAll('main').forEach(m => m.normalize());
    const q = box.value.trim().toLowerCase();
    secs.forEach((s, i) => { const hit = !q || s.textContent.toLowerCase().includes(q);
      s.classList.toggle('hide', !hit); links[i]?.parentElement.classList.toggle('hide', !hit); if (hit && q) mark(s, q); });
  });
  document.addEventListener('keydown', e => { if (e.key === '/' && document.activeElement !== box) { e.preventDefault(); box.focus(); box.select(); }
    if (e.key === 'Escape') { box.value = ''; box.dispatchEvent(new Event('input')); box.blur(); } });
  const io = new IntersectionObserver(es => es.forEach(e => { if (e.isIntersecting) {
    links.forEach(a => a.classList.toggle('on', a.getAttribute('href') === '#' + e.target.id)); } }), { rootMargin: '0px 0px -75% 0px' });
  secs.forEach(s => io.observe(s));
})();
`;

function screenPage(name, md) {
  let body = mdToHtml(md, name, { link: kitHref });
  body = body.replace(/<table>/g, '<div class="tw"><table>').replace(/<\/table>/g, '</table></div>');
  const h1 = (body.match(/<h1>([\s\S]*?)<\/h1>/) || [, name])[1];
  body = body.replace(/<h1>[\s\S]*?<\/h1>/, '');
  const parts = body.split(/(?=<h2>)/);
  const toc = []; let n = 0;
  const sections = parts.map(p => {
    const m = p.match(/^<h2>([\s\S]*?)<\/h2>/);
    const label = m ? m[1].replace(/<[^>]+>/g, '').trim() : 'Overview';
    const id = 's' + n++;
    toc.push(`<li><a href="#${id}">${esc(label)}</a></li>`);
    return `<section id="${id}">${p}</section>`;
  });
  const other = /Cheat Sheet/.test(name) ? 'Quick Tables - 34840' : 'Cheat Sheet - 34840';
  return `<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>${esc(name)}</title>${body.includes('class="katex') ? `<style>${katexCssInline}</style>` : ''}<style>${SCREEN_CSS}</style></head><body>
<div class="wrap"><nav><div class="title">${h1}</div>
<a class="other" href="${encodeURIComponent(other)}.html">→ ${esc(other)}</a>
<input id="q" type="search" placeholder="Filter sections…  ( / )" autocomplete="off">
<ol>${toc.join('')}</ol>
<div class="hint">Press <b>/</b> to filter, <b>Esc</b> to clear. Formula solver: <a href="../01_Formula_app/acoustics-formulas.html">01_Formula_app</a>.</div></nav>
<main><h1>${h1}</h1>${sections.join('\n')}</main></div>
<script>${SCREEN_JS}</script></body></html>`;
}

for (const name of ['Cheat Sheet - 34840', 'Quick Tables - 34840']) {
  const md = replaceAll(fs.readFileSync(must(path.join(V, 'Exam Prep', name + '.md')), 'utf8'),
    name.startsWith('Cheat') ? [[/^> Printable version: .*\n/m, ''], [' ([[Quick Tables - 34840.pdf|PDF]])', '']]
      : [[/This note, the printable \[\[Quick Tables - 34840\.pdf\|PDF\]\] \(A4 landscape, 2 pages\) and the \*\*Quick tables\*\* page of the offline formula sheets \(`[^`]+`\)\. All three are generated from one file, `formulas\/src\/tables\.js`; rerun `node gen_tables\.js` after editing it\./,
          'This page and the **Quick tables** page of the formula app (`01_Formula_app/acoustics-formulas.html`) hold the same tables.'],
         [' Do not edit this note by hand.', ''], ['Same data in three places', 'Same data in two places']], name);
  const html = screenPage(name, md);
  if (/(?:src|href)=["']https?:/i.test(html)) warn(`${name}: screen page links to the web`);
  mkdirp(S('03_Cheat_sheets'));
  fs.writeFileSync(S('03_Cheat_sheets', name + '.html'), html);
  console.log('HTML 03_Cheat_sheets/' + name + '.html');
}

// ---------- 5. zip ----------
mkdirp(path.dirname(OUT));
fs.rmSync(OUT, { force: true });
execFileSync('zip', ['-r', '-q', '-X', OUT, KIT], { cwd: STAGE_ROOT });
const nFiles = execFileSync('zipinfo', ['-1', OUT]).toString().split('\n').filter(l => l && !l.endsWith('/')).length;
const size = fs.statSync(OUT).size;
console.log(`\nZip: ${OUT}\nSize: ${(size / 1048576).toFixed(1)} MB (${size} bytes)\nFiles: ${nFiles}`);
if (warnings.length) { console.log(`\n${warnings.length} warning(s):`); warnings.forEach(w => console.log('  - ' + w)); }
