#!/usr/bin/env python3
"""
Cold Front Forge - Media Optimization Utility (TinyPNG -> WebP)

Compresses, resizes, and converts project media assets (.jpg, .jpeg, .png)
to .webp using the TinyPNG (tinify) API. Intended to run after publishing
marketplace listings so raw source photos can be replaced with lean WebP
assets for GitHub and the Cold Front Forge website.
"""

from __future__ import annotations

import argparse
import os
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
PROJECTS_DIR = REPO_ROOT / "projects"
SUPPORTED_EXTS = {".jpg", ".jpeg", ".png"}


def load_api_key(cli_key: str | None) -> str:
    """Resolve TINIFY_API_KEY from CLI, environment, or local .env file."""
    if cli_key:
        return cli_key.strip()
    if env_key := os.environ.get("TINIFY_API_KEY"):
        return env_key.strip()

    env_file = REPO_ROOT / ".env"
    if env_file.is_file():
        for raw_line in env_file.read_text(encoding="utf-8").splitlines():
            line = raw_line.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            key, value = line.split("=", 1)
            if key.strip() == "TINIFY_API_KEY":
                return value.strip().strip('"').strip("'")

    return ""


def find_project_dirs(project_filter: str | None) -> list[Path]:
    """Return matching project directories containing an assets/media folder."""
    media_parents: list[Path] = []
    for media_dir in sorted(PROJECTS_DIR.rglob("assets/media")):
        if media_dir.is_dir():
            media_parents.append(media_dir.parent.parent)

    if not project_filter:
        return media_parents

    needle = project_filter.lower()
    matches = [
        p
        for p in media_parents
        if p.name.lower() == needle
        or needle in p.relative_to(REPO_ROOT).as_posix().lower()
    ]
    return matches


def collect_images(project_dirs: list[Path], include_renders: bool) -> list[Path]:
    """Collect convertible images under each project's assets/media folder."""
    images: list[Path] = []
    for project_dir in project_dirs:
        media_dir = project_dir / "assets" / "media"
        for path in sorted(media_dir.rglob("*")):
            if not path.is_file():
                continue
            if path.suffix.lower() not in SUPPORTED_EXTS:
                continue
            if not include_renders and "renders" in path.relative_to(media_dir).parts:
                continue
            images.append(path)
    return images


def update_markdown_links(project_dir: Path, old_name: str, new_name: str) -> list[Path]:
    """Replace old image filenames with new .webp names in project markdown files."""
    updated: list[Path] = []
    for md_file in sorted(project_dir.glob("*.md")):
        content = md_file.read_text(encoding="utf-8")
        if old_name in content:
            md_file.write_text(content.replace(old_name, new_name), encoding="utf-8")
            updated.append(md_file)
    return updated


def optimize_image(
    src_path: Path,
    max_width: int,
    delete_original: bool,
    tinify_mod: object,
) -> tuple[Path, int, int]:
    """Convert a single image to WebP (with optional width scaling) via TinyPNG."""
    dest_path = src_path.with_suffix(".webp")
    before_bytes = src_path.stat().st_size

    source = tinify_mod.from_file(str(src_path))
    if max_width > 0:
        source = source.resize(method="scale", width=max_width)
    converted = source.convert(type=["image/webp"])
    converted.to_file(str(dest_path))

    after_bytes = dest_path.stat().st_size
    if delete_original and dest_path.exists():
        src_path.unlink()

    return dest_path, before_bytes, after_bytes


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Convert and resize project media images to WebP via TinyPNG."
    )
    parser.add_argument(
        "--project",
        help="Project slug or relative path (e.g., charging-wing-magnet). Omit with --all.",
    )
    parser.add_argument(
        "--all",
        action="store_true",
        help="Process all projects under projects/.",
    )
    parser.add_argument(
        "--max-width",
        type=int,
        default=1920,
        help="Maximum width in pixels for scaling (default: 1920, 0 to skip resize).",
    )
    parser.add_argument(
        "--include-renders",
        action="store_true",
        help="Also convert images under assets/media/renders/ (default: photos only).",
    )
    parser.add_argument(
        "--delete-originals",
        action="store_true",
        help="Delete original .jpg/.png files after successful .webp conversion.",
    )
    parser.add_argument(
        "--update-links",
        action="store_true",
        help="Update image filename references in project *.md files to .webp.",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="List target images and estimated TinyPNG credits without calling the API.",
    )
    parser.add_argument(
        "--api-key",
        help="TinyPNG API key (overrides TINIFY_API_KEY env var and .env).",
    )
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    if not args.project and not args.all:
        print("Specify --project <slug> or --all (use --dry-run to preview).", file=sys.stderr)
        return 1

    project_dirs = find_project_dirs(None if args.all else args.project)
    if not project_dirs:
        print(f"No matching project media directories found for: {args.project}", file=sys.stderr)
        return 1

    images = collect_images(project_dirs, include_renders=args.include_renders)
    if not images:
        print("No .jpg/.jpeg/.png images found to optimize.")
        return 0

    ops_per_image = 3 if args.max_width > 0 else 2
    if args.dry_run:
        total_mb = sum(p.stat().st_size for p in images) / (1024 * 1024)
        print(f"Dry run: {len(images)} image(s) ({total_mb:.2f} MB), ~{len(images) * ops_per_image} TinyPNG API ops:")
        for img in images:
            print(f"  - {img.relative_to(REPO_ROOT).as_posix()} ({img.stat().st_size / 1024:.0f} KB)")
        return 0

    api_key = load_api_key(args.api_key)
    if not api_key:
        print("Missing TINIFY_API_KEY (set env var, .env, or --api-key).", file=sys.stderr)
        return 1

    try:
        import tinify  # type: ignore[import-not-found]
    except ImportError:
        print("Missing 'tinify' package. Install it with: pip install tinify", file=sys.stderr)
        return 1

    tinify.key = api_key

    total_before = 0
    total_after = 0
    for img in images:
        rel_src = img.relative_to(REPO_ROOT).as_posix()
        try:
            dest, before, after = optimize_image(
                img,
                max_width=args.max_width,
                delete_original=args.delete_originals,
                tinify_mod=tinify,
            )
            total_before += before
            total_after += after
            print(f"  OK  {rel_src} -> {dest.name} ({before / 1024:.0f} KB -> {after / 1024:.0f} KB)")

            if args.update_links:
                project_dir = img.parents[3] if img.parent.name in {"photos", "renders"} else img.parents[2]
                for md in update_markdown_links(project_dir, img.name, dest.name):
                    print(f"      Updated link in {md.relative_to(REPO_ROOT).as_posix()}")
        except Exception as exc:  # noqa: BLE001
            print(f"  ERR {rel_src}: {exc}", file=sys.stderr)
            return 1

    saved_mb = (total_before - total_after) / (1024 * 1024)
    print(f"Done: {len(images)} image(s) converted, saved {saved_mb:.2f} MB.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
