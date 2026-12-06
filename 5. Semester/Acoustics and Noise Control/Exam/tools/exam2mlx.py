#!/usr/bin/env python3
"""exam2mlx (34840): turn an exam paper (part 1, PDF) into a MATLAB live script.

    python3 exam2mlx.py <paper.pdf> [-o Exam_2025] [--no-mlx] [--force]

Writes <name>.m and <name>.mlx into ../matlab/Practice/ (or --outdir). Every question gets a
section with its full text, the formula sheet page that fits it, the plot function for that
page (commented out), the explain-bank code for describe/explain questions, the numbers found
in the text, and empty "Paste here" / "Answer" blocks. Set-up text between questions gets its
own text section. Tables are kept as they are printed. Figures are not copied: a line says
which page of the paper has one.

The hints come from keyword matching: read them against the paper. Never overwrites a file
it did not make (the first line of every generated .m is the marker below); --force only
regenerates an earlier exam2mlx output. Offline: needs pdftotext (poppler) and, for the .mlx,
MATLAB on the PATH.
"""
import argparse
import os
import re
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
EXAM = os.path.dirname(HERE)
FORMULAS_JS = os.path.join(EXAM, 'formulas', 'src', 'formulas.js')
MARKER = '% exam2mlx 34840'

# (regex, topic id, weight); highest total wins. Run on the question text plus its problem's set-up.
TOPIC_RULES = [
    (r'plane wave|tube|tunnel|standing wave|reflection coefficient|absorption coefficient|impedance|'
     r'porous absorber|acoustic properties of water|vibrating (end )?wall', 'plane', 3),
    (r'monopole|point source|volume velocity|sound power|radiated|spherical|near ?field|particle velocity', 'sources', 2),
    (r'two (monopoles|sources)|second monopole|anti-?phase|in phase|cancell?ation|interference|baffle|'
     r'image source|dipole|reflecting (wall|floor|surface)', 'interference', 3),
    (r'octave band|third[- ]octave|A[- ]weight|dB\(A\)|C[- ]weight|harmonic|strings?', 'bands', 4),
    (r'sound pressure level|SPL|intensity|rms|add(ing)? levels|background', 'levels', 1),
    (r'room mode|eigenfrequenc|natural frequenc\w* of the room|schroeder|modal density', 'modes', 6),
    (r'reverberation|sabine|eyring|T60|T30|T20|diffuse field|absorption area|critical distance|room constant', 'reverb', 6),
    (r'helmholtz|resonator|perforat|membrane|panel absorber|mineral wool|porous layer', 'absorbers', 6),
    (r'ERB|critical band|masking|loudness|sone|phon|cochlea|otoacoustic|hearing threshold', 'hearing', 6),
    (r'vibration isolat|transmissibility|spring|mount|damping ratio|static deflection|machine', 'vibration', 5),
    (r'sound insulation|transmission loss|sound reduction|mass law|coincidence|critical frequency|'
     r'double wall|partition|flanking', 'insulation', 6),
    (r'loudspeaker|voice coil|Bl\b|DC resistance|suspension stiffness|moving mass|thiele|small parameters', 'speaker', 8),
    (r'bending wave|plate|beam|rod|mobility|structure[- ]borne|young', 'solids', 4),
]

# (regex, bank code); first match wins. Only used for describe/explain questions.
EXPLAIN_RULES = [
    (r'cancell?ation', 'E1'),
    (r'out of tune|drops by|same frequency|coheren', 'E4'),
    (r'water|hard|rigid|soaked|new conditions', 'E3'),
    (r'tunnel|tube|plane', 'E2'),
    (r'near ?field|close to the source', 'E5'),
    (r'wall|baffle|image', 'E6'),
]
EXPLAIN_TITLES = {
    'E1': 'Complete cancellation between two sources', 'E2': 'Plane progressive wave in a tube',
    'E3': 'Standing wave in a tube with a hard end', 'E4': 'Coherent or incoherent adding in a band',
    'E5': 'Monopole near field and far field', 'E6': 'Source near a reflecting wall',
    'E7': 'Result very sensitive to the constants', 'E8': 'Which assumption I used',
}

