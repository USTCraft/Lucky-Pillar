"""Package the editable local packs for the 26.4.1 server."""
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

root = Path(__file__).resolve().parent
for folder, output in [
    ("data", "server/world/datapacks/yw-pillar-datapack.zip"),
    ("animations", "server/world/datapacks/aj.pillar-datapack.zip"),
    ("resources", "server/world/resources.zip"),
]:
    source = root / "packs" / folder
    target = root / output
    with ZipFile(target.with_suffix(".tmp"), "w", ZIP_DEFLATED) as archive:
        for path in sorted(source.rglob("*")):
            if path.is_file():
                archive.write(path, path.relative_to(source))
    target.with_suffix(".tmp").replace(target)
