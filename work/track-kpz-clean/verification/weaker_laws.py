"""Select the extensions and combine their common assumptions."""
from pathlib import Path
import re
root=Path(__file__).resolve().parents[1]
syn=root/'synthesis'
def source(a):
    s=(root/'round-05'/a/'proposal.md').read_text()
    s=s.replace('../../../../unified/','../../../unified/').replace('../../synthesis/','')
    s=re.sub(r'\.\./\.\./manuscript/round-03/candidate\.md(?:#[^)]*)?', '../manuscript/round-05/candidate.pdf',s)
    s=s.replace('third reading copy','bounded argument').replace('third draft','bounded argument').replace('third-draft','bounded').replace('reading copy','bounded argument').replace('third path note','path argument').replace('third high-score argument','high-score argument')
    s=s.replace('╲','\\').replace('╱','/').replace('═','=').replace('→',r'$\to$')
    return s
def save(k,s):
    (syn/('05-'+k+'.md')).write_text(s.strip()+'\n')
a=source('a')
a=a.replace('The two required bounds have the form','In the examples below one has the stronger bounds')
b=source('b')
b=b.replace('**Results and inputs**','**Results and inputs.**')
b=b.replace('bounded vertex weights','arbitrary bounded vertex weights')
c=source('c')
c=c.replace('The first condition follows from hypothesis 2 of', 'The first condition follows, after rescaling the threshold, from hypothesis 2 of')
i=c.index("Here is the elementary disjoint occurrence inequality")
j=c.index("Restore the original weights",i)
c=c[:i]+r"""Apply (SA7) of [the segment argument](05-scales.md) directly to the floored weights with $s=2(A+J+1)$ in scaled units. Each crossing just described can also be made using the consecutive bands in that proof. Each counted set certifies failure of the increasing event using only its own arrivals, and splitting these coordinates one at a time gives an exponential lower tail for the floored score.

"""+c[j:]
save('scales',a)
save('comparison',b)
save('tails',c)
parts=[]
for k in ['join','rows','unbounded','scales','comparison','density','tails']:
    s=(syn/('05-'+k+'.md')).read_text().strip()
    s=s.replace('of rounds 3 and 4','of the bounded argument').replace('of the earlier rounds','of the bounded argument')
    parts.append(s)
out=root/'manuscript'/'round-05'
s='\n\n'.join(parts)+'\n'
(out/'hypotheses.md').write_text(s)
print(len(s.split()),'words including formulas')
