"""Fetch the official 26.4.1 dedicated server and start the map."""
from hashlib import sha256
from pathlib import Path
import os
import shutil
import subprocess
import tempfile
import urllib.request

ROOT = Path(__file__).resolve().parent
SERVER = ROOT / "server.jar"
URL = "https://piston-data.mojang.com/v1/objects/20079a472e74225dc17f924ae69eb7710b372f58/server.jar"
SHA256 = "ca9ff6a1b27e603d4abb3660eb00884019675471f8cfe99a4f4659d2c79ffa96"

def digest(path):
    result = sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            result.update(chunk)
    return result.hexdigest()

def main():
    if SERVER.exists():
        if digest(SERVER) != SHA256:
            raise SystemExit("server.jar checksum mismatch. Move it aside and run this launcher again.")
    else:
        with tempfile.NamedTemporaryFile(dir=ROOT, delete=False) as stream:
            download = Path(stream.name)
        try:
            with urllib.request.urlopen(URL, timeout=90) as response, download.open("wb") as stream:
                shutil.copyfileobj(response, stream)
            if digest(download) != SHA256:
                raise SystemExit("Downloaded server.jar checksum mismatch.")
            os.replace(download, SERVER)
        finally:
            download.unlink(missing_ok=True)
    return subprocess.call(["java", "-Xmx2G", "-jar", str(SERVER), "nogui"], cwd=ROOT)

if __name__ == "__main__":
    raise SystemExit(main())
