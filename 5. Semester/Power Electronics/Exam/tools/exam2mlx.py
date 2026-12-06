#!/usr/bin/env python3
"""exam2mlx: turn a 62755 exam paper (PDF) into a ready MATLAB live script.

    python3 exam2mlx.py <paper.pdf> [-o Exam_2026] [--pdf] [--ocr auto|force|off]

Writes <name>.m, <name>.mlx and <name>_figures/*.png into ../practice/ (or --outdir).
Every part of every question gets its own section with the full question text,
the figure(s) cropped from the paper, the givens to type, the formula sheet page
and plot function to use, and empty "Paste here" / "Answer" blocks.

Works offline: needs only pdftotext/pdftoppm (poppler), Pillow, and MATLAB for the
.m -> .mlx step. Scanned pages (no text layer) are read with tesseract if it is
installed (--ocr auto does that per page; --ocr force OCRs every page).

The keyword tables below (TOPIC_RULES, EXPLAIN_RULES, PLOTS) mirror
../formulas/src/formulas.js, ../formulas/src/plots.js and the vault note
"Exam Prep/Explain Answers - 62755.md". Page titles are read from formulas.js at
run time, so a renamed page shows up here automatically.
"""
import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile
import textwrap
import zipfile
from html import unescape

HERE = os.path.dirname(os.path.abspath(__file__))
EXAM = os.path.dirname(HERE)
FORMULAS_JS = os.path.join(EXAM, 'formulas', 'src', 'formulas.js')
REPO = os.path.abspath(os.path.join(EXAM, '..', '..', '..'))
EXPLAIN_MD = os.path.join(REPO, 'Obsidian', 'Courses', '62755 Power Electronics', 'Exam Prep',
                          'Explain Answers - 62755.md')
MARKER = '% exam2mlx'          # first line of every generated .m, so we never overwrite Mads's own files
DPI = 150                      # render resolution for the figure crops

# ---------------------------------------------------------------------------------------------
# Knowledge tables
# ---------------------------------------------------------------------------------------------
# (regex, topic id, weight). Highest total wins. Case-insensitive, run on the part's text.
TOPIC_RULES = [
    (r'reverse recovery|softness|\btrr\b|storage charge|recovery characteristic', 'diode', 5),
    (r'exponential equation|current[- ]voltage characteristic|\bVon\b|\bRon\b|\bVT\s*=', 'diode', 5),
    (r'rms current .*average current|IRMS|IAVG|current waveform through a power device|pulse', 'wave', 5),
    (r'heat ?sink|junction temperature|thermal resistance|switching loss|conduction loss', 'wave', 5),
    (r'three[- ]phase (diode )?rectifier|6-pulse|six-pulse', 'rect3', 6),
    (r'smoothing capacitor|capacitor (is )?connected across|output filter', 'filter', 6),
    (r'inductor (is )?connected in series|highly inductive|load current I0|steady[- ]state load current|\bVx\b', 'rectRL', 4),
    (r'rectifier', 'rect1', 2),
    (r'efficiency|\bFF\b|\bRF\b|\bTUF\b|\bPIV\b|\bCF\b|form factor|crest factor', 'rect1', 2),
    (r'full bridge diode|diode rectifier|diode currents', 'rect1', 2),
    (r'controlled rectifier|firing angle|delay angle|\balpha\b|full converter|semiconverter', 'ctrl1', 6),
    (r'three[- ]phase (controlled|full) (rectifier|converter)', 'ctrl3', 8),
    (r'chopper|dc[-/ ]dc|\bk\s*=|duty cycle k|\bI1\b|\bI2\b|ripple current|effective input resistance|continuous (or discontinuous )?mode|discontinuous', 'chopper', 3),
    (r'four[- ]quadrant|quadrant', 'chopper', 3),
    (r'\bbuck\b(?!-)', 'buck', 6), (r'\bboost\b(?!-)', 'boost', 4), (r'buck-boost', 'buckboost', 8),
    (r'inverter', 'inv1', 2),
    (r'half[- ]bridge|bridge inverter|square[- ]wave|\bTHD\b|\bLOH\b|\bHF\b|\bVo1\b|\bIo1\b|fourier|complem\w*tary gate', 'inv1', 3),
    (r'three[- ]phase inverter|180\s*deg|120\s*deg conduction', 'inv3', 6),
    (r'modulation|\bPWM\b|power quality|harmonic elimination', 'pwm', 5),
    (r'multi[- ]?level|\d-level|cascaded', 'multi', 8),
    (r'thyristor|\bSCR\b|TRIAC|DIAC|\bGTO\b|turn on a thyristor', 'thyr', 3),
    (r'ac voltage controller|integral cycle|on-off control', 'acctrl', 8),
]

