"""Support helpers for the Action-book CaTDD functional tests."""

from __future__ import annotations

import importlib
import re
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Iterable

from pypdf import PdfReader


ROOT = Path(__file__).resolve().parents[2]
BOOKS = ROOT / "devBooks"
ACTION = BOOKS / "Action"
ACTION_ZH = BOOKS / "ActionZH"
PDF_EN = BOOKS / "CaTDD_in_Action.pdf"
PDF_ZH = BOOKS / "CaTDD_in_Action_ZH.pdf"
RENDERER = ROOT / "scripts" / "renderActionBooks.py"
EXPECTED_CHAPTERS = (
    "01_defineConcepts.md",
    "02_chatVibeCoding.md",
    "03_callSlashCommands.md",
    "04_applyClassicSWE.md",
    "05_beyondXyzSpec.md",
)


def chapter_names(directory: Path) -> tuple[str, ...]:
    return tuple(sorted(path.name for path in directory.glob("*.md")))


def read_chapters(directory: Path) -> dict[str, str]:
    return {name: (directory / name).read_text(encoding="utf-8") for name in EXPECTED_CHAPTERS if (directory / name).exists()}


def heading_depths(text: str) -> tuple[int, ...]:
    return tuple(len(match.group(1)) for match in re.finditer(r"^(#{1,6})\s+", text, re.MULTILINE))


def fenced_code_count(text: str) -> int:
    return len(re.findall(r"^```", text, re.MULTILINE)) // 2


def command_tokens(text: str) -> set[str]:
    return set(re.findall(r"\b(?:TEST|SPEC|HARNESS)_[A-Za-z0-9]+\b", text))


def resolve_command_token(token: str) -> bool:
    name = f"{token}.md"
    search_roots = (ROOT / "slashCommands", ROOT / ".catdd" / "slashCommands")
    for root in search_roots:
        if not root.exists():
            continue
        if any(root.rglob(name)):
            return True
        if any(path.stem.startswith(token) for path in root.rglob("*.md")):
            return True
    return False


def require_renderer() -> Path:
    if not RENDERER.is_file():
        raise AssertionError(f"Required publication tool is missing: {RENDERER.relative_to(ROOT)}")
    return RENDERER


def load_renderer_module():
    require_renderer()
    return importlib.import_module("scripts.renderActionBooks")


def run_renderer(*args: str, env: dict[str, str] | None = None) -> subprocess.CompletedProcess[str]:
    script = require_renderer()
    return subprocess.run(
        [sys.executable, str(script), *args],
        cwd=ROOT,
        text=True,
        capture_output=True,
        check=False,
        env=env,
    )


def copy_chapters(source: Path, target: Path) -> tuple[Path, ...]:
    target.mkdir(parents=True, exist_ok=True)
    copied = []
    for name in EXPECTED_CHAPTERS:
        source_path = source / name
        if source_path.exists():
            target_path = target / name
            shutil.copyfile(source_path, target_path)
            copied.append(target_path)
    return tuple(copied)


def pdf_text(path: Path) -> str:
    reader = PdfReader(str(path))
    return "\n".join(page.extract_text() or "" for page in reader.pages)


def pdf_metadata(path: Path) -> str:
    reader = PdfReader(str(path))
    metadata = reader.metadata or {}
    return "\n".join(str(value) for value in metadata.values())


def pdf_page_sizes(path: Path) -> Iterable[tuple[float, float]]:
    reader = PdfReader(str(path))
    for page in reader.pages:
        box = page.mediabox
        yield float(box.width), float(box.height)
