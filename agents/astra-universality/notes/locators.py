"""List numbered statements and PDF page locations in a project source."""
import re, sys, subprocess, unicodedata
from pathlib import Path
doc=sys.argv[1]
root=Path(__file__).resolve().parents[3]
pdf=root/'work/zongrui'/('General '+doc+' last checkpoint.pdf')
src=subprocess.Popen(['nice','pdftotext',str(pdf),'-'],stdout=subprocess.PIPE)
idx=1
def norm(x):
    return unicodedata.normalize('NFKC',x).strip()
def headers():
    global idx
    for l in src.stdout:
        s=l.decode('utf-8')
        idx+=s.count('\f')
        z=norm(s)
        r=re.match(r'^(Theorem|Corollary|Definition|Proposition|Lemma|Question|Example|Assumption|Remark|Conjecture) ([a-zA-Z\d.]+)',z)
        if r:
            yield (idx,r.group(1),r.group(2).rstrip('.'))
out=Path(__file__).parent/(doc+'-locators.tsv')
with out.open('w') as f:
    for r in headers(): print(*r,sep='\t',file=f)
sys.exit(src.wait())