# (regex, section id, title) for the explain-answer bank. First match wins.
EXPLAIN_RULES = [
    (r'ideal .*practical switch|practical switch', 'A1'),
    (r'protect', 'A2'),
    (r'select a switch|specifications .*switch|switch .*specification', 'A3'),
    (r'drive circuit', 'A4'),
    (r'silicon carbide|\bSiC\b', 'A5'),
    (r'reverse recovery|recovery time', 'B1'),
    (r'impact of .*(load inductance|source inductance)|source inductance', 'C5'),
    (r'smoothing capacitor', 'C2'),
    (r'inductor (is )?connected in series|highly inductive', 'C3'),
    (r'three[- ]phase rectifier', 'C4'),
    (r'diode currents|output current and output voltage waveforms', 'C1'),
    (r'basic principle of (dc-dc|dc/dc)', 'D1'),
    (r'quadrant', 'D2'),
    (r'continuous or discontinuous', 'D3'),
    (r'complem\w*tary gate', 'E1'),
    (r'modulation|power quality', 'E2'),
    (r'gating sequence', 'E4'),
    (r'level inverter|cascaded', 'E3'),
    (r'mechanisms? to turn on', 'F2'),
    (r'SCR, TRIAC|TRIAC, DIAC|\bGTO\b', 'F3'),
    (r'different dc voltage levels', 'F5'),
    (r'function of the circuit|snubber|di/dt|dv/dt', 'F4'),
    (r'drive circuit', 'A4'),
    (r'select a switch|choos\w* a switch', 'A3'),
    (r'basic operation of the thyristor|thyristors? .*differ', 'F1'),
    (r'ac voltage controller', 'G1'),
]
EXPLAIN_FALLBACK_TITLES = {
    'A1': 'Ideal vs practical switch', 'A2': 'Protection against high current, high voltage, high temperature',
    'A3': 'Choosing a switch for a DC/DC converter', 'A4': 'Functions of the drive circuit',
    'A5': 'Si vs SiC (vs GaN)', 'B1': 'Reverse recovery: what it is and its impact',
    'C1': 'Single-phase bridge: operation and waveforms', 'C2': 'Smoothing capacitor (+ effect on PF)',
    'C3': 'Inductor in series / highly inductive load', 'C4': 'Three-phase bridge rectifier: operation',
    'C5': 'Impact of load inductance, back-emf E, source inductance', 'D1': 'DC chopper: basic principle',
    'D2': 'Four-quadrant converter driving a DC machine', 'D3': 'Continuous vs discontinuous current',
    'E1': 'Square-wave bridge: output current with R, RL, RLC', 'E2': 'Three modulation techniques to improve power quality',
    'E3': 'Cascaded multilevel inverter (5-level, 7-level)', 'E4': 'Multilevel types compared',
    'F1': 'Thyristor: basic operation, vs diode, vs transistor', 'F2': 'Thyristor turn-on mechanisms',
    'F3': 'SCR, TRIAC, DIAC, GTO', 'F4': 'Thyristor protection circuit (L_s, D_m, RC)', 'F5': 'Controlled rectifier: how different DC levels are produced',
    'G1': 'AC voltage controller: on-off vs phase control',
}

# Plot function per formula page (mirrors ON_PAGE in plots.js): (call, needed givens)
PLOTS = {
    'wave': ('pe_pulse(Ip, T0, T)', ['Ip', 'T0', 'T']),
    'diode': ('pe_recovery(trr, didt, SF)', ['trr', 'didt', 'SF']),
    'rect1': ('pe_rectifier(Vm, R)', ['Vm', 'R']),
    'rectRL': ('pe_rectifier_rle(sqrt(2)*Vs, R, L, E)', ['Vs', 'R', 'L']),
    'filter': ('pe_capfilter(Vm, R, C)', ['Vm', 'R', 'C']),
    'rect3': ('pe_rectifier3(Vm, R)', ['Vm', 'R']),
    'chopper': ('pe_chopper(Vs, R, L, E, f, k)', ['Vs', 'R', 'L', 'f', 'k']),
    'inv1': ('pe_inverter(Vs, R, L, C)', ['Vs', 'R']),
    'pwm': ('pe_spwm(Vs, mf, M)', ['Vs', 'mf', 'M']),
    'multi': ('pe_multilevel(Vcell, levels)', ['Vcell']),
    'ctrl1': ('pe_converter(Vm, R, alpha)', ['Vm', 'R', 'alpha']),
}
# A plot function only fits some questions on a page (pe_recovery is not the diode I-V curve)
PLOT_WHEN = {'diode': r'recovery', 'wave': r'pulse|waveform|current'}
# Which names in the paper count as which plot argument
ALIASES = {'Vm': {'Vm', 'Vs'}, 'Vs': {'Vs', 'Vm'}, 'f': {'f', 'f0', 'fo', 'fs'}, 'T0': {'T0', 'To'},
           'Ip': {'Ip', 'IP', 'Im'}, 'didt': {'di/dt', 'didt'}, 'alpha': {'alpha'},
           'Vcell': {'Vcell', 'Vdc', 'Vs', 'E'}}

TOPIC_TIPS = {
    'rect1': 'Check the figure: is Vm a peak or an rms value, bridge or centre tap?',
    'ctrl1': 'Is Vs rms or peak? (Vm = sqrt(2)*Vs.)',
    'rectRL': 'Use E = 0 if there is no back-emf.',
    'chopper': 'Continuous if I1 > 0 (prove it with the condition).',
}

FAMILY = {'rect1': 'rect', 'rectRL': 'rect', 'filter': 'rect', 'rect3': 'rect', 'ctrl1': 'ctrl', 'ctrl3': 'ctrl'}
ROMAN = ['i', 'ii', 'iii', 'iv', 'v', 'vi', 'vii', 'viii', 'ix', 'x']
CALC_RE = re.compile(r'\b(calculate|determine|compute|find|express|plot\w*|sketch|draw|estimate)\b', re.I)
EXPLAIN_RE = re.compile(r'\b(explain|describe|what|why|how|discuss|briefly|comment|justify|prove)\b', re.I)
PLOT_RE = re.compile(r'\b(plot\w*|sketch|draw|waveforms?)\b', re.I)

ASCII = {'–': '-', '—': '-', '‒': '-', '−': '-', '’': "'", '‘': "'", '“': '"', '”': '"', 'µ': 'u', 'μ': 'u',
         'Ω': 'Ohm', 'ω': 'w', 'α': 'alpha', 'π': 'pi', '°': ' deg', '×': 'x', '≤': '<=', '≥': '>=',
         '…': '...', chr(0xA0): ' ', chr(0x2126): 'Ohm', chr(0xF0B0): ' deg', '•': '-'}


def asciify(s):
    for k, v in ASCII.items():
        if k:
            s = s.replace(k, v)
    return s


# ---------------------------------------------------------------------------------------------
# Reading the PDF: lines with positions (pdftotext -bbox-layout, or tesseract on scanned pages)
# ---------------------------------------------------------------------------------------------
class Line:
    def __init__(self, page, x0, y0, x1, y1, text, nwords):
        self.page, self.x0, self.y0, self.x1, self.y1 = page, x0, y0, x1, y1
        self.text, self.nwords = text, nwords

    def __repr__(self):
        return f'<p{self.page} y{self.y0:.0f} {self.text[:50]!r}>'


def join_words(words):
    """words: (x0, y0, x1, y1, text). Glue sub- and superscripts to the word before them."""
    out = ''
    prev = None
    for w in words:
        x0, y0, x1, y1, t = w
        if prev is not None:
            px0, py0, px1, py1, pt = prev
            gap = x0 - px1
            h, ph = y1 - y0, py1 - py0
            small = h < 0.85 * ph
            if gap < 1.2 and small and y1 < py1 - 1.5:      # superscript: 10^-15, 30^o
                out += '^' + t
            elif gap < 1.2 and small:                        # subscript: I_RR -> IRR
                out += t
            else:
                out += ' ' + t
        else:
            out = t
        prev = w
    return out


