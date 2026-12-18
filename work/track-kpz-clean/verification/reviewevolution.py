import re,collections,sys,pathlib
track=pathlib.Path(__file__).resolve().parents[1]
source=track/'manuscript'/'evolution'/'sections'
tex='\n'.join(x.read_text() for x in sorted(source.glob("*.tex"))) if len(sys.argv)==1 else pathlib.Path(sys.argv[1]).read_text()
def lines(pattern,maxlen=120,ratio=0):
    matches=[(j+1,m.start(),s) for j,s in enumerate(tex.splitlines()) for m in re.finditer(pattern,s)]
    print(pattern, len(matches))
    for j,i,s in matches[:ratio]:
        a=max(0,i-maxlen//2)
        print(j,s[a:a+maxlen])
refs=collections.Counter(re.findall(r"\\(?:eq)?ref\{(.*?)\}",tex))
ls=collections.Counter(re.findall(r"\\label\{(.*?)\}",tex))
print("missing",set(refs)-set(ls),"unused",sorted(set(ls)-set(refs)),"duplicate",[k for k,v in ls.items() if v>1])
for pattern,n in [(r'\\[lg]e\b',5),(r'\\(?:Rightarrow|Leftrightarrow|forall|exists)\b',4),(r'\\(?:begin|end)\{(?:displaymath|eqnarray)\}',1),(r'\\\[',1),(r'[—–]',3),(r'\.\s+\$[a-zA-Z]',5),(r'\\frac\d',3),(r'\$,\s*\$',2),(r'\bany\b',4),(r'\bif\b(?![^$.]*?\bthen\b)',0),(r'\b(?:briefly|easily|clearly|technical|simply|important|evident|obvious|trivial|simple|straightforward|crucial)\b',4)]:lines(pattern,ratio=n)
q=0
for m in re.finditer(r'\\begin\{(equation|align|multline)\*?\}.*?\\end\{\1\*?\}',tex,re.S):
    g=re.sub(r'\\(?:label|tag)\{.*?\}|\\end\{(?:equation|align|multline)\*?\}','',m.group()).strip()
    if not (g.endswith(r'\,.') or g.endswith(r'\,,')):
        print("Unpunctuated",tex[:m.start()].count('\n')+1,g[-88:])
        q+=1
        if q==20:break