# Plot function per page (mirrors ON_PAGE in formulas/src/plots.js)
PLOTS = {
    'plane': 'ac_standing(pi_, R, f, d=d, c=c)',
    'interference': 'ac_twosource(L1, L2, dr, f=f, c=c)  % or ac_floor(h, f=f, c=c)',
    'vibration': 'ac_transmissibility(f0, zeta=zeta, f=fv)',
    'insulation': 'ac_masslaw(m, fc=fc, f=f)',
    'speaker': 'ac_directivity(ka)',
}

TIPS = {
    'plane': 'Vibrating wall: row "Plane wave from a vibrating wall". Sign of R: hard or "water" -> R > 0, soft -> R < 0 '
             '(the Not given? line on the page).',
    'sources': 'The page uses rms Q_v: give amplitude/sqrt(2) for rms results, or the amplitude for amplitudes.',
    'interference': 'A fully reflecting wall or baffle = in-phase image source at the same distance behind it.',
    'bands': 'Different frequencies add as p_rms^2; the same frequency adds as complex amplitudes first.',
    'speaker': 'Infinite baffle -> Om = 2*pi; "total damping" Rt as given (say so).',
    'reverb': 'No air absorption unless the paper gives m.',
}

HEADER_RE = re.compile(r'^(Danmarks Tekniske Universitet|Technical University of Denmark|Written examination|'
                       r'Course title|Course number|Aids allowed|Exam duration|Weighting|Page \d+ of \d+)', re.I)
END_RE = re.compile(r'^[-\s]*End of (exam|part \d)[-\s]*$', re.I)
PROBLEM_RE = re.compile(r'^Problem\s+(\d+)\s*:?\s*(.*)$', re.I)
Q_RE = re.compile(r'^Q\s*(\d+)\s*\.\s*(\d+)\s*:?\s*(.*)$')
CALC_RE = re.compile(r'\b(calculate|determine|compute|find|estimate|plot)\b', re.I)
EXPLAIN_RE = re.compile(r'\b(explain|describe|discuss|why|comment|in words)\b', re.I)
FIG_RE = re.compile(r'\b(figure|shown|sketch(ed)? below|drawing)\b', re.I)
UNIT = r'(?:meters?\b|Pa|kPa|Hz|kHz|dB(?:\(A\))?|m\^?3/s|m\^?2|m/s|mm/s|kg/m\^?[23]|ohm|Ohm|T\b|Tm|N/m|Ns/m|gram|g\b|kg|cm|mm|m\b|s\b|V\b|W\b|%)'
NUM = r'(?:10\^-?\d+|\d+(?:\.\d+)?(?:\s*[+-]\s*j\d+(?:\.\d+)?)?(?:\s*x\s*10\^?-?\d+|e-?\d+)?|j\d+(?:\.\d+)?)'
ASCII = {'–': '-', '—': '-', '−': '-', '’': "'", '‘': "'", '“': '"', '”': '"', 'µ': 'u', 'μ': 'u',
         'Ω': 'ohm', 'ω': 'w', 'α': 'alpha', 'π': 'pi', '°': ' deg', '×': 'x', '≤': '<=', '≥': '>=',
         '…': '...', chr(0xA0): ' ', chr(0xF0B0): ' deg', '•': '-', 'ρ': 'rho', 'λ': 'lambda', '²': '^2', '³': '^3'}


def asciify(s):
    for k, v in ASCII.items():
        s = s.replace(k, v)
    return s


def fix_sup(t):
    """Superscripts lost by pdftotext: 10-5 m3/s -> 10^-5 m^3/s, kg/m3 -> kg/m^3."""
    t = re.sub(r'\b10-(\d+)\b', r'10^-\1', t)
    t = re.sub(r'\b(k?g/m|m)([23])\b', r'\1^\2', t)
    t = re.sub(r'\bm([23])/s\b', r'm^\1/s', t)
    return t