def pdf_lines(pdf, npages):
    raw = subprocess.run(['pdftotext', '-bbox-layout', pdf, '-'], capture_output=True, check=True).stdout.decode('utf-8', 'replace')
    pages = []
    for pm in re.finditer(r'<page width="([\d.]+)" height="([\d.]+)">(.*?)</page>', raw, re.S):
        lines = []
        for lm in re.finditer(r'<line xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">(.*?)</line>', pm.group(3), re.S):
            words = [(float(a), float(b), float(c), float(d), unescape(t)) for a, b, c, d, t in
                     re.findall(r'<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">(.*?)</word>', lm.group(5), re.S)]
            if not words:
                continue
            x0, y0, x1, y1 = (float(v) for v in lm.groups()[:4])
            lines.append(Line(len(pages) + 1, x0, y0, x1, y1, join_words(words), len(words)))
        pages.append({'w': float(pm.group(1)), 'h': float(pm.group(2)), 'lines': lines})
    return pages


def ocr_page(png, pageno, w_pt, h_pt, dpi):
    """tesseract TSV -> Line objects in PDF points."""
    tsv = subprocess.run(['tesseract', png, '-', '--psm', '3', 'tsv'], capture_output=True).stdout.decode('utf-8', 'replace')
    groups = {}
    for row in tsv.splitlines()[1:]:
        c = row.split('\t')
        if len(c) < 12 or c[0] != '5' or not c[11].strip():
            continue
        key = (c[2], c[3], c[4])
        s = 72.0 / dpi
        x, y, w, h = (int(v) * s for v in c[6:10])
        groups.setdefault(key, []).append((x, y, x + w, y + h, c[11]))
    lines = []
    for ws in groups.values():
        ws.sort()
        text = ' '.join(a[4] for a in ws)
        text = re.sub(r"^c?[\u00a2\u00a9]\)", "c)", text)       # OCR reads "c)" as a cent or (c) sign
        text = re.sub(r'^\u20ac\)', 'e)', text)
        text = text.replace('\u00b5', 'u')
        lines.append(Line(pageno, min(a[0] for a in ws), min(a[1] for a in ws), max(a[2] for a in ws),
                          max(a[3] for a in ws), text, len(ws)))
    return lines


def render_pages(pdf, outdir, dpi):
    subprocess.run(['pdftoppm', '-r', str(dpi), '-png', pdf, os.path.join(outdir, 'page')], check=True)
    files = sorted(f for f in os.listdir(outdir) if f.startswith('page') and f.endswith('.png'))
    return [os.path.join(outdir, f) for f in sorted(files, key=lambda f: int(re.findall(r'\d+', f)[-1]))]


# ---------------------------------------------------------------------------------------------
# Page layout: header/footer, rows, figures
# ---------------------------------------------------------------------------------------------
HEADER_RE = re.compile(r'^(Technical University of Denmark|DTU |Department of|Examination:|Semester:|Duration:|'
                       r'Course Name|Course Number|Page \d+ of \d+)', re.I)
FOOTER_RE = re.compile(r'^\s*Page \d+ of \d+\s*$', re.I)
CAPTION_RE = re.compile(r'^Fig(?:ure|\.)?\s*Q?\s*\d+(\.?\s*[a-z])?\.?\s*$', re.I)
PART_RE = re.compile(r'^\(?([a-z])\)\s*(.*)$')
QUESTION_RE = re.compile(r'^Question\s+(\d+)\s*(?:[:.]?\s*[-–—:]?\s*(.*))?$', re.I)


def body_bounds(page):
    lines = page['lines']
    top = 0.0
    for ln in lines:
        if ln.y0 < page['h'] * 0.3 and HEADER_RE.match(ln.text):
            top = max(top, ln.y1)
    bottom = page['h']
    for ln in lines:
        if ln.y0 > page['h'] * 0.75 and FOOTER_RE.match(ln.text):
            bottom = min(bottom, ln.y0)
    return top + 1, bottom - 1


def make_rows(lines):
    """Lines at the same height -> one row, left to right."""
    rows = []
    for ln in sorted(lines, key=lambda l: (l.y0, l.x0)):
        if rows and abs(rows[-1][0].y0 - ln.y0) < 3:
            rows[-1].append(ln)
        else:
            rows.append([ln])
    out = []
    for r in rows:
        r.sort(key=lambda l: l.x0)
        out.append(Line(r[0].page, min(l.x0 for l in r), min(l.y0 for l in r), max(l.x1 for l in r),
                        max(l.y1 for l in r), ' '.join(l.text for l in r), sum(l.nwords for l in r)))
    return out


def is_prose(row):
    t = row.text.strip()
    return row.nwords >= 5 or bool(PART_RE.match(t) and len(t) > 3) or bool(QUESTION_RE.match(t))


