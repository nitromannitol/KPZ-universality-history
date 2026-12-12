"""Check the standalone uniform paper, TeX labels, PDF destinations and check links."""
from pathlib import Path
import re
import json
from subprocess import check_output
import sys

paper = Path(sys.argv[1]) if len(sys.argv)>1 else Path('results/92-full')
pdf = str(paper/'complete.pdf')
def run(*args):
    return check_output(list(args)).decode()
print(run('qpdf','--check',pdf).strip())
j = json.loads(run('qpdf','--json',pdf))
pages = {p['object']:p['pageposfrom1'] for p in j['pages']}
objects = {k.removeprefix('obj:'):v.get('value') for k,v in j['qpdf'][1].items()}
def resolve(elem):
    if isinstance(elem,str) and elem in objects:
        return resolve(objects[elem])
    return elem
def names(tree):
    t=resolve(tree)
    if '/Names' in t:
        for k,v in zip(t['/Names'][::2],t['/Names'][1::2]):
            yield k,resolve(v)['/D'][0]
    for k in t.get('/Kids',[]):
        yield from names(k)
root=resolve(objects['trailer']['/Root'])
named=dict(names(resolve(root['/Names'])['/Dests']))
assert len(pages)==95, len(pages)
assert all(v in pages for v in named.values())
goto,uri=[],[]
for po in pages:
    for a in resolve(objects[po].get('/Annots',[])):
        a=resolve(a)
        if a['/Subtype']!='/Link':
            raise ValueError(a)
        r=a['/Rect']
        assert 0<=r[0]<r[2]<=612 and 0<=r[1]<r[3]<=792,(pages[po],r)
        data=resolve(a['/A'])
        if data['/S']=='/GoTo':
            assert data['/D'] in named,data
            goto.append(data['/D'])
        elif data['/S']=='/URI':
            uri.append(data['/URI'])
        else:
            raise ValueError(data)
assert set(uri)=={'u:https://arxiv.org/abs/1510.00859v2','u:https://arxiv.org/abs/2611.33433v1'},uri
assert len(j['outlines'])==31
for i,info in enumerate(j['outlines'],1):
    expected='u:section.'+str(i) if i<31 else 'u:section*.1'
    assert info['dest']['/D'][0]==named[expected]
    assert info['title'].startswith(str(i)+'. ') if i<31 else info['title']=='References'
print(f'{len(pages)} pages, {len(named)} named destinations, {len(goto)} working internal link annotations, {len(uri)} reference links, 31 correct bookmarks.')
tex = (paper/'complete.tex').read_text()
chapters = re.findall(r'\\input\{tex/(.*?)\}',tex)
assert len(chapters)==31 and len(set(chapters))==31
assert {p.stem for p in (paper/'tex').glob('*.tex')}==set(chapters)
src = [(paper/'tex'/(name+'.tex')).read_text() for name in chapters]
where={}
for i,body in enumerate(src,1):
    for label in re.findall(r'\\label\{([^{}]+)\}',body):
        assert label not in where
        where[label]=i
uses=[]
for i,body in enumerate(src,1):
    for tag,label in re.findall(r'\\(ref|eqref|pageref)\{([^{}]+)\}',body):
        assert where[label]<=i or i==1,(label,i)
        assert (tag=='eqref') == label.startswith('eq:'),label
        uses.append(label)
assert not any(key.startswith(('eq:','fig:')) and key not in uses for key in where)
assert len(where)==322 and len(uses)>1090
print(len(where),'unique labels.',len(uses),'TeX references including page links. All equation and figure labels used.')
audit=paper/'audit'
checks={p.name for p in audit.glob('*.md')}
guide=(paper/'whole-proof-check.md').read_text()
assert len(checks)==19 and checks==set(re.findall(r'\]\(audit/([^\)]+)\)',guide))
nlinks=0
for p in paper.rglob('*.md'):
    t=p.read_text()
    for dest in re.findall(r'\]\(([^\)]+)\)',t):
        if dest=='t-u': # adjacent mathematical factors
            continue
        if dest.startswith(('https:','http:','#')):
            continue
        target=(p.parent / dest.split('#')[0]).resolve()
        assert target.is_relative_to(paper.resolve()) and target.exists(),(p,dest)
        nlinks+=1
    assert t.count('$')%2==0,p
print(nlinks,'local Markdown links resolved inside the package. All 19 detailed checks are linked.')
contents=run('pdftotext','-layout',pdf,'-').rstrip('\f').split('\f')
assert len(contents)==len(pages)
for i,t in enumerate(contents,1):
    assert t.strip() and '??' not in t and '\ufffd' not in t, i
for i in range(1,15):
    assert sum(bool(re.search(rf'Figure {i}\.',p)) for p in contents)>=1,i
print('No missing page, unresolved reference symbol or unknown glyph. All 14 figures present.')
