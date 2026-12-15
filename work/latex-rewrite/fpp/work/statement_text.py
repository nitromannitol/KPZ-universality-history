"""Compare the opening text of each numbered statement in two PDFs.

Usage: python3 statement_text.py original.pdf new.pdf
Prints the similarity ratio of the first 400 characters after each header,
and the two texts when the ratio is below 0.9.
"""
import re, sys, difflib
import fitz

def statements(path):
    doc = fitz.open(path)
    text = '\n'.join(page.get_text() for page in doc)
    text = re.sub(r'STRONG KPZ UNIVERSALITY FOR (THE )?PLANAR FIRST-PASSAGE (PERCOLATION)?\s*\n?\s*\d*', ' ', text)
    out = {}
    for m in re.finditer(r'(?m)^(Theorem|Lemma|Proposition|Corollary|Remark)\s+(\d+\.\d+)\s*\.', text):
        num = m.group(2)
        if num in out:
            continue
        body = re.sub(r'\s+', ' ', text[m.end():m.end() + 1500])
        out[num] = (m.group(1), body[:400])
    return out

a, b = statements(sys.argv[1]), statements(sys.argv[2])
print(f'{len(a)} statements in the original, {len(b)} in the new PDF')
for num in sorted(set(a) | set(b), key=lambda s: tuple(map(int, s.split('.')))):
    if num not in a or num not in b:
        print(num, 'MISSING in', 'new' if num not in b else 'original')
        continue
    r = difflib.SequenceMatcher(None, a[num][1], b[num][1]).ratio()
    flag = '' if r >= 0.9 else '  <-- check'
    print(f'{a[num][0]} {num}: kind {"same" if a[num][0]==b[num][0] else "DIFFERENT"}, ratio {r:.2f}{flag}')
    if r < 0.9:
        print('   orig:', a[num][1][:300])
        print('   new :', b[num][1][:300])
