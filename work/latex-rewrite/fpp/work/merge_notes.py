"""Merge work/notes/<part>.md into NOTES.md, in paper order, under five headings."""
import os, re
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
order = ['sec01', 'overview-1', 'overview-2'] + [f'sec{n:02d}' for n in range(2, 8)] + \
        ['sec08-1', 'sec08-2'] + [f'sec{n:02d}' for n in range(9, 25)] + \
        ['sec25-1', 'sec25-2'] + [f'sec{n:02d}' for n in range(26, 32)] + ['notation', 'global']
heads = ['Suspected errors in the mathematics', 'Reproved standard results', 'Renamings',
         'Uncertain formulas', 'Other changes']
entries = {h: [] for h in heads}
for part in order:
    p = os.path.join(ROOT, 'work', 'notes', part + '.md')
    if not os.path.exists(p):
        continue
    cur = None
    buf = []
    for line in open(p, encoding='utf-8'):
        m = re.match(r'^##\s+(.*?)\s*$', line)
        if m:
            cur = m.group(1) if m.group(1) in heads else None
            continue
        if cur is None:
            continue
        if line.startswith('- '):
            entries[cur].append(line.rstrip())
        elif line.strip() and entries[cur] and not line.strip().lower().startswith('none'):
            entries[cur][-1] += ' ' + line.strip()
out = ['# Notes', '', 'Each entry cites the page of the original PDF. Entries are in the order of the paper. Under Renamings, entries marked "proposed, not applied" record names that were kept.', '']
for h in heads:
    out.append(f'## {h}')
    out.append('')
    out.extend(entries[h] if entries[h] else ['None.'])
    out.append('')
open(os.path.join(ROOT, 'NOTES.md'), 'w', encoding='utf-8').write('\n'.join(out))
for h in heads:
    print(f'{len(entries[h]):4d}  {h}')
