"""Package the checked paper, verify every byte and run a fresh build in the workspace."""
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import hashlib
import subprocess
import tempfile
import re
import os

os.chdir(Path(__file__).resolve().parents[1])
base=Path("results/78-uniform")
package=base.parent/"78-uniform-20261212-1437UTC.zip"
files={str(p.relative_to(base.parent)):p for p in sorted(base.rglob("*")) if p.is_file()}
assert all(not p.is_symlink() for p in files.values())
if not package.exists():
    with ZipFile(package,"x",compression=ZIP_DEFLATED) as z:
        for name,p in files.items():
            z.write(p,name)
sha=hashlib.sha256(package.read_bytes()).hexdigest()
print(len(files),"files",sha,package,flush=True)
with tempfile.TemporaryDirectory(prefix="test78-",dir="checks") as td, ZipFile(package,"r") as z:
    assert z.testzip() is None
    assert sorted(files)==sorted(z.namelist())
    for name,p in files.items():
        assert z.read(name)==p.read_bytes()
    z.extractall(td)
    folder=Path(td)/base.name
    (folder/"build").mkdir()
    def run(*args):
        cp=subprocess.run(list(args),cwd=folder,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        if cp.returncode: print(cp.stdout[-1200:])
        cp.check_returncode()
        return cp.stdout
    for _ in range(4):
        log=run("pdflatex","-halt-on-error","-file-line-error","-interaction=nonstopmode","-output-directory=build","uniform.tex")
    assert not re.search(b"Warning:|Overfull|Underfull|undefined|Rerun to",log,re.I)
    assert re.search(b"Pages: +75",run("pdfinfo","build/uniform.pdf"))
    orig=run("pdftotext","-layout","uniform.pdf","-")
    built=run("pdftotext","-layout","build/uniform.pdf","-")
    assert orig==built
    print("Clean four-pass build OK. All references resolved, no warnings, 75 pages and identical text.")
digest=package.with_suffix(".zip.sha256")
if not digest.exists():
    digest.write_text(f"{sha}  {package}\n")
else:
    assert sha==digest.read_text().split()[0]