def find_figures(img, rows, top, bottom, page_w):
    """Captioned figures: the area between the last prose row above the caption and the caption.
    Uncaptioned graphics (equations as images, tables): ink bands that no text row covers."""
    from PIL import Image, ImageDraw, ImageOps
    s = DPI / 72.0
    gray = img.convert('L')
    figs = []
    used = set()
    for i, r in enumerate(rows):
        if not CAPTION_RE.match(r.text.strip()):
            continue
        j = i - 1
        labels = []
        while j >= 0 and not is_prose(rows[j]) and not CAPTION_RE.match(rows[j].text.strip()):
            if j > 0 and is_prose(rows[j - 1]) and rows[j].y0 - rows[j - 1].y1 < 10 and abs(rows[j].x0 - rows[j - 1].x0) < 25:
                break                         # last line of a paragraph ("and E=0."), not a label
            labels.append(j)
            j -= 1
        y_top = rows[j].y1 + 1 if j >= 0 else top
        y_bot = r.y0 - 1
        if y_bot - y_top < 15:
            continue
        box = ink_box(gray, 0, y_top * s, gray.width, y_bot * s)
        if box is None:
            continue
        name = re.sub(r'[^A-Za-z0-9]', '', r.text.strip().split(None, 1)[1] if ' ' in r.text.strip() else r.text)
        figs.append({'y': y_top, 'box': box, 'caption': r.text.strip().rstrip('.'), 'name': name})
        used.add(i)
        used.update(labels)
    # uncaptioned ink: blank out every text row, then look for bands of ink between them
    blank = gray.copy()
    d = ImageDraw.Draw(blank)
    for r in rows:
        d.rectangle([r.x0 * s - 2, r.y0 * s - 2, r.x1 * s + 2, r.y1 * s + 2], fill=255)
    for f in figs:
        d.rectangle(f['box'], fill=255)
    ink = ImageOps.invert(blank).point(lambda v: 255 if v > 75 else 0)
    y0p, y1p = int(top * s), int(bottom * s)
    bands, cur, last = [], None, -999
    for y in range(y0p, y1p):
        n = sum(ink.crop((0, y, ink.width, y + 1)).histogram()[255:])
        if n >= 2:
            if cur is None or y - last > 12:
                if cur:
                    bands.append(cur)
                cur = [y, y]
            cur[1] = y
            last = y
    if cur:
        bands.append(cur)
    for b0, b1 in bands:
        if b1 - b0 < 10:
            continue
        box = ink_box(gray, 0, b0 - 4, gray.width, b1 + 5)
        if box is None or (box[2] - box[0]) * (box[3] - box[1]) < 1500:
            continue
        if box[3] - box[1] < 90 and box[2] - box[0] > 0.7 * gray.width:
            continue                          # the header table's border, not a figure
        # text rows inside the band belong to the graphic (table cells, labels)
        inside = [k for k, r in enumerate(rows) if b0 / s - 2 <= (r.y0 + r.y1) / 2 <= b1 / s + 2]
        for k in inside:
            box = (min(box[0], rows[k].x0 * s - 4), min(box[1], rows[k].y0 * s - 4),
                   max(box[2], rows[k].x1 * s + 4), max(box[3], rows[k].y1 * s + 4))
        used.update(inside)
        figs.append({'y': box[1] / s, 'box': tuple(int(v) for v in box), 'caption': '', 'name': ''})
    return figs, used


def ink_box(gray, x0, y0, x1, y1):
    from PIL import ImageOps
    region = gray.crop((int(x0), int(max(0, y0)), int(x1), int(y1)))
    bb = ImageOps.invert(region).point(lambda v: 255 if v > 60 else 0).getbbox()
    if bb is None:
        return None
    pad = 10
    return (max(0, int(x0) + bb[0] - pad), max(0, int(y0) + bb[1] - pad),
            min(gray.width, int(x0) + bb[2] + pad), min(gray.height, int(y0) + bb[3] + pad))


# ---------------------------------------------------------------------------------------------
# Structure: questions, parts, sub-items
# ---------------------------------------------------------------------------------------------
def clean_text(t):
    t = re.sub(r'\s+', ' ', t).strip()
    t = re.sub(r'([A-Za-z])- ([a-z])', r'\1-\2', t)            # peak-to- peak
    t = re.sub(r'(?<=[A-Za-z0-9])\s*=\s*(?=[-\d.])', ' = ', t)     # Vs =220 -> Vs = 220
    t = re.sub(r'(\d)\s?\^o\b', r'\1 deg', t)                    # 30^o (superscript o)
    t = re.sub(r'(\d) o([,.\s])', r'\1 deg\2', t)                # "45 o," (superscript lost)
    t = re.sub(r'(\d)o([,.\s]|$)', r'\1 deg\2', t)               # "30o"
    t = re.sub(r'\b10-(\d+)\s', r'10^-\1 ', t)                   # 10-15 A (superscript lost)
    t = re.sub(r'\b([VIPQTt])\s(m|s|p|P|o|0|rr|RR|RMS|AVG|o1|01)\s*=', r'\1\2 =', t)
    t = re.sub(r'\b([PI])\s(0|01|o1)\b', r'\1\2', t)
    t = re.sub(r'\s+([,.)])', r'\1', t).replace('( ', '(')
    t = re.sub(r'\.\.+$', '.', t)
    return asciify(t)


def parse(stream):
    """stream: list of ('text', Line) / ('fig', dict) in reading order -> list of questions."""
    questions = []
    q = None
    cur = None             # items list being filled
    for kind, obj in stream:
        if kind == 'text':
            t = obj.text.strip()
            m = QUESTION_RE.match(t)
            if m and questions and questions[-1]['n'] == int(m.group(1)) and not questions[-1]['parts']:
                questions.pop()           # the cover page's weighting table names the questions too
            if m:
                q = {'n': int(m.group(1)), 'title': clean_text(m.group(2) or ''), 'intro': [], 'parts': []}
                questions.append(q)
                cur = q['intro']
                continue
            if q is None:
                continue
            m = PART_RE.match(t)
            expect = chr(ord('a') + len(q['parts']))
            if m and m.group(1) == expect:
                part = {'letter': expect, 'items': []}
                q['parts'].append(part)
                cur = part['items']
                t = m.group(2)
            if t:
                cur.append(('text', t))
        elif q is not None:
            cur.append(('fig', obj))
    for q in questions:
        q['intro_text'] = clean_text(' '.join(t for k, t in q['intro'] if k == 'text'))
        q['intro_figs'] = [f for k, f in q['intro'] if k == 'fig']
        q['contexts'] = []                      # (before part index, text, figs)
        for i, p in enumerate(q['parts']):
            text = clean_text(' '.join(t for k, t in p['items'] if k == 'text'))
            figs = [f for k, f in p['items'] if k == 'fig']
            # a new set-up sentence after the part's own question ("A converter is feeding ...")
            # belongs to the parts that follow, like in the 2022 paper's Q3
            m = re.search(r'(?<=[.?])\s+((?:A|An|The)\s[^.]*?\b(?:is shown|is feeding|is connected|has a|have)\b.*)$', text)
            if m and i + 1 < len(q['parts']):
                q['contexts'].append((i + 1, m.group(1), figs))
                text, figs = text[:m.start()].strip(), []
            p['text'], p['figs'] = text, figs
            # text and figures in paper order, when a figure sits inside the text (an equation image)
            segs = []
            for k, v in p['items']:
                if k == 'text' and segs and segs[-1][0] == 'text':
                    segs[-1] = ('text', segs[-1][1] + ' ' + v)
                else:
                    segs.append((k, v))
            inline = not m and any(k == 'fig' for k, _ in segs[:-1]) and segs[0][0] == 'text'
            p['segments'] = [(k, clean_text(v) if k == 'text' else v) for k, v in segs] if inline else None
    return questions


