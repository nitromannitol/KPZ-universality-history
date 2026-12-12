"""List forward TeX references and check links for the integrated proof."""
from pathlib import Path
import re, collections, hashlib
base = Path('results/78-uniform')
chapters = re.findall(r'\\input\{tex/(.*?)\}',(base/'uniform.tex').read_text())
data = [(base/'tex'/(p+'.tex')).read_text() for p in chapters]
places = {}
for index,t in enumerate(data,1):
    for key in re.findall(r'\\label\{(.*?)\}',t):
        assert key not in places, (key,index)
        places[key]=index
hits=collections.Counter()
for index,t in enumerate(data,1):
    refs=collections.defaultdict(list)
    for k,line in enumerate(t.splitlines(),1):
        for key in re.findall(r'\\(?:eq)?ref\{(.*?)\}',line):
            hits[key]+=1
            other=places[key]
            if other>index:
                refs[other].append((key,k))
    if refs:
        print(index,chapters[index-1],dict(refs))
print('checked',len(places),'definitions and',sum(hits.values()),'references')
print('unused',[k for k in places if not hits[k]])
print('pdf',hashlib.sha256((base/'uniform.pdf').read_bytes()).hexdigest())
print('tex',hashlib.sha256(((base/'uniform.tex').read_text()+''.join(data)).encode()).hexdigest())
for p in base.rglob('*.md'):
    for l in re.findall(r'\]\(([^)]+)\)',p.read_text()):
        if l == 't-u':continue  # adjacent factors in a LaTeX display
        if l.startswith(('http:','https:','#')):continue
        if not (p.parent/l.split('#')[0]).exists():print('missing link',str(p),l)

