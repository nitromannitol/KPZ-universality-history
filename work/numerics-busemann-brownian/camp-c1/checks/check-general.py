"""Check local proof records beginning with 93, then write a per-stage SHA-256 manifest."""
from hashlib import sha256
from pathlib import Path
import re
import sys
import os
os.chdir(Path(__file__).resolve().parent.parent)
end=int(sys.argv[1])
files=[]
for n in range(93,end+1):
    folder,=[p for p in Path("results").glob(f"{n}-*") if p.is_dir()]
    for name in ["proof.md","whole-proof-check.md","STATUS.md"]:
        assert (folder/name).is_file(), folder/name
    files.extend(p for p in folder.rglob("*") if p.is_file() and "__pycache__" not in p.parts)
count=0
for p in files+[Path("FAILED.md"),Path("checkpoint.md")]:
    if p.suffix!=".md":
        continue
    doc=p.read_text()
    for uri in re.findall(r"\]\(([^)\s]+)\)",doc):
        if '://' in uri: continue
        path,_,fragment=uri.partition('#')
        target=p.parent/path if path else p
        assert target.exists(),(p,target)
        if fragment.startswith('L') and fragment[1:].isdecimal():
            assert 1<=int(fragment[1:])<=len(target.read_text().splitlines()),(p,uri)
        count+=1
    if p.name=="proof.md":
        assert doc.count("$$")%2==0,p
        assert not any(line.strip()=="$" for line in doc.splitlines()),p
        tags=re.findall(r"\\tag\{(.*?)\}",doc)
        assert len(set(tags))==len(tags), p
def digest(p):return sha256(p.read_bytes()).hexdigest()
manifest=Path(f"checks/whole-proof-{end}.sha256")
lines="".join(f"{digest(p)}  {p}\n" for p in sorted(files))
if manifest.exists():
    assert manifest.read_text()==lines,manifest
else:
    manifest.write_text(lines)
print(len(files),"proof records,",count,"local links,",manifest)