def split_subitems(text):
    """Return [(label, text)] for (i), (ii) ... in order (out-of-sequence references are text)."""
    marks = []
    pos = 0
    k = 0
    while k < len(ROMAN):
        m = re.compile(r'\(' + ROMAN[k] + r'\)').search(text, pos)
        if not m:
            break
        marks.append((ROMAN[k], m.start(), m.end()))
        pos = m.end()
        k += 1
    if len(marks) < 2:
        return []
    out = []
    for n, (lab, s, e) in enumerate(marks):
        end = marks[n + 1][1] if n + 1 < len(marks) else len(text)
        out.append((lab, s, end, text[e:end].strip()))
    return out


# ---------------------------------------------------------------------------------------------
# Givens, topics, explain sections
# ---------------------------------------------------------------------------------------------
UNIT = (r'(?:Ohm|ohm|mOhm|kOhm|mH|uH|H\b|uF|mF|nF|pF|F\b|kHz|MHz|Hz|kV|mV|V\b|kA|mA|A/us|A/s|V/us|A\b|'
        r'ms|us|ns|s\b|kW|W\b|%|deg)')
NUM = r'(?:\d+(?:\.\d+)?(?:\s*\^?\s*-?\d+)?|\d*\.\d+|pi/\d+)'


def givens_of(text):
    t = text
    found = []
    for m in re.finditer(r'(?<![\w/])([A-Za-z][A-Za-z0-9]*(?:/[a-z]+)?)\s*=\s*(' + NUM + r')\s*(' + UNIT + r')?', t):
        name, val, unit = m.group(1), m.group(2), m.group(3) or ''
        if name.lower() in ('wt', 'a', 'and', 'if'):
            continue
        val = re.sub(r'^10\s*\^?\s*-\s*(\d+)$', r'1e-\1', val.replace(' ', ''))
        found.append((name, f'{name} = {val}{(" " + unit) if unit else ""}'))
    for m in re.finditer(r'(firing|delay) angle (?:is |of )?(?:alpha\s*=\s*)?(' + NUM + r')\s*(deg)?', t, re.I):
        found.append(('alpha', f'alpha = {m.group(2)}{" deg" if m.group(3) or "pi" not in m.group(2) else ""}'))
    for m in re.finditer(r'\b(\d+)-V,\s*(\d+)-Hz', t):
        found += [('Vs', f'Vs = {m.group(1)} V'), ('f', f'f = {m.group(2)} Hz')]
    for m in re.finditer(r'\b(Vs\s*=\s*\d+\s*V) at (\d+) Hz', t):
        found.append(('f', f'f = {m.group(2)} Hz'))
    for m in re.finditer(r'turns ratio[^.]*?(\d+\s*:\s*\d+)', t):
        found.append(('n', f'turns ratio = {m.group(1).replace(" ", "")}'))
    seen, out = set(), []
    for name, s in found:
        if name not in seen:
            seen.add(name)
            out.append((name, s))
    return out


def topic_of(text):
    scores = {}
    for rx, tid, w in TOPIC_RULES:
        if re.search(rx, text, re.I):
            scores[tid] = scores.get(tid, 0) + w
    if not scores:
        return None
    return max(scores.items(), key=lambda kv: kv[1])[0]


def explain_of(text):
    for rx, sid in EXPLAIN_RULES:
        if re.search(rx, text, re.I):
            return sid
    return None


def load_titles():
    titles = {'buck': 'Buck regulator', 'boost': 'Boost regulator', 'buckboost': 'Buck-boost regulator'}
    try:
        js = open(FORMULAS_JS, encoding='utf-8').read()
        for tid, title in re.findall(r"id: '(\w+)', title: '([^']+)'", js):
            titles[tid] = title
    except OSError:
        pass
    return titles


def load_explain_titles():
    titles = dict(EXPLAIN_FALLBACK_TITLES)
    try:
        for sid, title in re.findall(r'^### ([A-G]\d+) (.+)$', open(EXPLAIN_MD, encoding='utf-8').read(), re.M):
            title = re.sub(r'\s*(?:[\U0001F300-\U0001FAFF☀-➿]\s*)+(\d{4})?\s*$', '', title).strip()
            titles[sid] = title
    except OSError:
        pass
    return titles


# ---------------------------------------------------------------------------------------------
# Writing the .m
# ---------------------------------------------------------------------------------------------
def wrap(prefix, text, width=82):
    lines = textwrap.wrap((prefix or '') + text, width=width - 2, break_long_words=False, break_on_hyphens=False)
    return ['% ' + ln for ln in lines]


def fig_lines(figs, figdir_rel):
    out = []
    for f in figs:
        out += ['%', f'% [[FIGURE:{figdir_rel}/{f["file"]}]]', '%']
    return out


def short_title(text, topic, sid, titles, etitles, explain_first):
    if sid and (explain_first or not topic):
        t = etitles.get(sid, '')
    elif topic:
        t = titles.get(topic, '')
    else:
        t = ''
    if not t:
        words = re.sub(r'[^\w\s/-]', '', text).split()
        t = ' '.join(words[:7])
    t = t[0].lower() + t[1:] if t and not t[:2].isupper() else t
    return t


