"""Assemble the 26.4.1 server from the author's pinned Modrinth download."""
import argparse
import gzip
import hashlib
import io
import json
from pathlib import Path, PurePosixPath
import shutil
import struct
import tempfile
import urllib.request
from zipfile import ZipFile, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parent
URL = "https://cdn.modrinth.com/data/WIIu1a83/versions/reFTSncs/Lucky-Pillar-0.2.0.mrpack"
WORLD = "overrides/saves/[0.2.0][Map]Lucky Pillar/"
TARGETS = {"data": "datapacks/yw-pillar-datapack.zip", "animations": "datapacks/aj.pillar-datapack.zip", "resources": "resources.zip"}


def member_path(name):
    path = PurePosixPath(name)
    if path.is_absolute() or ".." in path.parts or "\\" in name or ":" in name:
        raise ValueError("Invalid archive member: " + name)
    return path


def apply_patch(original, patch):
    if isinstance(patch, list):
        return b"".join(piece.encode("utf8") if isinstance(piece, str) else original[piece[0]:piece[1]] for piece in patch)
    if not patch["edits"]:
        return original
    document = json.loads(original)
    for operation, path, *args in patch["edits"]:
        if operation == "splice":
            array = document
            for key in path:
                array = array[key]
            start, count, values = args
            array[start:start + count] = values
        elif not path and operation == "set":
            document = args[0]
        else:
            parent = document
            for key in path[:-1]:
                parent = parent[key]
            if operation == "set":
                parent[path[-1]] = args[0]
            elif operation == "remove":
                del parent[path[-1]]
            else:
                raise ValueError("Unknown patch operation " + operation)
    return (json.dumps(document, ensure_ascii=False, indent=2) + "\n").encode("utf8")


def nbt_string(value):
    raw = value.encode("utf8")
    return struct.pack(">H", len(raw)) + raw


def clean_server_settings(name, data):
    # Only called for the two settings files of the checksum-pinned original map.
    if name == "level.dat":
        enabled = ["vanilla", "collective", "fabric-convention-tags-v2", "ok_zoomer",
                   "file/aj.pillar-datapack.zip", "file/yw-pillar-datapack.zip"]
        def pack_list(names):
            return bytes([9]) + nbt_string("Enabled") + bytes([8]) + struct.pack(">i", len(names)) + b"".join(nbt_string(v) for v in names)
        changes = [(pack_list(enabled), pack_list([enabled[0], *enabled[4:]]))]
    else:
        jade = bytes([3]) + nbt_string("jade:max_position_deviation") + struct.pack(">i", 21)
        changes = [(jade, b"")]
    raw = gzip.decompress(data)
    for old, new in changes:
        if raw.count(old) != 1:
            raise ValueError("Unexpected settings in " + name)
        raw = raw.replace(old, new)
    return gzip.compress(raw, mtime=0)


def original_member(pack, spec, name):
    derived = spec.get("derived", {}).get(name)
    if derived is None:
        return pack.read(name)
    data = pack.read(derived["source"])
    if "entry" in derived:
        entry = json.loads(data)["pools"][0]["entries"][derived["entry"]]
        for modifier in entry.get("functions", []):
            modifier["type"] = modifier.pop("function")
        if "functions" in entry:
            entry["modifier"] = entry.pop("functions")
        data = json.dumps({"pools": [{"rolls": 1, "entries": [entry]}]}, ensure_ascii=False).encode("utf8")
    return data


def assemble_pack(base, stage, kind, spec, editable):
    target = stage / "server/world" / TARGETS[kind]
    target.parent.mkdir(parents=True, exist_ok=True)
    changes = set(spec["patches"])
    overlay = ROOT / "overlay" / kind
    additions = {p.relative_to(overlay).as_posix(): p for p in overlay.rglob("*") if p.is_file()}
    with ZipFile(io.BytesIO(base.read(spec["archive"]))) as upstream, ZipFile(target, "w", ZIP_DEFLATED) as output:
        originals = {entry.filename for entry in upstream.infolist() if not entry.is_dir()}
        originals.update(spec.get("derived", {}))
        if changes - originals:
            raise ValueError("Missing upstream members " + str(changes - originals))
        for name in sorted(originals | additions.keys()):
            rel = member_path(name)
            if name in additions:
                data = additions[name].read_bytes()
            else:
                data = original_member(upstream, spec, name)
                if name in changes:
                    patch = ROOT / "patches" / kind / (name + ".json")
                    data = apply_patch(data, json.loads(patch.read_bytes()))
            output.writestr(name, data)
            if editable:
                dest = stage / "packs" / kind / rel
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_bytes(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--upstream", type=Path, help="Use a local copy of the original 0.2.0 .mrpack")
    parser.add_argument("--output", type=Path, default=Path("Lucky-Pillar-26.4.1"), help="New directory for the assembled server")
    parser.add_argument("--editable", action="store_true", help="Also unpack editable sources and the build script")
    args = parser.parse_args()
    dest = args.output.resolve()
    if dest.exists():
        parser.exit(1, "Output already exists. Choose a new directory.\n")
    dest.parent.mkdir(parents=True, exist_ok=True)
    manifest = json.loads((ROOT / "manifest.json").read_bytes())
    with tempfile.TemporaryDirectory(dir=dest.parent) as temp:
        stage = Path(temp) / "assembled"
        original = args.upstream
        if original is None:
            original = Path(temp) / "source.mrpack"
            req = urllib.request.Request(URL, headers={"User-Agent": "USTCraft-LuckyPillar-26.4.1-installer/1"})
            with urllib.request.urlopen(req, timeout=120) as response, original.open("wb") as output:
                shutil.copyfileobj(response, output)
        if hashlib.sha256(original.read_bytes()).hexdigest() != manifest["upstream_sha256"]:
            parser.exit(1, "Original .mrpack checksum mismatch. Use Modrinth release reFTSncs.\n")
        with ZipFile(original) as base:
            for entry in base.infolist():
                if entry.is_dir() or not entry.filename.startswith(WORLD):
                    continue
                name = entry.filename[len(WORLD):]
                if name not in ("level.dat", "icon.png") and not name.startswith(("dimensions/", "data/")):
                    continue
                output = stage / "server/world" / member_path(name)
                output.parent.mkdir(parents=True, exist_ok=True)
                if name in ("level.dat", "data/minecraft/game_rules.dat"):
                    output.write_bytes(clean_server_settings(name, base.read(entry)))
                else:
                    with base.open(entry) as source, output.open("wb") as stream:
                        shutil.copyfileobj(source, stream)
            for kind, spec in manifest["packs"].items():
                assemble_pack(base, stage, kind, spec, args.editable)
        for name in ("server.properties", "start.py", "start.sh"):
            shutil.copyfile(ROOT / "deploy" / name, stage / "server" / name)
        (stage / "server/start.sh").chmod(0o755)
        (stage / "server/eula.txt").write_bytes(b"eula=false\n")
        shutil.copyfile(stage / "server/world/resources.zip", stage / "Lucky-Pillar-resources-26.4.1.zip")
        if args.editable:
            shutil.copyfile(ROOT / "build.py", stage / "build.py")
        stage.rename(dest)
    print("Server:", dest / "server")
    print("Client resource pack:", dest / "Lucky-Pillar-resources-26.4.1.zip")


if __name__ == "__main__":
    main()
