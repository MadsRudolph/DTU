// node gen_inverses.js > gen_inverses_run.m ; matlab -batch gen_inverses_run  -> src/inverses.json
// MATLAB's Symbolic Math Toolbox solves every formula for every variable; the branch that
// reproduces the shared sample point (sample.js) is kept. Unsolvable cases fall back to fzero on the page.
'use strict';
const path = require('path');
const { TOPICS } = require('./src/formulas.js');
const { samplePoint, consts } = require('./sample.js');
const out = ['jobs = {};'];
for (const T of TOPICS) T.formulas.forEach((F, i) => {
  const vals = samplePoint(T, F, i);
  if (!vals) return;
  const eq = F.sym || F.txt.replace('=', '==');
  const all = Object.assign({}, consts, vals);
  const used = Object.keys(all).filter(k => new RegExp('\\b' + k + '\\b').test(eq));
  const doms = used.map(k => (T.vars[k] && T.vars[k][3]) || 'pos');
  const V = k => k + '_v';                       // MATLAB reads I, E, ... as built-ins: suffix every name
  const exact = str => str.replace(/(\d+)\.(\d+)/g, (m, a, b) => `(${a}${b}/1${'0'.repeat(b.length)})`);   // 0.632 -> (0632/1000)
  const eqV = exact(eq).replace(new RegExp('\\b(' + used.join('|') + ')\\b', 'g'), m => V(m));
  out.push(`jobs{end+1} = struct('id', '${T.id}/${i}', 'eq', '${eqV}', 'vars', {{${F.vars.map(k => `'${V(k)}'`).join(' ')}}}, 'names', {{${used.map(k => `'${V(k)}'`).join(' ')}}}, 'doms', {{${doms.map(d => `'${d}'`).join(' ')}}}, 'vals', [${used.map(k => all[k]).join(' ')}], 'ints', {{${F.vars.filter(k => T.vars[k][3] === 'int').map(k => `'${V(k)}'`).join(' ')}}});`);
});
out.push(`
res = struct();
for j = 1:numel(jobs)
  J = jobs{j};
  S = sym(J.names);
  for q = 1:numel(S)
    switch J.doms{q}
      case {'any','sym','degs'}, assume(S(q), 'real');
      otherwise, assume(S(q), 'positive');
    end
  end
  try
    eqn = str2sym(J.eq);
  catch
    res.(strrep(J.id, '/', '_')) = struct();   % piecewise (logical masks): no symbolic form, fzero on the page
    fprintf('%s skipped (not symbolic)\\n', J.id);
    continue
  end
  entry = struct();
  for v = J.vars
    name = v{1};
    if any(strcmp(J.ints, name)), continue; end
    x = S(strcmp(J.names, name));
    want = J.vals(strcmp(J.names, name));
    try
      sols = solve(eqn, x, 'Real', true, 'IgnoreAnalyticConstraints', true);
    catch
      sols = sym([]);
    end
    best = ''; err = Inf;
    others = J.names(~strcmp(J.names, name));
    for s = reshape(sols, 1, [])
      if contains(char(s), 'root(') || contains(char(s), 'piecewise') || contains(char(s), 'lambertw') || contains(char(s), 'wrightOmega'), continue; end
      try
        val = double(subs(s, sym(others), J.vals(~strcmp(J.names, name))));
      catch, continue; end
      e = abs(val - want) / max(1, abs(want));
      if isreal(val) && e < err, err = e; best = char(simplify(s)); end
    end
    if err < 1e-6, entry.(name(1:end-2)) = best; end
  end
  res.(strrep(J.id, '/', '_')) = entry;
  fprintf('%s done\\n', J.id);
end
fid = fopen('${path.join(__dirname, 'src', 'inverses.json')}', 'w'); fprintf(fid, '%s', jsonencode(res, 'PrettyPrint', true)); fclose(fid);
disp('INVERSES DONE')
`);
console.log(out.join('\n'));
