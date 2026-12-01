import json
import pathlib
import re
import sys

root = pathlib.Path("quests_datapack")
errors = []

for path in root.rglob("*.json"):
    try:
        json.loads(path.read_text(encoding="utf-8"))
    except Exception as exc:
        errors.append(f"Invalid JSON: {path}: {exc}")

meta = json.loads((root / "pack.mcmeta").read_text(encoding="utf-8"))
pack = meta.get("pack", {})
if pack.get("min_format") != 121 or pack.get("max_format") != 121:
    errors.append("pack.mcmeta must target pack format 121")

functions = {
    p.relative_to(root / "data").with_suffix("").as_posix().replace("/", ":")
    for p in (root / "data").rglob("*.mcfunction")
}
for path in (root / "data").rglob("*.mcfunction"):
    text = path.read_text(encoding="utf-8")
    for namespace, name in re.findall(r"\bfunction\s+([a-z0-9_.-]+):([a-z0-9_./-]+)", text):
        target = f"{namespace}:{name}"
        if target not in functions:
            errors.append(f"{path} references missing function {target}")

for tag in ("load", "tick"):
    tag_path = root / "data/minecraft/tags/function" / f"{tag}.json"
    if not tag_path.exists():
        errors.append(f"Missing function tag: {tag_path}")

if errors:
    print("\n".join(errors))
    sys.exit(1)

print(f"Validated metadata, JSON and function references. Found {len(functions)} functions.")
