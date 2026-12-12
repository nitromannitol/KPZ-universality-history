from pathlib import Path
import subprocess,sys,re
base=Path(__file__).resolve().parents[1]
root=base/'results'/'60-brownian'
out=base/'checks'/'build60'
out.mkdir(exist_ok=True)
def run(args):
    p=subprocess.run(args,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,cwd=root)
    data=p.stdout.decode('utf8',errors='replace')
    if p.returncode:
        print(data[-2400:])
        raise SystemExit(p.returncode)
    return data
for i in range(4):
    cmd=['pdflatex','-file-line-error','-halt-on-error','-interaction=nonstopmode','-output-directory='+str(out),'brownian.tex']
    log=run(cmd)
    if not re.search('Rerun to get|Rerun to|undefined|multiply.defined|may have changed|rerun LaTeX',log,re.I):break
print('runs',i+1)
for m in re.finditer(r'Warning:|Overfull|Underfull|Output written',log):
    print(log[m.start():log.find('\n',m.start())+1].strip(),end=' / ')
    if log[m.start():].startswith('Overfull'):print(log[log.find('\n',m.start())+1:][:130])
print()
pdf=str(out/'brownian.pdf')
pages=int(re.search(r'Pages:\s+(\d+)',run(['pdfinfo',pdf])).group(1))
print('pages',pages)
run(['pdftotext','-layout',pdf,str(out/'brownian.txt')])
if len(sys.argv)>1:
    start=int(sys.argv[1])
    if start<0:start=max(1,pages+1+start)
else:start=1
for i in range(start,pages+1):
    run(['pdftoppm','-f',str(i),'-l',str(i),'-singlefile','-png','-scale-to','740',pdf,str(out/('page%d'%i))])

