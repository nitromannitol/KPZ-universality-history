"""Punctuation for displays and inline formulas."""
import pathlib,re
sections=pathlib.Path(__file__).resolve().parents[1]/'manuscript'/'evolution'/'sections'
alltext='\n'.join(f.read_text() for f in sorted(sections.glob('*.tex')))
refs=set(re.findall(r'\\(?:eq)?ref\{(.*?)\}',alltext))
def display(m):
    t=m.group(1)
    body=m.group()
    for label in re.findall(r'\\label\{(eq:[^}]*)\}',body):
        if label not in refs and body.count(r'\label{')==1:
            body=body.replace(r'\label{'+label+'}','').replace('{'+t+'}','{'+t+'*}')
    if r'\end{cases}' in body:
        body=body.replace('l>x+1 .','l>x+1').replace(r't<c_*\,.'+'\n'+r' \end{cases}',r't<c_*'+'\n'+r' \end{cases}')
    parts=re.split(r'(\s*\\end\{(?:equation|align|multline)\*?\})$',body)
    b=parts[0]
    clean=re.sub(r'\\(?:tag|label)\{.*?\}','',b).strip()
    if not clean.endswith((r'\,.',r'\,,')):
        b+=r'\,.' if clean.endswith(r'\end{cases}') else r'\,,'
    return b+parts[1]
for f in sorted(sections.glob("*.tex")):
    s=f.read_text()
    s=re.sub(r'\\begin\{(equation|align|multline)\*?\}.*?\\end\{\1\*?\}',display,s,flags=re.S)
    for pair in pathlib.Path(__file__).with_name('prose6.txt').read_text().splitlines():
        x,y=pair.split('|=')
        s=s.replace(x,y)
    s=s.replace('$, $',r',\ ')
    if f.read_text()!=s:f.write_text(s)
