"""List the numbered structure of a PDF typeset with amsart and CM fonts.

Prints one line per item: kind, number, page. Kinds: section, subsection,
statement (with its type), tag (displayed equation number), figure.
Usage: python3 structure.py file.pdf > out.txt
"""
import re, sys
import fitz

doc = fitz.open(sys.argv[1])
out = []
for pno, page in enumerate(doc, start=1):
    width = page.rect.width
    d = page.get_text('dict')
    for b in d['blocks']:
        for l in b.get('lines', []):
            spans = [s for s in l['spans'] if s['text'].strip()]
            if not spans:
                continue
            text = ''.join(s['text'] for s in spans).strip()
            f0 = spans[0]['font']
            t0 = spans[0]['text'].strip()
            m = re.match(r'^(Theorem|Lemma|Proposition|Corollary|Remark) (\d+\.\d+)\.', t0)
            if m and 'CMBX' in f0:
                out.append(('statement', m.group(2), m.group(1), pno))
                continue
            if 'CMTI' in f0 and t0 == 'Remark' and len(spans) > 1:
                m = re.match(r'^(\d+\.\d+)$', spans[1]['text'].strip())
                if m:
                    out.append(('statement', m.group(1), 'Remark', pno))
                    continue
            if 'CMBX' in f0 and t0.startswith('Definition'):
                out.append(('definition', '-', '', pno))
            f1 = spans[1]['font'] if len(spans) > 1 else ''
            m = re.match(r'^(\d+\.\d+)\.$', t0)
            if m and 'CMBX' in f1 and spans[0]['bbox'][0] < 100:
                out.append(('subsection', m.group(1), '', pno))
                continue
            m = re.match(r'^(\d+)\.$', t0)
            if m and 'CMCSC' in f1:
                out.append(('section', m.group(1), '', pno))
                continue
            m = re.match(r'^Figure (\d+)\.', text)
            if m and 'CMCSC' in f0:
                out.append(('figure', m.group(1), '', pno))
                continue
            for s in spans:
                t = s['text'].strip()
                m = re.match(r'^\(([A-Z]?\d+(\.\d+)?[a-z]?)\)$', t)
                if m and s['bbox'][0] > 0.75 * width:
                    out.append(('tag', m.group(1), '', pno))
for kind, num, extra, pno in out:
    print(kind, num, extra or '-', pno)
