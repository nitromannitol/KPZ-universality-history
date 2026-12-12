"""Make and test a single dated release of the standalone paper and author check."""
from hashlib import sha256
import os
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZipInfo, ZipFile, ZIP_DEFLATED

os.chdir(Path(__file__).resolve().parents[1])
base = Path("results/92-full")
package = base.parent / "92-full-20261212-1922UTC.zip"
digest = package.with_suffix(".zip.sha256")
stamp = (2026, 12, 12, 19, 22, 0)


def same_or_new(path, data):
    if path.exists():
        assert path.read_bytes() == data, f"Existing file differs: {path}"
    else:
        with path.open("xb") as f:
            f.write(data)


paths = sorted(base.rglob("*"))
assert not any(p.is_symlink() for p in paths)
contents = {p.relative_to(base).as_posix(): p.read_bytes()
            for p in paths if p.is_file() and p.name != "SHA256SUMS"
            and "build" not in p.relative_to(base).parts}
assert len(contents) == 56 and len([n for n in contents if n.startswith("tex/")]) == 31
assert len([n for n in contents if n.startswith("audit/")]) == 19
manifest = "".join(f"{sha256(data).hexdigest()}  {name}\n" for name, data in contents.items()).encode()
contents["SHA256SUMS"] = manifest
files = {f"{base.name}/{name}": data for name, data in sorted(contents.items())}
with TemporaryDirectory(prefix="test92-", dir="checks") as folder:
    staged = Path(folder) / package.name
    with ZipFile(staged, "x") as z:
        for name, data in files.items():
            header = ZipInfo(name, stamp)
            header.create_system = 3
            header.external_attr = (0o100644 << 16)
            z.writestr(header, data, compress_type=ZIP_DEFLATED, compresslevel=9)
    with ZipFile(staged, "r") as z:
        assert z.testzip() is None
        assert sorted(files) == sorted(z.namelist())
        for name, data in files.items():
            assert z.read(name) == data, name
        z.extractall(folder)
    root = Path(folder) / base.name
    subprocess.run(["sha256sum", "--check", "--quiet", "SHA256SUMS"], cwd=root, check=True)
    subprocess.run(["python3", "checks/verify92.py", str(root)], check=True)
    subprocess.run(["python3", "rebuild.py"], cwd=root, check=True)
    assert (root/"build"/"complete.pdf").read_bytes() == contents["complete.pdf"]
    subprocess.run(["sha256sum", "--check", "--quiet", "SHA256SUMS"], cwd=root, check=True)
    same_or_new(base / "SHA256SUMS", manifest)
    same_or_new(package, staged.read_bytes())
    sha = sha256(package.read_bytes()).hexdigest()
    same_or_new(digest, f"{sha}  {package}\n".encode())
    print(f"{len(files)} entries, {package.stat().st_size} bytes, {package}\nSHA-256 {sha}")