def image_pages(pdf):
    """Pages that hold a bitmap (a drawn figure is caught by its scattered labels instead)."""
    if not shutil.which('pdfimages'):
        return set()
    out = subprocess.run(['pdfimages', '-list', pdf], capture_output=True, text=True).stdout
    return {int(l.split()[0]) for l in out.splitlines()[2:] if l.split() and l.split()[0].isdigit()}


def read_pages(pdf):
    if not shutil.which('pdftotext'):
        sys.exit('pdftotext (poppler) is not installed.')
    out = subprocess.run(['pdftotext', '-layout', pdf, '-'], capture_output=True, text=True, check=True).stdout
    return out.split('\f')


def is_table(line):
    return len(re.findall(r'\S\s{3,}\S', line)) >= 2


def paragraphs(lines):
    """Reflow prose lines into paragraphs; keep table rows as they are. Returns [(kind, text)]."""
    out, cur = [], []

    def flush():
        if cur:
            out.append(('text', re.sub(r'\s+', ' ', ' '.join(cur)).strip()))
            cur.clear()
    for ln in lines:
        if not ln.strip():
            flush()
            continue
        if is_table(ln):
            flush()
            out.append(('table', ln.rstrip()))
            continue
        cur.append(ln.strip())
    flush()
    return out


def parse(pages, img_pages=()):
    """-> constants line, [problem {n, title, items: [('setup'|'table'|'q'|'fig', ...)]}]"""
    consts, problems, prob = '', [], None
    for pno, page in enumerate(pages, 1):
        body, fig_flag = [], pno in img_pages        # a bitmap figure on this page
        for raw in page.splitlines():
            line = asciify(raw)
            s = line.strip()
            if HEADER_RE.match(s) or END_RE.match(s):
                body.append('')
                continue
            if re.match(r'^For the calculations use', s, re.I):
                consts = fix_sup(s)
                body.append('')
                continue
            body.append(line)
        # short scattered labels (figure annotations like "20 m", "1 mm/s") -> figure on this page
        cleaned = []
        for ln in body:
            s = ln.strip()
            if s and len(s) < 16 and len(ln) - len(ln.lstrip()) > 15 and not PROBLEM_RE.match(s):
                fig_flag = True
                cleaned.append('')
                continue
            cleaned.append(ln)
        for kind, text in paragraphs(cleaned):
            text = fix_sup(text)
            m = PROBLEM_RE.match(text) if kind == 'text' else None
            if m:
                prob = {'n': int(m.group(1)), 'title': '', 'items': [], 'page': pno}
                problems.append(prob)
                rest = m.group(2).strip()
                if rest:
                    prob['items'].append(('setup', rest))
                if fig_flag:
                    prob['items'].append(('fig', pno))
                    fig_flag = False
                continue
            if prob is None:
                continue
            if fig_flag:
                prob['items'].append(('fig', pno))
                fig_flag = False
            if kind == 'table':
                prob['items'].append(('table', text))
                continue
            m = Q_RE.match(text)
            if m:
                prob['items'].append(('q', (int(m.group(1)), int(m.group(2)), m.group(3).strip())))
            elif prob['items'] and prob['items'][-1][0] == 'q' and not re.match(r'^(Now|In the following|Here|A |An |The )', text):
                n1, n2, t = prob['items'][-1][1]
                prob['items'][-1] = ('q', (n1, n2, t + ' ' + text))     # a question that runs on
            else:
                prob['items'].append(('setup', text))
        if fig_flag and prob is not None:
            prob['items'].append(('fig', pno))
    return consts, problems


def topic_of(text):
    scores = {}
    for rx, tid, w in TOPIC_RULES:
        if re.search(rx, text, re.I):
            scores[tid] = scores.get(tid, 0) + w
    return max(scores.items(), key=lambda kv: kv[1])[0] if scores else None


