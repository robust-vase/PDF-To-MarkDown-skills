#!/usr/bin/env python3
"""Validate a Markdown extraction package produced by the MinerU-backed skill."""

from __future__ import annotations

import argparse
import json
import re
from pathlib import Path

IMAGE_LINK_RE = re.compile(r"!\[[^\]]*\]\(([^)]+)\)")
PAGE_ANCHOR_RE = re.compile(r"<!-- page: (\d+) -->")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("markdown", type=Path)
    args = parser.parse_args()

    markdown_path = args.markdown.expanduser().resolve()
    if not markdown_path.is_file():
        raise SystemExit(f"Markdown file does not exist: {markdown_path}")

    text = markdown_path.read_text(encoding="utf-8")
    errors: list[str] = []
    warnings: list[str] = []
    if not text.strip():
        errors.append("Markdown is empty.")

    anchors = [int(value) for value in PAGE_ANCHOR_RE.findall(text)]
    if not anchors:
        warnings.append("No page anchors were found; the raw-Markdown fallback may have been used.")
    elif anchors != sorted(set(anchors)):
        warnings.append("Page anchors are duplicated or out of order.")

    root = markdown_path.parent.resolve()
    refs: list[str] = []
    missing: list[str] = []
    for raw in IMAGE_LINK_RE.findall(text):
        target = raw.strip().strip("<>")
        if target.startswith(("http://", "https://", "data:")):
            continue
        refs.append(target)
        resolved = (root / target).resolve()
        try:
            resolved.relative_to(root)
        except ValueError:
            errors.append(f"Image reference escapes output directory: {target}")
            continue
        if not resolved.is_file():
            missing.append(target)
    if missing:
        errors.append("Missing image files: " + ", ".join(sorted(set(missing))))

    manifest_path = markdown_path.with_name(f"{markdown_path.stem}.extract.json")
    manifest = None
    if not manifest_path.is_file():
        pass  # Manifest is opt-in (--manifest), silent for lean default
    else:
        try:
            manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
        except json.JSONDecodeError as exc:
            errors.append(f"Manifest JSON is invalid: {exc}")

    if isinstance(manifest, dict):
        expected = manifest.get("extraction", {}).get("pages_extracted", [])
        render_mode = manifest.get("extraction", {}).get("render_mode")
        if expected and anchors and len(anchors) != len(expected):
            errors.append(f"Page anchor count {len(anchors)} does not match manifest {len(expected)}.")
        if render_mode == "raw-markdown-fallback":
            warnings.append("Output used raw MinerU Markdown fallback.")
        manifest_refs = manifest.get("output", {}).get("image_references", [])
        if sorted(refs) != sorted(manifest_refs):
            warnings.append("Markdown image references differ from the manifest.")

    result = {
        "status": "ok" if not errors else "error",
        "markdown": str(markdown_path),
        "manifest": str(manifest_path),
        "page_anchor_count": len(anchors),
        "image_reference_count": len(refs),
        "all_image_links_resolve": not missing,
        "errors": errors,
        "warnings": warnings,
    }
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return 0 if not errors else 1


if __name__ == "__main__":
    raise SystemExit(main())
