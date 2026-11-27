"""Package the downloadable Lean verifier and the offline atlas from this workspace."""
import os
import tempfile
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile


ROOT = Path(__file__).resolve().parents[1]
DIST = ROOT / "web/dist"
OMIT = {".git", ".openai", ".lake", "__pycache__", ".DS_Store"}


def files(directory):
    # Prune build caches and hidden hosting state before descending.
    for here, dirs, names in os.walk(directory):
        dirs[:] = sorted(d for d in dirs if d not in OMIT)
        for name in sorted(names):
            if name not in OMIT and not name.endswith(".pyc"):
                yield Path(here) / name


def package(target, items, prefix):
    with tempfile.NamedTemporaryFile(dir=target.parent, suffix=".tmp", delete=False) as tmp:
        name = tmp.name
    try:
        with ZipFile(name, "w", ZIP_DEFLATED) as archive:
            for item in items:
                archive.write(item, prefix / item.relative_to(ROOT))
        with ZipFile(name) as archive:
            if archive.testzip() is not None:
                raise ValueError("ZIP 完整性检查失败")
        os.chmod(name, 0o644)
        os.replace(name, target)
    finally:
        Path(name).unlink(missing_ok=True)
    print(target, target.stat().st_size)


if __name__ == "__main__":
    verification = [*files(ROOT / "relations"), ROOT / "scripts/audit_relations.py",
                    ROOT / "scripts/check_context.py", DIST / "relations.json",
                    DIST / "condition-index.json", DIST / "case-context.json", DIST / "atlas.json"]
    package(DIST / "compare/lean-relations.zip", verification, Path("law-relations"))
    package(ROOT.parent / "law-lean-atlas.zip", files(ROOT), Path("law-lean-atlas"))