def explain_of(text):
    for rx, code in EXPLAIN_RULES:
        if re.search(rx, text, re.I):
            return code
    return None


def numbers_of(text):
    found = []
    for m in re.finditer(r'(?<![\w.])(' + NUM + r')\s*(' + UNIT + r')', text):
        v = re.sub(r'\s*x\s*10\^?(-?\d+)', r'e\1', m.group(1))
        v = re.sub(r'^10\^(-?\d+)$', r'1e\1', v).replace(' ', '')
        u = re.sub(r'^meters?$', 'm', m.group(2))
        s = f'{v} {u}'
        if s not in found:
            found.append(s)
    return found


def titles():
    try:
        js = open(FORMULAS_JS, encoding='utf-8').read()
        return dict(re.findall(r"id: '(\w+)', title: '([^']+)'", js))
    except OSError:
        return {}


def wrap(text, width=80, prefix='% '):
    words, lines, cur = text.split(), [], ''
    for w in words:
        if cur and len(cur) + 1 + len(w) > width:
            lines.append(prefix + cur)
            cur = w
        else:
            cur = (cur + ' ' + w).strip()
    if cur:
        lines.append(prefix + cur)
    return lines


def build_m(name, pdf, consts, problems):
    T = titles()
    L = [MARKER, f'%% 34840 exam - part 1: {os.path.splitext(os.path.basename(pdf))[0]} (generated)',
         *wrap(f'Paper: |{pdf}|. Keep it open next to this for the figures.'),
         '%',
         '% Rules as on the day: 4 hours for parts 1 and 2, all aids, no internet.',
         '%',
         '% *Workflow for every calculation:* open the formula sheet page named under the',
         '% question, type the givens, tick what is asked in Results, *Copy ticked as MATLAB*,',
         '% paste under "Paste here", then *Copy answer line*. When everything is pasted:',
         f"% save, run |tidy_mlx('{name}.mlx')| in the Command Window, then Run All.",
         '%',
         "% *Explain questions:* bullets with the keywords in bold. Bank: |Exam Prep/Explain",
         "% Answers - 34840.md| (E1-E8).",
         '%',
         '% Hints below come from keyword matching: check them against the paper.']
    if consts:
        L += ['%', *wrap('*Constants from the paper:* ' + consts)]
    L += ['clear; close all; clc', '', 'c = 343;     % m/s, speed of sound (check the cover line above)',
          'rho = 1.2;   % kg/m^3, density of air', '']
    for p in problems:
        setup_all = ' '.join(t for k, t in p['items'] if k in ('setup', 'table'))
        first = True
        pending = []          # set-up text/tables/figs waiting for the next section
        for kind, obj in p['items']:
            if kind != 'q':
                pending.append((kind, obj))
                continue
            n1, n2, qt = obj
            if first:
                L.append(f'%% Problem {p["n"]}')
                first = False
            elif any(k != 'fig' for k, _ in pending):
                L.append('%%')
            if pending:
                for k, v in pending:
                    if k == 'setup':
                        L += wrap(v)
                    elif k == 'table':
                        L.append('%   ' + v.strip())
                    elif k == 'fig':
                        L.append(f'% (Figure on page {v} of the paper.)')
                    L.append('%')
                pending = []
                L.append('%% ' + f'Q{n1}.{n2}')
            else:
                L.append(f'%% Q{n1}.{n2}')
            L += wrap(f'*Q{n1}.{n2}* {qt}')
            L.append('%')
            ctx = qt + ' ' + setup_all
            calc, expl = bool(CALC_RE.search(qt)), bool(EXPLAIN_RE.search(qt))
            tid = topic_of(qt) or topic_of(ctx)
            if FIG_RE.search(qt):
                L.append('% Check the figure in the paper.')
            if expl:
                code = explain_of(qt) or explain_of(ctx)
                if code:
                    L.append(f'% Explain: bank {code} ({EXPLAIN_TITLES[code]}).')
                else:
                    L.append('% Explain: short bullets, keywords in bold (bank E1-E8 for the style).')
            if calc and tid:
                L.append(f'% Formula sheet page: *{T.get(tid, tid)}*.')
                if tid in TIPS:
                    L += wrap(TIPS[tid])
                if tid == 'sources' and re.search(r'wall|baffle|floor', ctx, re.I):
                    L += wrap('Near a wall or baffle: also *Two sources*, row "Monopole above a hard floor" (h = distance to it).')
            nums = numbers_of(qt) or []
            if calc:
                more = [x for x in numbers_of(setup_all) if x not in nums]
                if nums or more:
                    L += wrap('Numbers in the text: ' + ', '.join(nums + more) + '.')
            if expl:
                L += ['%', f'% Answer {n1}.{n2} (describe):', '%']
            if calc:
                L += ['', '% Paste here:', '']
                if tid in PLOTS:
                    L.append(f'% {PLOTS[tid]}')
                L += ['', f'% Answer {n1}.{n2}:']
            L.append('')
        if pending:
            L.append('%%')
            for k, v in pending:
                L += wrap(v) if k == 'setup' else (['%   ' + v.strip()] if k == 'table' else [f'% (Figure on page {v}.)'])
            L.append('')
    return '\n'.join(L) + '\n'


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('pdf')
    ap.add_argument('-o', '--name', help='output name (default Exam_<year>_auto)')
    ap.add_argument('--outdir', default=os.path.join(EXAM, 'matlab', 'Practice'))
    ap.add_argument('--no-mlx', action='store_true', help='write only the .m (no MATLAB needed)')
    ap.add_argument('--force', action='store_true', help='regenerate an earlier exam2mlx output')
    a = ap.parse_args()
    pdf = os.path.abspath(a.pdf)
    year = re.search(r'(20\d\d)', os.path.basename(pdf))
    name = a.name or f'Exam_{year.group(1) if year else "new"}_auto'
    os.makedirs(a.outdir, exist_ok=True)
    mfile = os.path.join(a.outdir, name + '.m')
    for f in (mfile, os.path.join(a.outdir, name + '.mlx')):
        if os.path.exists(f):
            made = f.endswith('.m') and open(f, encoding='utf-8').readline().startswith(MARKER)
            if f.endswith('.mlx'):
                made = os.path.exists(mfile) and open(mfile, encoding='utf-8').readline().startswith(MARKER)
            if not made:
                sys.exit(f'{f} exists and was not made by exam2mlx: pick another name with -o.')
            if not a.force:
                sys.exit(f'{f} exists: add --force to regenerate it.')
    consts, problems = parse(read_pages(pdf), image_pages(pdf))
    if not problems:
        sys.exit('No "Problem N" found in the text (scanned paper?). Nothing written.')
    open(mfile, 'w', encoding='utf-8').write(build_m(name, pdf, consts, problems))
    nq = sum(1 for p in problems for k, _ in p['items'] if k == 'q')
    print(f'wrote {mfile}: {len(problems)} problems, {nq} questions')
    if a.no_mlx:
        return
    exe = shutil.which('matlab')
    if not exe:
        sys.exit('MATLAB is not on the PATH: open the .m in MATLAB and use Save As > Live Script.')
    cmd = f"matlab.internal.liveeditor.openAndSave(fullfile(pwd,'{name}.m'), fullfile(pwd,'{name}.mlx'))"
    r = subprocess.run([exe, '-batch', cmd], cwd=a.outdir, stdin=subprocess.DEVNULL, capture_output=True, text=True)
    if r.returncode:
        sys.exit('MATLAB failed:\n' + r.stdout + r.stderr)
    print(f'wrote {os.path.join(a.outdir, name + ".mlx")}')


if __name__ == '__main__':
    main()
