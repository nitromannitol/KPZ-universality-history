"""Build a local manuscript in an isolated directory. Python 3.9+, pdfLaTeX and BibTeX."""
from pathlib import Path
from hashlib import sha256
import argparse
import json
import os
import re
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def digest(p):
    return sha256(p.read_bytes()).hexdigest()


def check(test, reason):
    if not test:
        raise RuntimeError(reason)


def build(name, install):
    check(re.fullmatch(r"[a-zA-Z0-9_-]+", name), "Unsafe basename")
    target = ROOT / (name + ".pdf")
    check(not install or not (ROOT / "SHA256.txt").exists(), "Frozen edition")
    files = set()
    def include(p):
        if p in files:
            return
        check(p.resolve().is_relative_to(ROOT), "Outside project")
        files.add(p)
        for child in re.findall(r"\\input\{([^{}]+)\}", p.read_text()):
            include(ROOT / (child if child.endswith(".tex") else child + ".tex"))
    include(ROOT / (name + ".tex"))
    bibs = re.findall(r"\\bibliography\{([^{}]+)\}", (ROOT/(name+".tex")).read_text())
    files.update(ROOT/(b+".bib") for bs in bibs for b in bs.split(","))
    def inventory():
        return {str(p.relative_to(ROOT)):digest(p) for p in sorted(files)}
    before = inventory()
    seed = sha256(json.dumps(before, sort_keys=True).encode()).hexdigest()[:32].upper()
    (ROOT / "tmp").mkdir(exist_ok=True)
    stage = Path(tempfile.mkdtemp(prefix=name+"-", dir=ROOT/"tmp"))
    print(stage.relative_to(ROOT), flush=True)
    env = os.environ.copy()
    env.update(SOURCE_DATE_EPOCH="1797370140", FORCE_SOURCE_DATE="1", TZ="UTC",
               TEXMFVAR=str(stage/"var"), TEXMFCONFIG=str(stage/"config"),
               BIBINPUTS=str(ROOT)+os.pathsep, TMPDIR=str(stage))
    def run(cmd, log):
        with (stage/log).open("wb") as out:
            proc = subprocess.run(cmd, cwd=ROOT, env=env, stdout=out, stderr=subprocess.STDOUT)
        check(not proc.returncode, (stage/log).read_text(errors="replace")[-2200:])
    aux = stage/(name+".aux")
    last = None
    for k in range(1,8):
        run(["pdflatex","-no-shell-escape","-recorder","-halt-on-error",
             "-file-line-error","-interaction=nonstopmode",
             "-jobname="+name, "-output-directory="+str(stage.relative_to(ROOT)),
             r"\pdftrailerid{"+seed+r"}\input{"+name+".tex}"], f"pass{k}.stdout")
        if k==1 and bibs:
            run(["bibtex",str((stage/name).relative_to(ROOT))], "bib.stdout")
            biblog = (stage/"bib.stdout").read_text()
            check(not re.search("Warning--|error message|I couldn't open",biblog), biblog)
        cur = [digest(p) for p in (aux, stage/(name+".toc"), stage/(name+".out")) if p.is_file()]
        if k>=3 and cur == last:
            break
        last=cur
    else:
        raise RuntimeError("Unstable auxiliary files")
    log = (stage/(name+".log")).read_text(errors="replace")
    errors=[l for l in log.splitlines() if re.search(
        r"Warning:|[Oo]verfull \\[hv]box|[Uu]nderfull \\[hv]box|pdf[Tt]e[Xx] warning|"
        r"Missing character:|LaTeX Error:|Rerun to get|^! |undefined references|multiply defined",l)]
    check(not errors, "\n".join(errors))
    check(inventory()==before, "A source changed during the build")
    pdf=stage/target.name
    auxtext=aux.read_text()
    keys=re.findall(r"\\bibcite\{([^}]+)\}",auxtext)
    cites={v for row in re.findall(r"\\citation\{([^}]+)\}",auxtext) for v in row.split(",")}
    check(set(keys)==cites, "Citations mismatch")
    count=int(re.findall(r"\\@abspage@last\{(\d+)\}",auxtext)[-1])
    info=dict(name=name,pages=count,passes=k,sha256=digest(pdf),citations=keys,sources=before)
    (stage/"build.json").write_text(json.dumps(info,indent=2)+"\n")
    if install:
        check(not target.is_symlink(), "Refusing to replace a symlink")
        shutil.copyfile(pdf,target)
        (ROOT/"auditoria").mkdir(exist_ok=True)
        shutil.copyfile(stage/"build.json",ROOT/"auditoria"/(name+".build.json"))
    print(name,count,k,len(keys),digest(pdf))


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("name",nargs="?",default="identification")
    parser.add_argument("--instalar",action="store_true")
    args=parser.parse_args()
    build(args.name,args.instalar)
