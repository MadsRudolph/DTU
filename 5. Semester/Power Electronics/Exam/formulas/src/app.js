// UI for the formula sheets. Plain DOM, no framework.
(function () {
  'use strict';
  const { TOPICS, CONSTANTS, COURSE_DIR, EXAM_NOTES } = window.FORMULAS;
  const obsidian = rel => 'obsidian://open?path=' + encodeURIComponent(COURSE_DIR + rel);
  const E = window.ENGINE;
  const PLOTS = window.PLOTS, PREVIEWS = window.PLOT_PREVIEWS || {};
  const FUNC = fn => PLOTS.FUNCS.find(f => f.fn === fn);
  const $ = (sel, el = document) => el.querySelector(sel);
  const h = (tag, attrs = {}, ...kids) => {
    const el = document.createElement(tag);
    for (const [k, v] of Object.entries(attrs)) {
      if (k === 'class') el.className = v;
      else if (k === 'html') el.innerHTML = v;
      else if (k.startsWith('on')) el.addEventListener(k.slice(2), v);
      else if (v !== undefined && v !== null && v !== false) el.setAttribute(k, v);
    }
    for (const kid of kids.flat()) if (kid !== null && kid !== undefined && kid !== false) el.append(kid.nodeType ? kid : document.createTextNode(kid));
    return el;
  };
  const tex = (s, display) => {
    try { return katex.renderToString(s, { throwOnError: false, displayMode: !!display }); } catch (e) { return s; }
  };

  // ---------------- state ----------------
  const KEY = 'power-formula-sheets-v1';
  let store = {};
  try { store = JSON.parse(localStorage.getItem(KEY)) || {}; } catch (e) { store = {}; }
  store.topics = store.topics || {};
  store.consts = store.consts || {};
  store.widgets = store.widgets || {};
  const save = () => { try { localStorage.setItem(KEY, JSON.stringify(store)); } catch (e) { /* private mode */ } };
  const constValues = () => Object.fromEntries(Object.entries(CONSTANTS).map(([k, c]) => {
    const v = E.parseInput(store.consts[k]);
    return [k, Number.isFinite(v) ? v : c.value];
  }));

  let current = null;     // topic object
  let lastResult = null;

  // ---------------- sidebar ----------------
  function buildSidebar() {
    const nav = $('#topics');
    nav.innerHTML = '';
    nav.append(h('a', { href: '#plots', 'data-id': 'plots', class: 'plots-link' }, '📈 Plot functions (pe_…)'));
    nav.append(h('a', { href: '../book/book-search.html', target: '_blank', class: 'plots-link' }, '📖 Book search (Rashid)'));
    TOPICS.forEach(t => {
      nav.append(h('a', { href: '#' + t.id, 'data-id': t.id }, t.title));
    });
    const cbox = $('#consts');
    cbox.innerHTML = '';
    const ex = $('#examnotes');
    ex.innerHTML = '';
    EXAM_NOTES.forEach(([label, rel]) => ex.append(h('a', { href: obsidian(rel) }, label)));
    cbox.append(h('button', { class: 'const-copy', title: 'Copy the constants as one MATLAB line', onclick: () => copyText(CONST_LINE(), 'Constants copied') }, 'Copy constants for MATLAB'));
    Object.entries(CONSTANTS).filter(([, c]) => c.editable).forEach(([k, c]) => {
      const inp = h('input', { value: store.consts[k] ?? String(c.value), 'aria-label': c.name, spellcheck: 'false' });
      inp.addEventListener('input', () => {
        store.consts[k] = inp.value; save();
        inp.classList.toggle('invalid', !Number.isFinite(E.parseInput(inp.value)));
        refresh();
      });
      cbox.append(h('label', { class: 'const', title: c.name }, h('span', { class: 'sym', html: tex(c.sym) }), inp, h('span', { class: 'unit' }, c.unit)));
    });
    markNav();
  }
  function markNav() {
    document.querySelectorAll('#topics a').forEach(a => {
      const id = a.dataset.id;
      a.classList.toggle('active', current && current.id === id);
      const t = store.topics[id];
      a.classList.toggle('used', !!t && Object.values(t).some(v => String(v).trim() !== ''));
    });
  }

  // ---------------- topic page ----------------
  function showTopic(id, focusFormula) {
    const t = TOPICS.find(x => x.id === id) || TOPICS[0];
    current = t;
    store.topics[t.id] = store.topics[t.id] || {};
    const main = $('#main');
    main.innerHTML = '';
    main.append(
      h('header', { class: 'topic-head' },
        h('div', {},
          h('h1', {}, t.title),
          h('p', { class: 'blurb' }, t.blurb),
          t.sym ? h('p', { class: 'symwarn' }, h('b', {}, 'Symbols on this page: '), t.sym) : null,
          t.notes ? h('p', { class: 'notes' }, 'In Obsidian: ', ...t.notes.flatMap(([label, rel], j) => [j ? ' · ' : '', h('a', { href: obsidian(rel), title: rel.split('/').pop().replace(/\.md$/, '') }, label)])) : null),
        h('div', { class: 'actions' },
          h('button', { onclick: () => copyMatlab(false), title: 'Constants, your given values and the MATLAB line of every formula used, ready to paste into a live script' }, 'Copy as MATLAB'),
          h('button', { onclick: copyWorking, title: 'Copy the given values and every worked step as plain text' }, 'Copy working'),
          h('button', { onclick: clearTopic }, 'Clear'))),
      h('p', { class: 'help' }, 'Type what you know. Whatever follows from it appears in blue, with the working underneath. Fields accept arithmetic and units, like 220*sqrt(2), 50mH, 200uF (or µF), 2.2k, 6us, 80%. Angles are in degrees. Capital V, I = rms (or DC); lowercase v, i = instantaneous; subscript m or p = peak; dc, a, avg = average. Power, PF and TUF use rms.')
    );
    main.append(givensPanel(t), resultsPanel(t));
    if (PLOTS.ON_PAGE[t.id]) main.append(plotsPanel(t));
    t.formulas.forEach((F, i) => main.append(formulaRow(t, F, i)));
    (t.widgets || []).forEach(w => main.append(WIDGETS[w](t)));
    markNav();
    refresh();
    if (focusFormula !== undefined) {
      const el = document.getElementById(`f-${t.id}-${focusFormula}`);
      if (el) { el.scrollIntoView({ block: 'center' }); el.classList.add('flash'); setTimeout(() => el.classList.remove('flash'), 1400); const i = $('input', el); if (i) i.focus(); }
    } else main.scrollTop = 0, window.scrollTo(0, 0);
  }

  // The page's input quantities, in groups: the topic's own list, or every quantity no formula produces
  // (plus t.extraGivens), grouped by the first formula that uses it ("RC: peak current" -> "RC").
  function givenGroups(t) {
    if (t.givens) return Array.isArray(t.givens[0]) ? t.givens : [['', t.givens]];
    const out = new Set(t.formulas.map(F => F.vars[0]));
    const keys = [...new Set(t.formulas.flatMap(F => F.vars))].filter(k => !out.has(k) || (t.extraGivens || []).includes(k));
    const groups = [];
    keys.forEach(k => {
      const F = t.formulas.find(F => F.vars.includes(k));
      const label = F.name.split(/[:,]/)[0].trim();
      const g = groups.find(g => g[0] === label);
      if (g) g[1].push(k); else groups.push([label, [k]]);
    });
    return groups;
  }
  function givensPanel(t) {
    const groups = givenGroups(t);
    const n = groups.reduce((s, g) => s + g[1].length, 0);
    return h('section', { class: 'givens', id: 'givens' },
      h('h3', {}, 'Givens'),
      h('p', { class: 'note' }, 'Type the numbers from the question here once (units are fine: 50mH, 200uF, 6us). Every formula below, the tables and the MATLAB pick them up. Leave a box empty if the question does not have it.'),
      ...groups.map(([label, keys]) => h('div', { class: 'ggroup' + (groups.length > 1 ? ' labelled' : '') },
        groups.length > 1 && label ? h('span', { class: 'glabel' }, label) : null,
        h('div', { class: 'fields' }, keys.map(k => varField(t, k))))),
      (t.widgets || []).length ? h('button', { class: 'to-table', onclick: () => { const w = $('.widget'); if (w) w.scrollIntoView({ block: 'start', behavior: 'smooth' }); } }, 'Jump to the table and its MATLAB block ↓') : null);
  }
  // Everything worked out, with a tick box each: copy only what you need, as MATLAB or as an answer line.
  function resultsPanel(t) {
    return h('section', { class: 'results-panel', id: 'results' },
      h('div', { class: 'rp-head' },
        h('h3', {}, 'Results'),
        h('span', { class: 'rp-actions' },
          h('button', { onclick: () => setPicks(true) }, 'all'),
          h('button', { onclick: () => setPicks(false) }, 'none'),
          h('button', { class: 'main', onclick: () => copyMatlab(true), title: 'Givens + the ticked results, each with its formula as text, ready for a live script (run tidy_mlx after pasting to turn the %| lines into text and equations)' }, 'Copy ticked as MATLAB'),
          h('button', { class: 'main', onclick: copyAnswer, title: 'One comment line with the ticked values and units' }, 'Copy answer line'))),
      h('p', { class: 'rp-count note' }),
      h('div', { class: 'rp-list' }));
  }
  // nothing is ticked until you tick it (picks2: the old store ticked everything by default)
  const picks = t => (store.picks2 = store.picks2 || {}, store.picks2[t.id] = store.picks2[t.id] || {});
  const picked = (t, k) => picks(t)[k] === true;
  // the ticked results plus everything they are worked out from (what "Copy ticked" will contain)
  function closure(t, res) {
    const want = new Set();
    const add = k => { if (want.has(k) || !(k in res.info)) return; want.add(k); t.formulas[res.info[k].from].vars.forEach(add); };
    Object.keys(res.info).forEach(k => { if (picked(t, k)) add(k); });
    plotCalls(t, res).filter(p => p.line && picks(t)['#p' + p.j] === true).forEach(p => Object.keys(res.info).forEach(k => { if (new RegExp('\\b' + k + '\\b').test(p.line)) add(k); }));
    return want;
  }
  function markDeps(t, res) {
    const want = closure(t, res);
    let nt = 0, nd = 0;
    document.querySelectorAll('#results .rp-row').forEach(r => {
      const k = r.dataset.key, on = $('input', r).checked;
      const dep = !on && want.has(k);
      r.classList.toggle('dep', dep); r.classList.toggle('on', on);
      if (on) nt++; if (dep) nd++;
    });
    const c = $('#results .rp-count');
    if (c) c.textContent = nt ? `${nt} ticked${nd ? ` + ${nd} needed to work them out (marked "needed", copied too)` : ''}` : 'Tick what the question asks for.';
  }
  function setPicks(on) {
    const t = current, p = picks(t);
    Object.keys(lastResult.info).forEach(k => { p[k] = on; });
    document.querySelectorAll('.widget').forEach((w, j) => { p['#w' + j] = on; });
    (PLOTS.ON_PAGE[t.id] || []).forEach((x, j) => { p['#p' + j] = on; });
    save(); refresh();
  }
  function updateResults(t, res) {
    const list = $('#results .rp-list');
    if (!list) return;
    list.innerHTML = '';
    const solved = Object.entries(res.info).sort((a, b) => a[1].order - b[1].order);
    const tables = [...document.querySelectorAll('.widget')].map((w, j) => [w, j]).filter(([w]) => w._matlab);
    $('#results').classList.toggle('empty', !solved.length && !tables.length);
    if (!solved.length && !tables.length) { list.append(h('p', { class: 'note' }, 'Nothing worked out yet. Type the givens above.')); return; }
    solved.forEach(([k, inf]) => {
      const [sym, unit, name] = t.vars[k];
      const cb = h('input', { type: 'checkbox' }); cb.checked = picked(t, k);
      cb.addEventListener('change', () => { picks(t)[k] = cb.checked; save(); markDeps(t, lastResult); });
      list.append(h('label', { class: 'rp-row', 'data-key': k }, cb,
        h('span', { class: 'rp-sym', html: tex(sym) }),
        h('span', { class: 'rp-val' }, `${E.fmt(res.values[k], unit)}${unit ? ' ' + unit : ''}`),
        h('span', { class: 'rp-name' }, name),
        h('a', { class: 'rp-from', href: `#${t.id}/${inf.from}` }, t.formulas[inf.from].name)));
    });
    tables.forEach(([w, j]) => {
      const cb = h('input', { type: 'checkbox' }); cb.checked = picks(t)['#w' + j] === true;
      cb.addEventListener('change', () => { picks(t)['#w' + j] = cb.checked; save(); markDeps(t, lastResult); });
      list.append(h('label', { class: 'rp-row', 'data-key': '#w' + j }, cb, h('span', { class: 'rp-sym' }, '▦'), h('span', { class: 'rp-val' }, 'table'),
        h('span', { class: 'rp-name' }, $('h3', w).textContent + ': the whole sum as a MATLAB block'), h('span', {})));
    });
    plotCalls(t, res).filter(p => p.line).forEach(p => {
      const cb = h('input', { type: 'checkbox' }); cb.checked = picks(t)['#p' + p.j] === true;
      cb.addEventListener('change', () => { picks(t)['#p' + p.j] = cb.checked; save(); markDeps(t, lastResult); });
      list.append(h('label', { class: 'rp-row', 'data-key': '#p' + p.j }, cb, h('span', { class: 'rp-sym' }, '📈'), h('span', { class: 'rp-val' }, 'plot'),
        h('span', { class: 'rp-name' }, p.name + ': ' + p.line), h('a', { class: 'rp-from', href: '#plots-here', onclick: e => { e.preventDefault(); $('#plots-here').scrollIntoView({ behavior: 'smooth' }); } }, 'preview')));
    });
  }

  // The page's plotkit calls: the MATLAB line uses the page's variable names, so it runs after the givens block.
  const pageValues = res => Object.fromEntries(Object.entries(res.values || {}).filter(([, v]) => Number.isFinite(v)));
  const plotCalls = (t, res) => (PLOTS.ON_PAGE[t.id] || []).map((p, j) => {
    const v = pageValues(res);
    const line = p.need.every(k => k in v) ? p.call(v) : null;
    return { ...p, j, line, missing: p.need.filter(k => !(k in v)) };
  });
  // the same line with the numbers put in, to show what MATLAB will get
  const withNumbers = (t, line, res) => line.replace(/\b([A-Za-z]\w*)\b(?!\s*[=(])/g, (m, k) =>
    t.vars[k] && Number.isFinite(res.values[k]) ? E.matlabInput(E.fmt(res.values[k])) : m);
  function plotsPanel(t) {
    return h('section', { class: 'plots-panel', id: 'plots-here' },
      h('div', { class: 'rp-head' }, h('h3', {}, 'Plot it in MATLAB'),
        h('a', { href: '#plots', class: 'pp-all' }, 'all plot functions →')),
      h('p', { class: 'note' }, 'One line draws the figure and prints the key numbers. Ticked plots are added at the end of "Copy ticked as MATLAB" (and always to "Copy as MATLAB").'),
      h('div', { class: 'pp-list' }));
  }
  function updatePlots(t, res) {
    const list = $('#plots-here .pp-list');
    if (!list) return;
    list.innerHTML = '';
    plotCalls(t, res).forEach(p => {
      const card = h('div', { class: 'pp-card' + (p.line ? '' : ' off') },
        PREVIEWS[p.preview || p.fn] ? h('img', { src: PREVIEWS[p.preview || p.fn], alt: p.fn, loading: 'lazy' }) : null,
        h('div', {},
          h('div', { class: 'pp-name' }, p.name),
          p.line ? h('code', { class: 'ml', title: 'Click to copy', onclick: () => copyText(p.line, 'Plot line copied') }, p.line) : h('p', { class: 'note' }, 'Needs: ' + p.missing.map(k => t.vars[k][2]).join(', ')),
          p.line ? h('code', { class: 'pp-num' }, '= ' + withNumbers(t, p.line, res)) : null,
          h('p', { class: 'note' }, FUNC(p.fn).what)));
      list.append(card);
    });
  }

  function varField(t, k) {
    const [sym, unit, name] = t.vars[k];
    const inp = h('input', { 'data-key': k, inputmode: 'decimal', spellcheck: 'false', autocomplete: 'off', 'aria-label': name });
    inp.addEventListener('input', () => {
      const s = inp.value;
      if (s.trim() === '') delete store.topics[t.id][k]; else store.topics[t.id][k] = s;
      save(); refresh(inp);
    });
    inp.addEventListener('focus', () => { if (inp.classList.contains('computed')) inp.select(); });
    inp.addEventListener('keydown', e => { if (e.key === 'Escape') { inp.value = ''; inp.dispatchEvent(new Event('input')); } });
    return h('label', { class: 'field', title: name + (unit ? ` (${unit})` : '') },
      h('span', { class: 'sym', html: tex(sym) }), inp, unit ? h('span', { class: 'unit' }, unit) : null, h('span', { class: 'gname' }, name));
  }

  function formulaRow(t, F, i) {
    const fields = F.vars.map(k => {
      const [sym, unit, name] = t.vars[k];
      const inp = h('input', { 'data-key': k, inputmode: 'decimal', spellcheck: 'false', autocomplete: 'off', 'aria-label': name });
      inp.addEventListener('input', () => {
        const s = inp.value;
        if (s.trim() === '') delete store.topics[t.id][k]; else store.topics[t.id][k] = s;
        save(); refresh(inp);
      });
      inp.addEventListener('focus', () => { if (inp.classList.contains('computed')) inp.select(); });
      inp.addEventListener('keydown', e => {
        if (e.key === 'Escape') { inp.value = ''; inp.dispatchEvent(new Event('input')); }
      });
      return h('label', { class: 'field', title: name + (unit ? ` (${unit})` : '') },
        h('span', { class: 'sym', html: tex(sym) }), inp, unit ? h('span', { class: 'unit' }, unit) : null);
    });
    return h('section', { class: 'formula', id: `f-${t.id}-${i}`, 'data-i': i },
      h('h3', {}, F.name),
      h('div', { class: 'tex', html: tex(F.tex, true) }),
      matlabBox(t, F, i),
      h('div', { class: 'fields' }, fields),
      h('p', { class: 'where' }, ...F.vars.flatMap((k, j) => {
        const [sym, unit, name] = t.vars[k];
        return [j ? h('span', { class: 'sep' }, ' · ') : '', h('span', { html: tex(sym) }), ` ${name}${unit ? ' (' + unit + ')' : ''}`];
      }), ...whereConsts(F)),
      h('div', { class: 'work' }),
      F.note ? h('p', { class: 'note' }, F.note) : null);
  }

  function givenNumbers(t) {
    const g = {};
    for (const [k, raw] of Object.entries(store.topics[t.id] || {})) {
      const v = E.parseInput(raw);
      if (Number.isFinite(v)) g[k] = v;
    }
    return g;
  }

  function refresh(activeInput) {
    if (!current) return;
    const t = current;
    const raws = store.topics[t.id] || {};
    const consts = constValues();
    const res = E.propagate(t, givenNumbers(t), consts);
    lastResult = res;
    document.querySelectorAll('#givens input[data-key]').forEach(inp => {
      const k = inp.dataset.key, unit = t.vars[k][1], raw = raws[k];
      inp.classList.remove('computed', 'given', 'invalid');
      if (raw !== undefined) { inp.classList.add(Number.isFinite(E.parseInput(raw)) ? 'given' : 'invalid'); if (inp !== activeInput) inp.value = raw; }
      else if (k in res.info) { inp.classList.add('computed'); if (inp !== activeInput) inp.value = E.fmt(res.values[k], unit); }
      else if (inp !== activeInput) inp.value = '';
    });
    document.querySelectorAll('#main .formula').forEach(sec => {
      const i = +sec.dataset.i, F = t.formulas[i], row = res.rows[i];
      sec.querySelectorAll('input[data-key]').forEach(inp => {
        const k = inp.dataset.key, unit = t.vars[k][1];
        const raw = raws[k];
        inp.classList.remove('computed', 'given', 'invalid');
        if (raw !== undefined) {
          inp.classList.add(Number.isFinite(E.parseInput(raw)) ? 'given' : 'invalid');
          if (inp !== activeInput && inp !== document.activeElement) inp.value = raw;
          else if (inp !== activeInput && inp.value !== raw) inp.value = raw;
          inp.title = '';
        } else if (k in res.info) {
          inp.classList.add('computed');
          if (inp !== activeInput) inp.value = E.fmt(res.values[k], unit);
          inp.title = 'Worked out from: ' + t.formulas[res.info[k].from].name;
        } else {
          if (inp !== activeInput) inp.value = '';
          inp.title = '';
        }
      });
      const mb = $('.mlbox', sec);
      if (mb) mb._auto(row.solved);
      const work = $('.work', sec);
      work.innerHTML = '';
      work.className = 'work';
      if (row.solved) {
        work.append(workLine(t, F, row.solved, res, consts));
        const alt = res.info[row.solved].roots.filter(r => r !== res.values[row.solved]);
        if (alt.length) work.append(h('div', { class: 'alt' }, `Other solution${alt.length > 1 ? 's' : ''}: ${alt.slice(0, 4).map(r => E.fmt(r, t.vars[row.solved][1])).join(', ')} ${t.vars[row.solved][1]}. Type the one you want if the blue value is the wrong branch.`));
        sec.classList.add('active');
      } else if (row.mismatch) {
        const k = row.mismatch.key;
        work.classList.add('warn');
        work.append(row.mismatch.value === undefined
          ? `These values can’t all hold at once.`
          : `These values disagree: with the others, this formula gives ${plainSym(t, k)} = ${E.fmt(row.mismatch.value, t.vars[k][1])} ${t.vars[k][1]}.`);
        sec.classList.add('active');
      } else if (row.noSolution) {
        work.classList.add('warn');
        work.append(`No real value of ${plainSym(t, row.noSolution)} fits these numbers.`);
        sec.classList.add('active');
      } else {
        sec.classList.toggle('active', F.vars.some(k => k in raws || k in res.info));
      }
    });
    document.querySelectorAll('#main .widget').forEach(w => w._update && w._update(res));
    updateResults(t, res);
    updatePlots(t, res);
    markDeps(t, res);
    markNav();
  }

  const GREEK = { alpha: 'α', tau: 'τ', lambda: 'λ', omega: 'ω', varphi: 'φ', phi: 'φ', rho: 'ρ', theta: 'θ', zeta: 'ζ', xi: 'ξ', eta: 'η', nu: 'ν', Omega: 'Ω', Delta: 'Δ', ell: 'ℓ', max: 'max', min: 'min' };
  const plainSym = (t, k) => t.vars[k][0]
    .replace(/\^\{?\\(frown|sqcap|triangle|uparrow)\}?/g, '')
    .replace(/\\(rm|mathrm|bar|hat)\b ?/g, '')
    .replace(/\\([A-Za-z]+)/g, (m, w) => GREEK[w] || w)
    .replace(/[{}]/g, '').replace(/_/g, '').replace(/\s+/g, '');

  // "T = 55.3·120/(343·48) = 0.4031 s"
  function workText(t, F, key, res, consts) {
    const unit = t.vars[key][1];
    const keys = F.vars.concat(Object.keys(consts));
    const val = `${E.fmt(res.values[key], unit)}${unit ? ' ' + unit : ''}`;
    if (key === F.vars[0]) {
      const rhs = F.txt.slice(F.txt.indexOf('=') + 1).trim();
      return `${plainSym(t, key)} = ${E.substitute(rhs, res.values, keys)} = ${val}`;
    }
    const known = F.vars.filter(k => k !== key).map(k => `${plainSym(t, k)} = ${E.fmt(res.values[k], t.vars[k][1])}`).join(', ');
    return `${plainSym(t, key)} = ${val}   (solved from ${F.txt.replace(/\*/g, '·')}, with ${known})`;
  }
  function workLine(t, F, key, res, consts) {
    return h('div', { class: 'line' }, workText(t, F, key, res, consts));
  }

  // constants used by a formula, named once so every symbol on the row is explained
  function whereConsts(F) {
    const used = Object.keys(CONSTANTS).filter(k => new RegExp('\\b' + k + '\\b').test(F.txt));
    return used.flatMap(k => [h('span', { class: 'sep' }, ' · '), h('span', { html: tex(CONSTANTS[k].sym) }), ` ${CONSTANTS[k].name} = ${E.fmt(constValues()[k])} ${CONSTANTS[k].unit}`]);
  }
  // MATLAB line for the chosen unknown: the page's own result picks it, or click a symbol
  const INV = window.INVERSES || {};
  function matlabLine(t, F, i, key) {
    const lines = INV[`${t.id}_${i}`] || {};
    const line = lines[key] || (key === F.vars[0] ? E.toMatlab(F) : null);
    if (!line) return null;
    const v = lastResult && lastResult.values[key];
    return line.replace('GUESS', Number.isFinite(v) ? E.fmt(v) : '1');
  }
  function matlabBox(t, F, i) {
    const lines = INV[`${t.id}_${i}`] || {};
    const keys = F.vars.filter(k => lines[k] || k === F.vars[0]);
    const code = h('code', {});
    const btn = h('button', { class: 'ml-copy', title: 'Copy this line' }, 'copy');
    const chips = h('span', { class: 'ml-for' });
    const box = h('div', { class: 'mlbox' }, h('div', { class: 'ml' }, code, btn), chips);
    let sel = F.vars[0], manual = false;
    const show = () => {
      code.textContent = matlabLine(t, F, i, sel) || '';
      chips.querySelectorAll('button').forEach(b => b.classList.toggle('on', b.dataset.k === sel));
    };
    if (keys.length > 1) {
      chips.append(h('span', { class: 'lab' }, 'MATLAB for '));
      keys.forEach(k => chips.append(h('button', { 'data-k': k, html: tex(t.vars[k][0]), title: `Line that gives ${t.vars[k][2]}`,
        onclick: () => { sel = k; manual = true; show(); } })));
    }
    $('.ml', box).addEventListener('click', () => copyText(code.textContent, 'MATLAB line copied'));
    box._auto = k => { if (!manual) sel = k && keys.includes(k) ? k : F.vars[0]; show(); };
    show();
    return box;
  }
  const CONST_LINE = () => { const c = constValues(); return Object.keys(CONSTANTS).map(k => `${k} = ${c[k]};`).join(' '); };

  // MATLAB's equation editor knows \frac, not \dfrac/\tfrac
  const mtex = s => s.replace(/\\[dt]frac/g, '\\frac').replace(/\\,|\;|\\quad/g, ' ');
  // Paste-ready MATLAB for a live script: givens, then each formula used (in the order it was solved) as
  // "%| **name**" + "%| $$formula$$" + the MATLAB line. "%|" lines are plain comments in a script; tidy_mlx
  // turns them into text and equations in a live script. ticked = only the ticked results (+ what they need).
  function copyMatlab(ticked) {
    const t = current, res = lastResult, raws = store.topics[t.id] || {};
    const solved = Object.entries(res.info).sort((a, b) => a[1].order - b[1].order);
    let want = new Set(solved.map(([k]) => k));
    if (ticked === true) {
      want = closure(t, res);
      const anyTick = [...document.querySelectorAll('#results .rp-row input')].some(c => c.checked);
      if (!anyTick) { toast('Nothing ticked yet: tick what the question asks for (or use Copy as MATLAB for the whole page)'); return; }
    }
    const plots = plotCalls(t, res).filter(p => p.line && (ticked !== true || picks(t)['#p' + p.j] === true));
    plots.forEach(p => p.need.concat(['E', 'f', 'L', 'C', 'Ia', 'mf', 'fc', 'fo', 'nb']).forEach(k => {
      if (!new RegExp('\\b' + k + '\\b').test(p.line) || want.has(k) || !(k in res.info)) return;
      const add = k => { if (want.has(k) || !(k in res.info)) return; want.add(k); t.formulas[res.info[k].from].vars.forEach(add); };
      add(k);
    }));
    const body = [];
    solved.filter(([k]) => want.has(k)).forEach(([k, inf]) => {
      const F = t.formulas[inf.from];
      const line = matlabLine(t, F, inf.from, k);
      body.push(`%| **${F.name}**`, `%| $$${mtex(F.tex)}$$`, line || `${k} = ${E.fmt(res.values[k])}   % from ${E.toMatlab(F)}`);
    });
    const tables = [...document.querySelectorAll('.widget')].map((w, j) => [w, j])
      .filter(([w, j]) => w._matlab && (ticked !== true || picks(t)['#w' + j] === true));
    tables.forEach(([w]) => body.push(`%| **${$('h3', w).textContent}**`, ...w._matlab.split('\n').filter(l => !l.startsWith('%% ') && !/% givens$/.test(l))));
    plots.forEach(p => body.push(`%| **Plot: ${p.name.toLowerCase()}**`, p.line));
    const text = body.join('\n');
    const consts = Object.keys(CONSTANTS).filter(k => new RegExp('\\b' + k + '\\b').test(text));
    const c = constValues();
    const lines = [`%| **${t.title}**`];
    const given = Object.keys(raws).filter(k => Number.isFinite(E.parseInput(raws[k])));
    if (given.length) {
      lines.push('%| Givens:');
      given.forEach(k => { const v = E.matlabInput(raws[k]); lines.push(`${k} = ${v};${' '.repeat(Math.max(1, 14 - k.length - v.length))}% ${t.vars[k][2]}${t.vars[k][1] ? ', ' + t.vars[k][1] : ''}`); });
    }
    if (consts.length) lines.push(consts.map(k => `${k} = ${c[k]};`).join(' ') + '   % constants');
    if (!body.length) lines.push('% Nothing worked out yet: every formula line on this page:', ...t.formulas.map(F => E.toMatlab(F)));
    copyText(lines.concat(body).join('\n'), ticked === true ? 'Ticked results copied as MATLAB' : 'MATLAB copied');
  }
  function copyAnswer() {
    const t = current, res = lastResult;
    const items = Object.entries(res.info).sort((a, b) => a[1].order - b[1].order).filter(([k]) => picked(t, k))
      .map(([k]) => `${plainSym(t, k)} = ${E.fmt(res.values[k], t.vars[k][1])}${t.vars[k][1] ? ' ' + t.vars[k][1] : ''}`);
    document.querySelectorAll('.widget').forEach((w, j) => { if (w._answer && picks(t)['#w' + j] === true) items.push(w._answer); });
    copyText(`% Answer: ${items.join(', ')}`, 'Answer line copied');
  }
  function copyText(text, msg) {
    if (navigator.clipboard && window.isSecureContext) navigator.clipboard.writeText(text).then(() => toast(msg || 'Copied'), () => fallbackCopy(text, msg));
    else fallbackCopy(text, msg);
  }

  function copyWorking() {
    const t = current, res = lastResult, consts = constValues();
    const raws = store.topics[t.id] || {};
    const lines = [t.title, ''];
    const given = Object.keys(raws).filter(k => Number.isFinite(E.parseInput(raws[k])));
    if (given.length) lines.push('Given: ' + given.map(k => `${plainSym(t, k)} = ${E.fmt(E.parseInput(raws[k]), t.vars[k][1])} ${t.vars[k][1]}`.trim()).join(', '));
    lines.push('Angles in degrees.', '');
    Object.entries(res.info).sort((a, b) => a[1].order - b[1].order).forEach(([k, inf]) => {
      const F = t.formulas[inf.from];
      lines.push(`${F.name}: ${workText(t, F, k, res, consts)}`);
    });
    copyText(lines.join('\n'), 'Working copied');
  }
  function fallbackCopy(text, msg) {
    const ta = h('textarea', {}, text);
    document.body.append(ta); ta.select();
    try { document.execCommand('copy'); toast(msg || 'Copied'); } catch (e) { toast('Copy failed'); }
    ta.remove();
  }
  function clearTopic() {
    store.topics[current.id] = {};
    delete store.widgets[current.id];
    save();
    showTopic(current.id);
  }
  let toastTimer;
  function toast(msg) {
    const el = $('#toast');
    el.textContent = msg; el.classList.add('show');
    clearTimeout(toastTimer); toastTimer = setTimeout(() => el.classList.remove('show'), 1200);
  }

  // ---------------- search ----------------
  function search(q) {
    const main = $('#main');
    const words = q.toLowerCase().split(/\s+/).filter(Boolean);
    const hits = TOPICS
      .filter(t => { const hay = [t.title, t.blurb || '', t.sym || '', t.keys || ''].join(' ').toLowerCase(); return words.every(w => hay.includes(w)); })
      .map(t => ({ t, page: true }));
    const nPages = hits.length;
    TOPICS.forEach(t => t.formulas.forEach((F, i) => {
      const hay = [t.title, t.sym || '', F.name, F.note || '', F.txt, ...F.vars.map(k => t.vars[k][2])].join(' ').toLowerCase();
      if (words.every(w => hay.includes(w))) hits.push({ t, F, i });
    }));
    main.innerHTML = '';
    main.append(h('header', { class: 'topic-head' }, h('div', {}, h('h1', {}, 'Search'), h('p', { class: 'blurb' }, hits.length ? `${nPages ? nPages + ' page' + (nPages > 1 ? 's' : '') + ' and ' : ''}${hits.length - nPages} formula${hits.length - nPages === 1 ? '' : 's'} match “${q}”. Enter opens the first.` : `Nothing matches “${q}”.`))));
    const list = h('div', { class: 'results' });
    hits.forEach(({ t, F, i, page }, n) => {
      if (page) {
        list.append(h('a', { class: 'result page' + (n === 0 ? ' first' : ''), href: `#${t.id}`, onclick: () => { $('#search').value = ''; } },
          h('span', { class: 'r-name' }, 'Page: ' + t.title), h('span', { class: 'r-topic' }, (t.widgets || []).length ? 'with table' : ''),
          h('span', { class: 'r-blurb' }, t.blurb)));
        return;
      }
      list.append(h('a', { class: 'result' + (n === 0 ? ' first' : ''), href: `#${t.id}/${i}`, onclick: () => { $('#search').value = ''; } },
        h('span', { class: 'r-name' }, F.name), h('span', { class: 'r-topic' }, t.title),
        h('span', { class: 'r-tex', html: tex(F.tex) })));
    });
    main.append(list);
    current = null; markNav();
    return hits;
  }

  // ---------------- the plot functions page ----------------
  function showPlotsPage() {
    current = null;
    const main = $('#main');
    main.innerHTML = '';
    main.append(
      h('header', { class: 'topic-head' }, h('div', {},
        h('h1', {}, 'Plot functions'),
        h('p', { class: 'blurb' }, 'The plotkit (Exam/plotkit, on the MATLAB path from startup.m). One call draws the figure for a "plot / sketch the waveform" question and prints the key numbers; r = pe_…(…) also returns them in a struct. Add Save="name" to also write plots/name.png.'),
        h('p', { class: 'symwarn' }, h('b', {}, 'AC sources are the PEAK Vm. '), 'If the paper gives an rms value, pass sqrt(2)*Vs. Angles in degrees. On a formula page the same calls appear filled in with your givens, under "Plot it in MATLAB".'))),
      h('div', { class: 'pf-grid' }, PLOTS.FUNCS.map(f => {
        const t = TOPICS.find(x => x.id === f.topic);
        return h('article', { class: 'pf-card', id: 'pf-' + f.fn },
          h('h3', {}, f.title),
          PREVIEWS[f.fn] ? h('img', { src: PREVIEWS[f.fn], alt: f.fn + ' preview', loading: 'lazy' }) : null,
          h('code', { class: 'ml', title: 'Click to copy the example', onclick: () => copyText(f.example, 'Example copied') }, f.example),
          h('p', { class: 'pf-sig' }, h('b', {}, f.fn), ': ', f.sig),
          h('p', { class: 'note' }, f.what),
          t ? h('a', { href: '#' + t.id }, 'Formula page: ' + t.title + ' →') : null);
      })));
    document.querySelectorAll('#topics a').forEach(a => a.classList.toggle('active', a.dataset.id === 'plots'));
    window.scrollTo(0, 0);
  }

  // ---------------- widgets ----------------
  const out = (label, value, unit) => h('div', { class: 'out' }, h('span', { class: 'o-label' }, label), h('span', { class: 'o-val' }, value), unit ? h('span', { class: 'unit' }, unit) : null);
  const pct = x => E.fmt(100 * x) + ' %';

  const CALC = window.PE_CALC;

  const wstate = (t, name) => (store.widgets[t.id] = store.widgets[t.id] || {}, store.widgets[t.id][name] = store.widgets[t.id][name] || {});
  const wInput = (st, key, attrs = {}) => {
    const inp = h('input', Object.assign({ value: st[key] || '', spellcheck: 'false', autocomplete: 'off' }, attrs));
    inp.addEventListener('input', () => { st[key] = inp.value; save(); inp.dispatchEvent(new Event('recalc', { bubbles: true })); });
    return inp;
  };
  const list = s => String(s || '').split(/[\s,;]+/).filter(Boolean).map(E.parseInput);

  const WIDGETS = {
    invload(t) {
      const three = t.id === 'inv3';
      const st = wstate(t, 'invload');
      const body = h('div', {});
      const w = h('section', { class: 'widget' }, h('h3', {}, three ? 'Load current, all harmonics (Y load)' : 'Load current, all harmonics'),
        h('p', { class: 'note' }, three ? 'Uses V_s, R, L and f₀ from above. Line-to-neutral harmonics 4V_s cos(nπ/6)/(√3 nπ), triplens drop out.' : 'Uses n_b, V_s, R, L, C and f₀ from above (L or C empty = not there). Square wave: v_o = Σ 4V_sq/(nπ) sin nωt.'),
        h('div', { class: 'fields' }, h('label', { class: 'field' }, h('span', { class: 'lab' }, 'harmonics up to n ='), wInput(st, 'nmax', { placeholder: '199' }))),
        body);
      w._update = res => {
        body.innerHTML = '';
        const v = res.values, nmax = Math.max(1, Math.round(E.parseInput(st.nmax) || 199));
        const need = three ? ['Vs', 'R', 'f'] : ['nb', 'Vs', 'R', 'f'];
        w._matlab = null;
        if (!need.every(k => Number.isFinite(v[k]))) { body.append(h('p', { class: 'alt' }, `Fill in ${need.map(k => plainSym(t, k)).join(', ')} above${three ? ' (and L)' : ' (and L, C if the load has them)'}.`)); return; }
        const r = CALC.invload({ Vs: v.Vs, nb: v.nb, R: v.R, L: v.L, C: v.C, f: v.f, nmax, three });
        const tbl = h('table', { class: 'bands' }, h('tr', {}, h('th', {}, 'n'), h('th', {}, three ? 'V_pn rms (V)' : 'V_on rms (V)'), h('th', {}, 'Z_n (Ω)'), h('th', {}, 'I_n rms (A)'), h('th', {}, 'I_n peak (A)'), h('th', {}, 'θ_n (°)')));
        r.rows.slice(0, 8).forEach(x => tbl.append(h('tr', {}, h('td', { class: 'num' }, String(x.n)), h('td', { class: 'num' }, E.fmt(x.V)), h('td', { class: 'num' }, E.fmt(x.Z)), h('td', { class: 'num' }, E.fmt(x.I)), h('td', { class: 'num' }, E.fmt(x.Ipk)), h('td', { class: 'num' }, E.fmt(x.th, '°')))));
        body.append(tbl, h('div', { class: 'outs' },
          out(three ? 'I_a1 (rms fundamental line current)' : 'I_o1 (rms fundamental)', E.fmt(r.I1), 'A'),
          out(three ? 'I_a (rms line current)' : 'I_o (rms load current)', E.fmt(r.Io), 'A'),
          out('THD of the current', pct(r.THDi)),
          out(three ? 'THD of the phase voltage' : 'THD of the voltage', pct(r.THDv)),
          out('DF of the voltage (1/n² weighted)', pct(r.DFv)),
          out('LOH', r.LOH ? String(r.LOH) : '–'),
          out(three ? 'P_o = 3 I_a² R' : 'P_o = I_o² R', E.fmt(r.P0), 'W'),
          out(three ? 'P_o1 (fundamental)' : 'P_01 (fundamental)', E.fmt(r.P01), 'W'),
          out('I_s = P_o / V_s', E.fmt(r.Is), 'A'),
          out(three ? 'I_Q,av = I_s/3' : 'I_Q,av ≈ I_s/2', E.fmt(r.IQav), 'A'),
          out('I_Q,rms = I/√2', E.fmt(r.IQrms), 'A'),
          out('Peak current (time domain)', E.fmt(r.peak), 'A'),
          out('Peak, Rashid: Σ peaks n ≤ 9', E.fmt(r.sum9), 'A')),
          h('p', { class: 'alt' }, `Summed to n = ${nmax}. The time-domain peak is the true one; Rashid's book adds the harmonic peaks (a safe upper bound): say which you use.`));
        const mcode = CALC.invloadMatlab({ Vs: v.Vs, nb: v.nb, R: v.R, L: v.L, C: v.C, f: v.f, nmax, three });
        w._matlab = mcode;
        w._answer = `${three ? 'Ia1' : 'Io1'} = ${E.fmt(r.I1)} A, ${three ? 'Ia' : 'Io'} = ${E.fmt(r.Io)} A, THD = ${E.fmt(100 * r.THDi)} %, P0 = ${E.fmt(r.P0)} W, P01 = ${E.fmt(r.P01)} W, Is = ${E.fmt(r.Is)} A, IQ,rms = ${E.fmt(r.IQrms)} A, IQ,peak = ${E.fmt(r.peak)} A (Rashid's sum of peaks ${E.fmt(r.sum9)} A)`;
        const pre = h('pre', { class: 'mlblock', title: 'Click to copy' }, mcode);
        pre.addEventListener('click', () => copyText(mcode, 'MATLAB block copied'));
        body.append(h('h3', { class: 'sub' }, 'The same in MATLAB (click to copy)'), pre);
      };
      w.addEventListener('recalc', () => refresh());
      return w;
    },

    loh(t) {
      const w = h('section', { class: 'widget' }, h('h3', {}, 'Which harmonics exist, and which one is the LOH?'));
      const body = h('div', {});
      w.append(
        h('p', { class: 'note' }, 'Step 1: the Fourier series of the square wave is v_o = Σ 4V_sq/(nπ) · sin(nωt). The second half-period is the first one upside down (half-wave symmetry), so every EVEN n cancels: only n = 1, 3, 5, 7, … exist.'),
        h('p', { class: 'note' }, 'Step 2: the n-th harmonic is 1/n of the fundamental. LOH = the lowest n above 1 that exists AND is at least 3 % of the fundamental. Read it off the table:'),
        body);
      w._update = res => {
        body.innerHTML = '';
        const Vsq = res.values.Vsq, has = Number.isFinite(Vsq), V1 = has ? 4 * Vsq / (Math.PI * Math.SQRT2) : NaN;
        let loh = null;
        const tbl = h('table', { class: 'bands' }, h('tr', {}, h('th', {}, 'n'), h('th', {}, 'exists?'), h('th', {}, 'V_on rms (V)'), h('th', {}, '% of V_o1'), h('th', {}, 'verdict')));
        for (let n = 1; n <= 11; n++) {
          const odd = n % 2 === 1, frac = odd ? 1 / n : 0;
          let verdict;
          if (n === 1) verdict = 'fundamental (the wanted output)';
          else if (!odd) verdict = '0: cancelled by half-wave symmetry';
          else if (frac >= 0.03 && loh === null) { loh = n; verdict = `≥ 3 % and the lowest that exists → LOH = ${n}`; }
          else verdict = 'exists, but higher than the LOH';
          tbl.append(h('tr', { class: n === loh ? 'loh' : (odd ? '' : 'gone') },
            h('td', { class: 'num' }, String(n)), h('td', {}, odd ? 'yes (odd)' : 'no (even)'),
            h('td', { class: 'num' }, has ? E.fmt(V1 * frac) : '–'), h('td', { class: 'num' }, odd ? E.fmt(100 * frac) : '0'), h('td', {}, verdict)));
        }
        body.append(tbl, h('div', { class: 'outs' }, out('LOH', String(loh)), out('HF_LOH = V_o3/V_o1', pct(1 / loh)), has ? out('V_o3 (rms)', E.fmt(V1 / loh), 'V') : null),
          h('p', { class: 'alt' }, 'Other waveforms, same two steps: a three-phase line voltage also loses every multiple of 3 (LOH = 5); a quasi-square wave with a 120° pulse loses the 3rd (LOH = 5); sinusoidal PWM moves the harmonics up next to the carrier (LOH ≈ 2m_f − 1). See Topic 6.'));
        w._answer = `LOH = ${loh} (half-wave symmetry removes even n; V_on = V_o1/n, so V_o3 = 33.3 % of V_o1 ≥ 3 %)`;
        w._matlab = `%| **Which harmonics exist (square wave)**\n%| $$v_o = \\sum_{n=1,3,5,\\ldots} \\frac{4V_{sq}}{n\\pi}\\sin n\\omega t$$ (even n cancel: half-wave symmetry)\nn = 1:11;\nVon = 4*Vsq./(n*pi)/sqrt(2);  Von(mod(n,2) == 0) = 0;   % rms of each harmonic\npctOfFund = 100*Von/Von(1);\ntable(n', Von', pctOfFund', 'VariableNames', {'n','Von_rms','pct_of_Vo1'})\nLOH = n(find(n > 1 & pctOfFund >= 3, 1))   % lowest harmonic >= 3 % of the fundamental`;
      };
      return w;
    },

    stair(t) {
      const st = wstate(t, 'stair');
      const body = h('div', {}), body2 = h('div', {});
      const w = h('section', { class: 'widget' }, h('h3', {}, 'Staircase spectrum (cascaded H-bridges)'),
        h('p', { class: 'note' }, 'One step E per bridge, switching angles α₁ < α₂ < … in degrees (quarter wave). B_n = 4E/(nπ) Σ cos nα_k.'),
        h('div', { class: 'fields' },
          h('label', { class: 'field' }, h('span', { class: 'lab' }, 'E'), wInput(st, 'E', { placeholder: '100' }), h('span', { class: 'unit' }, 'V')),
          h('label', { class: 'field wide' }, h('span', { class: 'lab' }, 'angles'), wInput(st, 'a', { placeholder: '6.57, 18.94, 27.18, 45.14, 62.24' }), h('span', { class: 'unit' }, '°')),
          h('label', { class: 'field' }, h('span', { class: 'lab' }, 'n up to'), wInput(st, 'nmax', { placeholder: '99' }))),
        body,
        h('h3', { class: 'sub' }, 'Angles that eliminate harmonics'),
        h('p', { class: 'note' }, 's bridges give s angles: one sets the fundamental to M·(4sE/π), the other s − 1 null the 5th, 7th, 11th, 13th, …'),
        h('div', { class: 'fields' },
          h('label', { class: 'field' }, h('span', { class: 'lab' }, 's'), wInput(st, 's', { placeholder: '5' })),
          h('label', { class: 'field' }, h('span', { class: 'lab' }, 'M'), wInput(st, 'M', { placeholder: '0.8' }))),
        body2);
      const upd = () => {
        body.innerHTML = ''; body2.innerHTML = '';
        const E0 = E.parseInput(st.E), ang = list(st.a).filter(Number.isFinite), nmax = Math.max(1, Math.round(E.parseInput(st.nmax) || 99));
        if (Number.isFinite(E0) && ang.length) {
          const r = CALC.stair(E0, ang, nmax);
          const tbl = h('table', { class: 'bands' }, h('tr', {}, h('th', {}, 'n'), h('th', {}, 'B_n peak (V)'), h('th', {}, 'rms (V)'), h('th', {}, '% of B₁')));
          r.rows.slice(0, 10).forEach(x => tbl.append(h('tr', {}, h('td', { class: 'num' }, String(x.n)), h('td', { class: 'num' }, E.fmt(x.B)), h('td', { class: 'num' }, E.fmt(x.V)), h('td', { class: 'num' }, E.fmt(100 * x.B / r.B1)))));
          body.append(tbl, h('div', { class: 'outs' }, out('B₁ (peak fundamental)', E.fmt(r.B1), 'V'), out('V_rms of the staircase', E.fmt(r.Vrms), 'V'), out('THD (exact rms)', pct(r.THD)), out('DF', pct(r.DF)), out('Max B₁ (all α = 0)', E.fmt(4 * E0 * ang.length / Math.PI), 'V')));
        }
        const s = Math.round(E.parseInput(st.s)), M = E.parseInput(st.M);
        if (s >= 1 && s <= 12 && Number.isFinite(M)) {
          const r = CALC.eliminate(s, M);
          body2.append(r.angles
            ? h('div', { class: 'outs' }, out('Angles', r.angles.map(x => x.toFixed(2)).join(', '), '°'), out('Eliminated', r.targets.length ? r.targets.join(', ') : '–'))
            : h('div', { class: 'warn' }, 'No solution with all angles inside 0–90° for this M. Try another M.'));
        }
      };
      w.addEventListener('recalc', upd); upd();
      return w;
    },
  };

  // ---------------- routing, keys, theme ----------------
  function route() {
    const [id, i] = location.hash.slice(1).split('/');
    if (id === 'plots') { showPlotsPage(); return; }
    showTopic(id || (store.last || TOPICS[0].id), i !== undefined ? +i : undefined);
    store.last = current.id; save();
  }

  function init() {
    buildSidebar();
    const s = $('#search');
    let hits = [];
    s.addEventListener('input', () => { if (s.value.trim()) hits = search(s.value.trim()); else route(); });
    s.addEventListener('keydown', e => {
      if (e.key === 'Enter' && hits.length) { const want = hits[0].page ? `#${hits[0].t.id}` : `#${hits[0].t.id}/${hits[0].i}`; s.value = ''; s.blur(); if (location.hash === want) route(); else location.hash = want; }
      if (e.key === 'Escape') { s.value = ''; s.blur(); route(); }
    });
    document.addEventListener('keydown', e => {
      if (e.key === '/' && document.activeElement.tagName !== 'INPUT' && document.activeElement.tagName !== 'TEXTAREA') { e.preventDefault(); s.focus(); }
    });
    const themeBtn = $('#theme');
    const applyTheme = th => { document.documentElement.dataset.theme = th; themeBtn.textContent = th === 'dark' ? 'Light' : 'Dark'; };
    applyTheme(store.theme || (window.matchMedia && matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light'));
    themeBtn.addEventListener('click', () => { store.theme = document.documentElement.dataset.theme === 'dark' ? 'light' : 'dark'; save(); applyTheme(store.theme); });
    window.addEventListener('hashchange', route);
    route();
  }
  document.addEventListener('DOMContentLoaded', init);
})();