def build_m(name, pdfpath, questions, titles, etitles, figdir_rel, date):
    L = [f'%% 62755 Power Electronics - exam {date}'.rstrip(),
         '% *Name:* Mads Rudolph',
         '%',
         '% *Study number:* s246132',
         '%',
         MARKER + f': generated from |{os.path.basename(pdfpath)}|.',
         '% The figures are copied in below each question (also saved in',
         f'% |{figdir_rel}/|). Check every question against the paper itself.',
         '%',
         '% Rules: 4 hours, all aids, no internet.',
         '%',
         '% *The workflow for every calculation:* open the formula sheet page named under',
         '% the question, type the givens into the Givens box, tick what the question asks',
         '% for (plus the plot) in Results, press *Copy ticked as MATLAB*, paste it under',
         '% "Paste here", then *Copy answer line* below it. When everything is pasted:',
         f"% save, run |final_mlx('{name}.mlx')| (removes these hints) in the Command Window, then Run All.",
         '%',
         '% *Explain questions:* write short bullets with the keywords in bold (**like',
         '% this**). The bank |Exam Prep/Explain Answers - 62755.md| has the section named',
         '% under each question, but try yourself first.',
         'clear; close all; clc', '']
    stats = []
    for q in questions:
        qgivens = givens_of(q['intro_text'])
        qtopic = topic_of(q['intro_text']) if q['intro_text'] else None
        if q['intro_text'] or q['intro_figs']:
            L += [f'%% Question {q["n"]}' + (f' - {q["title"]}' if q['title'] else ''),
                  *wrap(f'*Q{q["n"]}* ', q['intro_text'] or '(see the figure)'), *fig_lines(q['intro_figs'], figdir_rel)]
            if qgivens:
                L += ['%', *wrap('', 'Givens for the whole question: ' + ', '.join(s for _, s in qgivens) + '.')]
            L.append('')
        prev_topic = qtopic
        known = [(n, s, None) for n, s in qgivens]
        for i, p in enumerate(q['parts']):
            tag = f'{q["n"]}{p["letter"]}'
            for (before, ctext, cfigs) in q['contexts']:
                if before == i:
                    cg = givens_of(ctext)
                    known += [(n, s, None) for n, s in cg]
                    L += [f'%% Question {q["n"]} - set-up for {tag} onwards', *wrap(f'*Q{q["n"]} (given)* ', ctext),
                          *fig_lines(cfigs, figdir_rel)]
                    if cg:
                        L += ['%', *wrap('', 'Givens from the set-up: ' + ', '.join(s for _, s in cg) + '.')]
                    L.append('')
                    t2 = topic_of(ctext)
                    prev_topic = t2 or prev_topic
            text = p['text']
            subs = split_subitems(text)
            calc_whole = bool(CALC_RE.search(text) or givens_of(text))
            # explain-type sub-items in a calculation part get their own answer block
            extra, extra_before = [], []
            main = text
            if calc_whole and subs:
                for lab, s, e, st in subs:
                    if (re.match(r'(is|are|does|do)\b', st, re.I) or EXPLAIN_RE.search(st)) and not CALC_RE.search(st):
                        extra.append((lab, st))
                # explain sub-items that come before the first calculation go above "Paste here"
                labs = [lab for lab, s0, e0, st in subs]
                first_calc = next((i for i, lab in enumerate(labs) if lab not in [x[0] for x in extra]), len(labs))
                extra_before = [x for x in extra if labs.index(x[0]) < first_calc]
                extra = [x for x in extra if x not in extra_before]
                main = text
                for lab, s0, e0, st in subs:
                    if (lab, st) in extra or (lab, st) in extra_before:
                        main = main.replace(text[s0:e0], ' ')
            needs_code = bool(CALC_RE.search(main) or givens_of(main))
            needs_answer = bool(EXPLAIN_RE.search(main)) or not needs_code
            plot = bool(PLOT_RE.search(main)) and needs_code
            topic = topic_of(text)
            ctx_text = q['intro_text'] + ' ' + text
            if topic is None and needs_code:
                topic = prev_topic or topic_of(ctx_text)
            if topic in ('rect1', None) and re.search(r'\bL\b|\bVx\b|inductive', text) and prev_topic == 'rectRL':
                topic = 'rectRL'
            sid = explain_of(text) if (needs_answer or extra or extra_before) else None
            if sid is None and needs_answer and topic:
                sid = {'rect1': 'C1', 'rect3': 'C4', 'filter': 'C2', 'multi': 'E3', 'pwm': 'E2', 'ctrl1': 'F5',
                       'thyr': 'F1'}.get(topic)
            explain_first = bool(re.match(r'\s*(\(i\)\s*)?(\w+\s+){0,6}?(explain|describe|what|why|how|briefly)\b', main, re.I)) and needs_answer
            title = short_title(text, topic if needs_code else None, sid, titles, etitles, explain_first or not needs_code)
            own = givens_of(text)
            known_names = {n for n, _ in own}
            fam = FAMILY.get(topic, topic)
            inherited = [] if own else [(n, s) for n, s, t in known if t is None or FAMILY.get(t, t) == fam]
            L.append(f'%% Question {tag} - {title}')
            if p.get('segments'):
                first = True
                for k, v in p['segments']:
                    if k == 'text':
                        L += (['%'] if not first else []) + wrap(f'*Q{tag}* ' if first else '', v)
                        first = False
                    else:
                        L += fig_lines([v], figdir_rel)
            else:
                L += wrap(f'*Q{tag}* ', text)
                L += fig_lines(p['figs'], figdir_rel)
            if needs_code and own:
                L += ['%', *wrap('', 'Givens to type: ' + ', '.join(s for _, s in own) + '.')]
            if needs_code and inherited:
                L += ['%', *wrap('', f'Givens from earlier in Q{q["n"]}: ' + ', '.join(s for _, s in dedupe(inherited)) + '.')]
            hint = []
            if needs_code and topic:
                hint.append(f'Formula sheet page: *{titles.get(topic, topic)}*.')
                tip = TOPIC_TIPS.get(topic)
                if topic == 'chopper' and not re.search(r'continuous', text, re.I):
                    tip = None
                if topic == 'inv1':
                    tip = ('Half bridge means n_b = 1. ' if re.search(r'half[- ]bridge', ctx_text, re.I) else '') + \
                          ('LOH, HF_3 and DF_3 appear on their own (no n to type).' if re.search(r'\bHF\b|LOH', text) else '')
                if tip:
                    hint.append(tip.strip())
                if plot and topic in PLOTS and re.search(PLOT_WHEN.get(topic, ''), text, re.I):
                    have = {n for n, _ in own} | {n for n, _ in inherited}
                    missing = [v for v in PLOTS[topic][1] if not (ALIASES.get(v, {v}) & have)]
                    if missing:
                        hint.append(f'Not in the text: {", ".join(missing)}. Read it off the figure, or write your assumption.')
            elif needs_code:
                hint.append('Formula sheet page: search the formula sheet for the key words of the question.')
            if hint:
                L += ['%', *wrap('', ' '.join(hint))]
            if sid:
                L += ['%', *wrap('', f'Explain bank: *{sid} {etitles.get(sid, "")}*.')]
            answer = ['%', f'% Answer {tag}:', '%']
            for lab, st in extra_before:
                L += ['%', f'% Answer {tag} ({lab}):', '%']
            code = []
            if needs_code:
                code = ['', '% Paste here:', '', '']
                if plot and topic in PLOTS and re.search(PLOT_WHEN.get(topic, ''), text, re.I):
                    call = PLOTS[topic][0]
                    if topic == 'inv1':
                        call = 'pe_inverter(Vs, R, 0, Inf' + (', Bridge="half")' if re.search(r'half[- ]bridge', ctx_text, re.I) else ')') \
                            if not re.search(r'\bL\s*=', ctx_text) else call
                    code += ['% Plot (uncomment once the givens are pasted above):', '% ' + call, '']
            if needs_code and needs_answer and not explain_first:
                L += code
                L += ['%%', f'% Answer {tag} (explain part):', '%']
            elif needs_code and needs_answer:
                L += answer + code
            elif needs_code:
                L += code
            else:
                L += answer
            for lab, st in extra:
                L += ['', '%%', *wrap(f'*({lab})* ', st), '%', '% Answer:', '%']
            L.append('')
            if needs_code and topic:
                prev_topic = topic
            known += [(n, s, topic) for n, s in own]
            stats.append((tag, title, topic if needs_code else None, sid, [s for _, s in own], len(p['figs'])))
    out = []
    for ln in L:
        if ln == '%' and out and out[-1] == '%':
            continue
        out.append(ln)
    return '\n'.join(out) + '\n', stats


