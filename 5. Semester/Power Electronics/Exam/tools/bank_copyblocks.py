#!/usr/bin/env python3
"""Add a copy-ready MATLAB block under every answer in the explain bank.

    python3 bank_copyblocks.py            (rewrites the blocks; run again after editing an answer)

Each answer in Obsidian/.../Exam Prep/Explain Answers - 62755.md gets a folded callout
holding a ```matlab block: the answer's lines as "%| " comments, with the $math$,
**bold** and "- " bullets kept. Copy it with the block's copy button, paste it into a
CODE section of the live script (e.g. under "Answer 1a:"), and tidy_mlx turns the
%| lines into formatted text with real equations. The blocks sit between
its callout title (no markers), so a second run replaces them instead of adding more.
"""
import re
from pathlib import Path

BANK = Path(__file__).resolve().parents[4] / 'Obsidian/Courses/62755 Power Electronics/Exam Prep/Explain Answers - 62755.md'


def to_copy(line):
    line = re.sub(r'`([^`]*)`', r'\1', line)                 # inline code: plain text
    line = re.sub(r'\[\[[^\]|]*\|([^\]]*)\]\]', r'\1', line)  # [[target|alias]] -> alias
    line = re.sub(r'\[\[([^\]]*)\]\]', r'\1', line)
    return '%| ' + line if line.strip() else '%|'


def main():
    text = BANK.read_text(encoding='utf-8')
    text = re.sub(r'\n?<!-- copy:[A-G]\d+ -->.*?<!-- /copy -->\n?', '\n', text, flags=re.S)   # old markers
    text = re.sub(r'\n?%% copy:[A-G]\d+ %%.*?%% /copy %%\n?', '\n', text, flags=re.S)
    # current form: no markers, the block is found by its callout title down to the closing fence
    text = re.sub(r'\n?> \[!example\]- Copy-ready for the live script[^\n]*\n(?:>[^\n]*\n)*?> ```[ \t]*(?:\n|$)', '\n', text)
    parts = re.split(r'(?m)^(?=### [A-G]\d+ )', text)
    out, n = [parts[0]], 0
    for part in parts[1:]:
        code = re.match(r'### ([A-G]\d+) ', part).group(1)
        lines = part.rstrip('\n').split('\n')
        # the answer body: everything after the heading except the More line and nested headings
        body = [l for l in lines[1:] if not l.startswith('*More, for when') and not l.startswith('#')]
        while body and not body[-1].strip(): body.pop()
        while body and not body[0].strip(): body.pop(0)
        if not body or any(l.lstrip().startswith('|') for l in body):   # tables do not survive as %| lines
            out.append(part); continue
        block = '\n'.join(['',
                           '> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)',
                           '> ```matlab'] + ['> ' + to_copy(l) for l in body] + ['> ```', ''])
        out.append(part.rstrip('\n') + '\n' + block + '\n')
        n += 1
    BANK.write_text(''.join(out).replace('\n\n\n\n', '\n\n'), encoding='utf-8')
    print(f'{n} copy blocks written to {BANK.name}')


if __name__ == '__main__':
    main()
