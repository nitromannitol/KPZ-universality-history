"""Save and verify changes since a complete archive, keeping the complete file list.

Reconstruct into an empty directory by extracting the named base archive,
then the changes, and retaining only files in the new .files.sha256 list.
The catalog and the digests are outside the archive.
"""
from pathlib import Path
from hashlib import sha256
from io import BytesIO
import os, sys, tarfile, re

os.chdir(Path(__file__).resolve().parents[1])
base, tag = sys.argv[1:]
for label in (base, tag):
    if not re.fullmatch(r'20[0-9]{6}-[0-9]{4}[a-z]?',label):
        raise ValueError(label)
folder=Path("preservation")
original=folder/f"C1-{base}UTC"
target=folder/f"C1-{tag}UTC-from-{base}UTC"
archive=target.with_suffix(".tar.gz")
catalog=target.with_suffix(".files.sha256")
digest=target.with_suffix(".tar.gz.sha256")

def records(path):
    return {k:v for v,k in (line.split('  ',1) for line in path.read_text().splitlines())}

def checksum(data):
    return sha256(data).hexdigest()

def validate(prefix, hashes):
    name=prefix.with_suffix(".tar.gz")
    assert checksum(name.read_bytes())==prefix.with_suffix(".tar.gz.sha256").read_text().split()[0]
    seen=set()
    with tarfile.open(name,"r:gz") as f:
        for member in f:
            assert member.isfile() and member.name in hashes and member.name not in seen
            assert checksum(f.extractfile(member).read())==hashes[member.name],member.name
            seen.add(member.name)
    assert seen==set(hashes)

old=records(original.with_suffix(".files.sha256"))
validate(original,old)
if not archive.exists():
    files=[p for p in Path().glob("*.md") if p.is_file() and not p.is_symlink()]
    for name in ["checks","notes","results","sources"]:
        files.extend(p for p in Path(name).rglob("*") if p.is_file() and not p.is_symlink())
    assert not catalog.exists() and not digest.exists()
    hashes={}
    with tarfile.open(archive,'x:gz',compresslevel=3,format=tarfile.PAX_FORMAT) as f:
        for p in sorted(files):
            data=p.read_bytes()
            hashes[str(p)]=checksum(data)
            if old.get(str(p))!=hashes[str(p)]:
                header=f.gettarinfo(str(p))
                assert header.size==len(data)
                f.addfile(header,BytesIO(data))
    catalog.write_text(''.join(f'{v}  {k}\n' for k,v in hashes.items()))
    digest.write_text(f'{checksum(archive.read_bytes())}  {archive}\n')
hashes=records(catalog)
delta={k:v for k,v in hashes.items() if old.get(k)!=v}
validate(target,delta)
print(len(hashes),"files verified from full source and",len(delta),"new/changed files",digest.read_text())