def dedupe(pairs):
    d = {}
    for n, s in pairs:
        d[n] = s
    return list(d.items())


# ---------------------------------------------------------------------------------------------
# .m -> .mlx with MATLAB, then put the figures in
# ---------------------------------------------------------------------------------------------
def matlab(cmd, cwd):
    exe = shutil.which('matlab')
    if not exe:
        sys.exit('MATLAB is not on the PATH: open the .m in MATLAB and use Save As > Live Script instead.')
    r = subprocess.run([exe, '-batch', cmd], cwd=cwd, stdin=subprocess.DEVNULL, capture_output=True, text=True)
    if r.returncode:
        sys.exit('MATLAB failed:\n' + r.stdout + r.stderr)
    return r.stdout


def insert_images(mlx, outdir):
    from PIL import Image
    with zipfile.ZipFile(mlx) as z:
        files = {n: z.read(n) for n in z.namelist()}
    doc = files['matlab/document.xml'].decode('utf-8')
    rels_name = 'matlab/_rels/document.xml.rels'
    rels = files.get(rels_name, b'').decode('utf-8')
    if not rels:
        rels = ('<?xml version="1.0" encoding="UTF-8" standalone="yes" ?>\n'
                '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"></Relationships>')
    ids = [int(x) for x in re.findall(r'Id="rId(\d+)"', rels)]
    nxt = max(ids, default=0) + 1
    media = [int(x) for x in re.findall(r'media/image(\d+)\.png', ' '.join(files))]
    nimg = max(media, default=0) + 1
    count = 0

    def repl(m):
        nonlocal nxt, nimg, rels, count
        path = os.path.join(outdir, m.group(1))
        if not os.path.isfile(path):
            return m.group(0)
        data = open(path, 'rb').read()
        w, h = Image.open(path).size
        dw = min(560, int(w * 0.6))
        dh = int(h * dw / w)
        rid = f'rId{nxt}'
        files[f'media/image{nimg}.png'] = data
        rels = rels.replace('</Relationships>', f'<Relationship Id="{rid}" Target="../media/image{nimg}.png" '
                            'Type="http://schemas.mathworks.com/matlab/code/2013/relationships/image"/></Relationships>')
        nxt += 1
        nimg += 1
        count += 1
        return ('<w:p><w:pPr><w:pStyle w:val="text"/><w:jc w:val="center"/></w:pPr><w:customXml w:element="image"><w:customXmlPr>'
                f'<w:attr w:name="height" w:val="{dh}"/><w:attr w:name="width" w:val="{dw}"/>'
                '<w:attr w:name="verticalAlign" w:val="baseline"/><w:attr w:name="altText" w:val="figure"/>'
                f'<w:attr w:name="relationshipId" w:val="{rid}"/></w:customXmlPr></w:customXml></w:p>')

    doc = re.sub(r'<w:p>(?:(?!</w:p>).)*?\[\[FIGURE:([^\]]+)\]\](?:(?!</w:p>).)*?</w:p>', repl, doc, flags=re.S)
    files['matlab/document.xml'] = doc.encode('utf-8')
    files[rels_name] = rels.encode('utf-8')
    if count:
        ct = files['[Content_Types].xml'].decode('utf-8')
        if 'Extension="png"' not in ct:
            ct = ct.replace('<Default ', '<Default ContentType="image/png" Extension="png"/><Default ', 1)
        files['[Content_Types].xml'] = ct.encode('utf-8')
    if '_rels/.rels' not in files:
        pass
    tmp = mlx + '.tmp'
    with zipfile.ZipFile(tmp, 'w', zipfile.ZIP_DEFLATED) as z:
        order = ['[Content_Types].xml'] + [n for n in files if n != '[Content_Types].xml']
        for n in order:
            z.writestr(n, files[n])
    os.replace(tmp, mlx)
    return count


