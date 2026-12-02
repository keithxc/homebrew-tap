#!/usr/bin/env python3
"""Update version and sha256 for a Cask in keithxc/homebrew-tap."""
import argparse
import hashlib
from pathlib import Path
import re
import sys


def compute_sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def main() -> None:
    parser = argparse.ArgumentParser(description="Bump version and sha256 in a Cask.")
    parser.add_argument("cask", help="Cask token (e.g. silex, deskport, tio-gui, floatingball)")
    parser.add_argument("--version", required=True, help="New version string (without leading v)")
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--sha256", help="Explicit 64-char hex SHA-256")
    group.add_argument("--file", type=Path, help="Compute SHA-256 from local artifact file")
    args = parser.parse_args()

    tap_root = Path(__file__).resolve().parents[1]
    cask_path = tap_root / "Casks" / f"{args.cask}.rb"
    if not cask_path.is_file():
        raise SystemExit(f"Cask not found: {cask_path}")

    sha = args.sha256.strip().lower() if args.sha256 else compute_sha256(args.file)
    if not re.fullmatch(r"[0-9a-f]{64}", sha):
        raise SystemExit(f"Invalid SHA-256: {sha}")

    text = cask_path.read_text(encoding="utf-8")
    new_text, n_ver = re.subn(r'(^\s*version\s+)"[^"]+"', rf'\1"{args.version}"', text, count=1, flags=re.M)
    new_text, n_sha = re.subn(r'(^\s*sha256\s+)"[^"]+"', rf'\1"{sha}"', new_text, count=1, flags=re.M)
    if n_ver != 1 or n_sha != 1:
        raise SystemExit(f"Failed to update version/sha256 in {cask_path}")
    cask_path.write_text(new_text, encoding="utf-8")

    readme_path = tap_root / "README.md"
    if readme_path.is_file():
        readme = readme_path.read_text(encoding="utf-8")
        pattern = rf'(\|\s*`{re.escape(args.cask)}`\s*\|[^|]+\|\s*`)[^`]+(`)'
        updated, count = re.subn(pattern, rf'\g<1>{args.version}\2', readme, count=1)
        if count == 1:
            readme_path.write_text(updated, encoding="utf-8")

    print(f"Updated {cask_path.name}: version={args.version} sha256={sha}")


if __name__ == "__main__":
    main()
