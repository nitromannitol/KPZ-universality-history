"""Store a named immutable archive and check the contents against SHA-256."""
import hashlib
from io import BytesIO
from pathlib import Path
import os
import re
import sys
import tarfile

base=Path(__file__).resolve().parents[1]
os.chdir(base)
tag=sys.argv[1]
if not re.fullmatch(r'20[0-9]{6}-[0-9]{4}[a-z]?',tag):
    raise ValueError(tag)
folder=Path('preservation')
prefix=folder/('C1-'+tag+'UTC')
archive=prefix.with_suffix('.tar.gz')
sums=prefix.with_suffix('.files.sha256')
digest=prefix.with_suffix('.tar.gz.sha256')
files=sorted(p for p in Path().glob('*.md') if p.is_file())
for name in ['checks','notes','results','sources']:
    files.extend(p for p in Path(name).rglob('*') if p.is_file() and not p.is_symlink())
def sha(data):
    return hashlib.sha256(data).hexdigest()
if not archive.exists():
    hashes={}
    assert not sums.exists() and not digest.exists()
    with tarfile.open(archive,'x:gz',compresslevel=3,format=tarfile.PAX_FORMAT) as f:
        for p in sorted(files):
            data=p.read_bytes()
            hashes[str(p)]=sha(data)
            header=f.gettarinfo(str(p))
            assert header.size==len(data)
            f.addfile(header,BytesIO(data))
    sums.write_text(''.join(f'{v}  {k}\n' for k,v in hashes.items()))
    digest.write_text(f'{sha(archive.read_bytes())}  {archive}\n')
else:
    hashes={k:v for v,k in (line.split('  ',1) for line in sums.read_text().splitlines())}
with tarfile.open(archive,'r:gz') as f:
    seen=set()
    for member in f:
        assert member.isfile() and member.name in hashes and member.name not in seen
        assert sha(f.extractfile(member).read())==hashes[member.name],member.name
        seen.add(member.name)
    assert seen==set(hashes)
assert sha(archive.read_bytes())==digest.read_text().split()[0]
print(len(seen),'files verified',digest.read_text())