# ---------------------------------------------------------------------------------------------
def main():
    ap = argparse.ArgumentParser(description='Exam paper PDF -> MATLAB live script with every question in it.')
    ap.add_argument('paper', nargs='?', help='the exam paper PDF')
    ap.add_argument('--insert-figures', metavar='MLX', help='only put the [[FIGURE:…]] images into an .mlx that MATLAB already built (used by make_exam_mlx)')
    ap.add_argument('-o', '--name', help='output name without extension (default Exam_<year>_auto)')
    ap.add_argument('--outdir', default=os.path.join(EXAM, 'practice'))
    ap.add_argument('--ocr', choices=['auto', 'force', 'off'], default='auto',
                    help='auto: tesseract only on pages without a text layer (default)')
    ap.add_argument('--no-mlx', action='store_true', help='write only the .m (no MATLAB needed)')
    ap.add_argument('--pdf', action='store_true', help='also run the live script and export <name>.pdf (check the layout)')
    ap.add_argument('--force', action='store_true', help='overwrite an earlier exam2mlx output with the same name')
    a = ap.parse_args()
    if a.insert_figures:
        mlx = os.path.abspath(a.insert_figures)
        print(f'  {insert_images(mlx, os.path.dirname(mlx))} figures put into {mlx}')
        return
    if not a.paper:
        ap.error('the exam paper PDF is missing')
    pdf = os.path.abspath(a.paper)
    from PIL import Image

    tmp = tempfile.mkdtemp(prefix='exam2mlx_')
    try:
        pngs = render_pages(pdf, tmp, DPI)
        pages = pdf_lines(pdf, len(pngs))
        while len(pages) < len(pngs):
            pages.append({'w': 612.0, 'h': 792.0, 'lines': []})
        ocr_pages = []
        for k, pg in enumerate(pages):
            nwords = sum(l.nwords for l in pg['lines'])
            if a.ocr == 'force' or (a.ocr == 'auto' and nwords < 15):
                if not shutil.which('tesseract'):
                    print(f'page {k + 1}: no text layer and tesseract is not installed '
                          '(sudo pacman -S tesseract tesseract-data-eng); page skipped.', file=sys.stderr)
                    continue
                pg['lines'] = ocr_page(pngs[k], k + 1, pg['w'], pg['h'], DPI)
                ocr_pages.append(k + 1)
        alltext = ' '.join(l.text for pg in pages for l in pg['lines'])
        dm = re.search(r'Examination:\s*(.+?\d{4})', alltext)
        date = dm.group(1).strip() if dm else ''
        year = re.search(r'\d{4}', date).group(0) if dm else os.path.splitext(os.path.basename(pdf))[0]
        name = a.name or f'Exam_{year}_auto'
        name = os.path.splitext(name)[0]
        os.makedirs(a.outdir, exist_ok=True)
        mfile, mlxfile = os.path.join(a.outdir, name + '.m'), os.path.join(a.outdir, name + '.mlx')
        for f in (mfile, mlxfile):
            if os.path.exists(f):
                ours = os.path.exists(mfile) and any(l.startswith(MARKER) for l in open(mfile, encoding='utf-8', errors='replace').readlines()[:3])
                if not (a.force and ours):
                    sys.exit(f'{f} exists. Pick another name with -o' + ('' if ours else ' (that file is not an exam2mlx output, so it is never overwritten)') +
                             ('' if a.force else ', or add --force to regenerate an earlier exam2mlx output') + '.')
        figdir_rel = name + '_figures'
        figdir = os.path.join(a.outdir, figdir_rel)

        stream = []
        nfig = 0
        for k, pg in enumerate(pages):
            top, bottom = body_bounds(pg)
            body = [l for l in pg['lines'] if top <= (l.y0 + l.y1) / 2 <= bottom and not FOOTER_RE.match(l.text)]
            rows = make_rows(body)
            img = Image.open(pngs[k])
            figs, used = find_figures(img, rows, top, bottom, pg['w']) if k > 0 else ([], set())
            items = [(r.y0, 'text', r) for i, r in enumerate(rows) if i not in used]
            for f in figs:
                nfig += 1
                f['img'] = img.crop(f['box'])
                f['file'] = (f['name'] or f'p{k + 1}_graphic{nfig}') + '.png'
                items.append((f['y'], 'fig', f))
            items.sort(key=lambda t: t[0])
            stream += [(kind, obj) for _, kind, obj in items]

        questions = parse(stream)
        if not questions:
            sys.exit('No "Question N" headings found: is this an exam paper? (Try --ocr force for a scan.)')
        if os.path.isdir(figdir) and a.force:
            shutil.rmtree(figdir)
        os.makedirs(figdir, exist_ok=True)
        names = set()
        for kind, f in stream:
            if kind == 'fig':
                base, n = f['file'][:-4], 2
                while f['file'] in names:
                    f['file'] = f'{base}_{n}.png'
                    n += 1
                names.add(f['file'])
                f['img'].save(os.path.join(figdir, f['file']))

        titles, etitles = load_titles(), load_explain_titles()
        mtext, stats = build_m(name, pdf, questions, titles, etitles, figdir_rel, date)
        with open(mfile, 'w', encoding='utf-8') as fh:
            fh.write(mtext)

        print(f'{os.path.basename(pdf)} -> {mfile}' + (f'  (OCR on pages {ocr_pages})' if ocr_pages else ''))
        for q in questions:
            print(f'  Question {q["n"]}: parts {", ".join(p["letter"] for p in q["parts"])}' +
                  (f'  (+intro)' if q['intro_text'] else '') + (f'  (+set-up before {q["n"]}{q["parts"][q["contexts"][0][0]]["letter"]})' if q['contexts'] else ''))
        for tag, title, topic, sid, giv, nf in stats:
            print(f'    {tag:4s} {title[:44]:44s} page={titles.get(topic, "-") if topic else "-":36s} explain={sid or "-":3s} '
                  f'figs={nf} givens={"; ".join(giv)}')
        print(f'  figures: {len(names)} in {figdir}')

        if a.no_mlx:
            return
        matlab(f"matlab.internal.liveeditor.openAndSave(fullfile(pwd,'{name}.m'), fullfile(pwd,'{name}.mlx'))", a.outdir)
        n = insert_images(mlxfile, a.outdir)
        print(f'  {mlxfile} written ({n} figures inside)')
        if a.pdf:
            mx = os.path.join(a.outdir, name + '.mlx').replace("'", "''")
            px = os.path.join(a.outdir, name + '.pdf').replace("'", "''")
            matlab(f"addpath('{os.path.join(EXAM, 'plotkit')}'); "
                   f"matlab.internal.liveeditor.executeAndSave('{mx}'); "
                   f"export('{mx}', '{px}', CatchError=true);", a.outdir)
            print(f'  {os.path.join(a.outdir, name + ".pdf")} exported')
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


if __name__ == '__main__':
    main()
