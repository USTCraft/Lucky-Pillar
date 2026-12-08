"""Update a single tracked patch from an editable installation."""
import argparse
import difflib
import hashlib
import io
import json
from pathlib import Path
from zipfile import ZipFile

from install import ROOT, member_path, original_member


def changes(old, new, path):
    if type(old) is dict and type(new) is dict:
        for key in sorted(old.keys() - new.keys()):
            yield ["remove", path + [key]]
        for key, value in new.items():
            if key in old:
                yield from changes(old[key], value, path + [key])
            else:
                yield ["set", path + [key], value]
    elif type(old) is list and type(new) is list and len(old) == len(new):
        for index, (before, after) in enumerate(zip(old, new)):
            yield from changes(before, after, path + [index])
    elif type(old) is list and type(new) is list:
        encode = lambda value: json.dumps(value, sort_keys=True)
        matcher = difflib.SequenceMatcher(None, list(map(encode, old)), list(map(encode, new)), autojunk=False)
        for op, i, j, k, l in reversed(matcher.get_opcodes()):
            if op != "equal":
                yield ["splice", path, i, j - i, new[k:l]]
    elif type(old) != type(new) or old != new:
        yield ["set", path, new]


def dump(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes((json.dumps(data, indent=2, ensure_ascii=False) + "\n").encode("utf8"))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path)
    parser.add_argument("pack", choices=("data", "resources", "animations"))
    parser.add_argument("member")
    parser.add_argument("--upstream", type=Path, required=True)
    args = parser.parse_args()
    rel = member_path(args.member).as_posix()
    manifest_path = ROOT / "manifest.json"
    manifest = json.loads(manifest_path.read_bytes())
    if hashlib.sha256(args.upstream.read_bytes()).hexdigest() != manifest["upstream_sha256"]:
        parser.error("Wrong upstream .mrpack")
    spec = manifest["packs"][args.pack]
    new = (args.work / "packs" / args.pack / rel).read_bytes()
    with ZipFile(args.upstream) as mrpack, ZipFile(io.BytesIO(mrpack.read(spec["archive"]))) as pack:
        if rel not in pack.namelist() and rel not in spec.get("derived", {}):
            target = ROOT / "overlay" / args.pack / rel
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(new)
            return
        old = original_member(pack, spec, rel)
    if (ROOT / "overlay" / args.pack / rel).exists():
        parser.error("An overlay already replaces this upstream file")
    if rel.endswith((".json", ".mcmeta")):
        patch = {"edits": list(changes(json.loads(old), json.loads(new), []))}
    else:
        # Compare Unicode characters so every literal starts on a UTF-8 boundary.
        a, b = old.decode("utf8"), new.decode("utf8")
        offsets = [0]
        for char in a:
            offsets.append(offsets[-1] + len(char.encode("utf8")))
        patch = []
        for op, i, j, k, l in difflib.SequenceMatcher(None, a, b, autojunk=False).get_opcodes():
            if op == "equal":
                patch.append([offsets[i], offsets[j]])
            elif k < l:
                patch.append(b[k:l])
    dump(ROOT / "patches" / args.pack / (rel + ".json"), patch)
    if rel not in spec["patches"]:
        spec["patches"] = sorted(spec["patches"] + [rel])
        dump(manifest_path, manifest)


if __name__ == "__main__":
    main()
