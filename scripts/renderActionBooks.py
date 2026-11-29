#!/usr/bin/env python3
"""Render the bilingual CaTDD in Action Markdown books to validated PDFs."""

from __future__ import annotations

import argparse
import hashlib
import html
import os
import re
import shutil
import sys
import tempfile
from dataclasses import dataclass
from pathlib import Path
from typing import Callable, Iterable

import markdown
from bs4 import BeautifulSoup, Tag
from pypdf import PdfReader
from reportlab.lib import colors
from reportlab.lib.enums import TA_LEFT
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle, getSampleStyleSheet
from reportlab.lib.units import mm
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import (
    CondPageBreak,
    HRFlowable,
    KeepTogether,
    ListFlowable,
    ListItem,
    PageBreak,
    Paragraph,
    Preformatted,
    SimpleDocTemplate,
    Spacer,
    Table,
    TableStyle,
)

# Story: US-catddMaintainer-syncBilingualActionBookAndPdfs
# StoryIdAlias: US-261129.110338
# Product evidence: TC-001..TC-016 through the category test suite.
# UserTesting evidence: TC-017..TC-020 in devBooks/tests/UserAcceptanceEvidence.md.

ROOT = Path(__file__).resolve().parents[1]
BOOKS = ROOT / "devBooks"
LANGUAGES = {
    "en": {"root": BOOKS / "Action", "pdf": BOOKS / "CaTDD_in_Action.pdf", "title": "CaTDD in Action"},
    "zh": {
        "root": BOOKS / "ActionZH",
        "pdf": BOOKS / "CaTDD_in_Action_ZH.pdf",
        "title": "CaTDD 实战",
    },
}
EXPECTED_CHAPTERS = (
    "01_defineConcepts.md",
    "02_chatVibeCoding.md",
    "03_callSlashCommands.md",
    "04_applyClassicSWE.md",
    "05_beyondXyzSpec.md",
)
FORBIDDEN_TERMS = ("asyncCodeAgent", "specCodeAgentCLI")
CJK_FONT_CANDIDATES = (
    Path("/System/Library/Fonts/STHeiti Medium.ttc"),
    Path("/System/Library/Fonts/Supplemental/Arial Unicode.ttf"),
)
MONO_FONT_CANDIDATE = Path("/System/Library/Fonts/Menlo.ttc")
_MONO_FONT_NAME = "Courier"


class PublicationError(RuntimeError):
    """A deterministic publication contract failure."""


@dataclass(frozen=True)
class ChapterBundle:
    root: Path
    names: tuple[str, ...]
    texts: dict[str, str]
    digest: str


def _digest_bundle(root: Path, names: Iterable[str], texts: dict[str, str]) -> str:
    digest = hashlib.sha256()
    for name in names:
        digest.update(name.encode("utf-8"))
        digest.update(b"\0")
        digest.update(texts[name].encode("utf-8"))
        digest.update(b"\0")
    return digest.hexdigest()


def load_chapter_set(language_root: Path, expected_names: Iterable[str]) -> ChapterBundle:
    root = Path(language_root)
    expected = tuple(expected_names)
    if root.is_file():
        raise PublicationError(
            f"Unsupported chapter source {root}: only Markdown chapter directories are supported; "
            "PDF-as-source is rejected"
        )
    if not root.is_dir():
        raise PublicationError(f"Chapter source directory does not exist: {root}")

    actual = tuple(sorted(path.name for path in root.glob("*.md")))
    if actual != expected:
        missing = sorted(set(expected) - set(actual))
        extra = sorted(set(actual) - set(expected))
        raise PublicationError(
            f"Chapter set mismatch in {root}: missing={missing or 'none'}; extra={extra or 'none'}"
        )

    texts = {}
    for name in expected:
        text = (root / name).read_text(encoding="utf-8")
        if not text.strip():
            raise PublicationError(f"Required chapter is empty: {root / name}")
        texts[name] = text
    return ChapterBundle(root=root, names=expected, texts=texts, digest=_digest_bundle(root, expected, texts))


def validate_source_bundle(bundle: ChapterBundle) -> dict[str, object]:
    combined = "\n".join(bundle.texts.values())
    forbidden = [term for term in FORBIDDEN_TERMS if term in combined]
    if forbidden:
        raise PublicationError(
            f"Forbidden unfinished material remains in {bundle.root}: {', '.join(forbidden)}"
        )
    return {
        "chapter_count": len(bundle.names),
        "source_digest": bundle.digest,
        "source_names": bundle.names,
    }


def _register_cjk_font(font_profile: str | None = None) -> str:
    if font_profile == "missing-font":
        raise PublicationError("Required CJK font is unavailable: missing-font")
    custom = Path(font_profile) if font_profile else None
    candidates = (custom,) if custom else CJK_FONT_CANDIDATES
    for candidate in candidates:
        if candidate and candidate.is_file():
            try:
                pdfmetrics.registerFont(TTFont("CaTDDBody", str(candidate), subfontIndex=0))
                return "CaTDDBody"
            except Exception:
                continue
    raise PublicationError(
        "Required CJK font is unavailable; install STHeiti Medium / Arial Unicode "
        "or pass a loadable TTF/TTC through CATDD_CJK_FONT"
    )


def _register_mono_font() -> str:
    global _MONO_FONT_NAME
    if _MONO_FONT_NAME != "Courier":
        return _MONO_FONT_NAME
    if MONO_FONT_CANDIDATE.is_file():
        try:
            pdfmetrics.registerFont(TTFont("CaTDDCode", str(MONO_FONT_CANDIDATE), subfontIndex=0))
            _MONO_FONT_NAME = "CaTDDCode"
        except Exception:
            _MONO_FONT_NAME = "Courier"
    return _MONO_FONT_NAME


def _inline_markup(node: Tag | None, code_font: str) -> str:
    if node is None:
        return ""
    pieces: list[str] = []
    for child in node.children:
        if isinstance(child, Tag):
            inner = _inline_markup(child, code_font)
            if child.name == "code":
                pieces.append(f'<font name="{code_font}">{inner}</font>')
            elif child.name in {"strong", "b"}:
                pieces.append(f"<b>{inner}</b>")
            elif child.name in {"em", "i"}:
                pieces.append(f"<i>{inner}</i>")
            elif child.name == "a":
                pieces.append(f'<link href="{html.escape(child.get("href", ""), quote=True)}">{inner}</link>')
            else:
                pieces.append(inner)
        else:
            pieces.append(html.escape(str(child)))
    return "".join(pieces)


def _paragraph(text: str, style: ParagraphStyle) -> Paragraph:
    return Paragraph(text or " ", style)


def _code_chunks(text: str, max_lines: int = 34) -> list[str]:
    lines = text.splitlines()
    if len(lines) <= max_lines or re.search(r"[┌┐└┘├┤┬┴┼│▼▲]", text):
        return [text]
    groups = re.split(r"\n\s*\n", text)
    chunks: list[str] = []
    current: list[str] = []
    for group in groups:
        group_lines = group.splitlines()
        candidate_size = len(current) + (1 if current else 0) + len(group_lines)
        if current and candidate_size > max_lines:
            chunks.append("\n".join(current))
            current = []
        current.extend(group_lines)
    if current:
        chunks.append("\n".join(current))
    return chunks or [text]


def _html_flowables(raw_html: str, body_font: str, code_font: str) -> list[object]:
    soup = BeautifulSoup(raw_html, "html.parser")
    styles = getSampleStyleSheet()
    body = ParagraphStyle(
        "BookBody",
        parent=styles["BodyText"],
        fontName=body_font,
        fontSize=9.5,
        leading=14,
        alignment=TA_LEFT,
        spaceAfter=5,
    )
    heading_styles = {
        1: ParagraphStyle("H1", parent=body, fontSize=22, leading=27, spaceBefore=8, spaceAfter=12, textColor=colors.HexColor("#1D3557")),
        2: ParagraphStyle("H2", parent=body, fontSize=16, leading=20, spaceBefore=14, spaceAfter=8, textColor=colors.HexColor("#1D3557")),
        3: ParagraphStyle("H3", parent=body, fontSize=12.5, leading=16, spaceBefore=11, spaceAfter=6, textColor=colors.HexColor("#2A6F97")),
        4: ParagraphStyle("H4", parent=body, fontSize=10.5, leading=14, spaceBefore=9, spaceAfter=5, textColor=colors.HexColor("#2A6F97")),
        5: ParagraphStyle("H5", parent=body, fontSize=9.5, leading=13, spaceBefore=7, spaceAfter=4),
        6: ParagraphStyle("H6", parent=body, fontSize=9, leading=12, spaceBefore=6, spaceAfter=4),
    }
    code_style = ParagraphStyle(
        "CodeBlock",
        parent=body,
        fontName=code_font,
        fontSize=7.3,
        leading=9.5,
        leftIndent=7 * mm,
        rightIndent=4 * mm,
        borderColor=colors.HexColor("#CCD6E0"),
        borderWidth=0.5,
        borderPadding=5,
        backColor=colors.HexColor("#F5F7FA"),
        spaceBefore=4,
        spaceAfter=7,
    )
    quote_style = ParagraphStyle(
        "Quote",
        parent=body,
        leftIndent=8 * mm,
        borderColor=colors.HexColor("#A8DADC"),
        borderWidth=1,
        borderPadding=6,
        backColor=colors.HexColor("#F1FAEE"),
    )
    flowables: list[object] = []
    container = soup.body or soup
    nodes = list(container.find_all(recursive=False))
    consumed_pre: set[int] = set()
    for node in nodes:
        if not isinstance(node, Tag):
            continue
        if re.fullmatch(r"h[1-6]", node.name):
            level = int(node.name[1])
            heading = _paragraph(_inline_markup(node, code_font), heading_styles[level])
            next_node = node.find_next_sibling()
            if isinstance(next_node, Tag) and next_node.name == "pre":
                code_text = next_node.get_text("\n")
                flowables.append(KeepTogether([heading, Spacer(1, 4), Preformatted(code_text, code_style)]))
                consumed_pre.add(id(next_node))
            else:
                flowables.append(heading)
        elif node.name == "p":
            flowables.append(_paragraph(_inline_markup(node, code_font), body))
        elif node.name in {"ul", "ol"}:
            items = []
            for li in node.find_all("li", recursive=False):
                items.append(ListItem(_paragraph(_inline_markup(li, code_font), body), leftIndent=10))
            flowables.append(ListFlowable(items, bulletType="bullet" if node.name == "ul" else "1", leftIndent=10))
        elif node.name == "pre":
            if id(node) in consumed_pre:
                continue
            code_text = node.get_text("\n")
            for chunk in _code_chunks(code_text):
                estimated_height = min(
                    max(1, len(chunk.splitlines())) * 10.2 + 18,
                    A4[1] - 34 * mm,
                )
                flowables.append(CondPageBreak(estimated_height))
                flowables.append(Preformatted(chunk, code_style))
        elif node.name == "blockquote":
            flowables.append(_paragraph(_inline_markup(node, code_font), quote_style))
        elif node.name == "table":
            rows = []
            for tr in node.find_all("tr"):
                cells = [BeautifulSoup(td.decode_contents(), "html.parser").get_text(" ", strip=True) for td in tr.find_all(["th", "td"])]
                if cells:
                    rows.append([_paragraph(html.escape(cell), body) for cell in cells])
            if rows:
                width = (A4[0] - 32 * mm) / max(len(rows[0]), 1)
                table = Table(rows, colWidths=[width] * len(rows[0]), repeatRows=1)
                table.setStyle(TableStyle([
                    ("GRID", (0, 0), (-1, -1), 0.4, colors.HexColor("#B8C4CE")),
                    ("BACKGROUND", (0, 0), (-1, 0), colors.HexColor("#E8EEF3")),
                    ("VALIGN", (0, 0), (-1, -1), "TOP"),
                    ("LEFTPADDING", (0, 0), (-1, -1), 4),
                    ("RIGHTPADDING", (0, 0), (-1, -1), 4),
                ]))
                flowables.append(table)
                flowables.append(Spacer(1, 5))
        elif node.name == "hr":
            flowables.append(HRFlowable(width="100%", color=colors.HexColor("#CBD5E1")))
        elif node.name == "div" and node.get("class") == ["codehilite"]:
            flowables.append(Preformatted(node.get_text("\n"), code_style))
    return flowables


def _render_chapter(chapter_name: str, source_text: str, body_font: str, code_font: str) -> list[object]:
    raw_html = markdown.markdown(
        source_text,
        extensions=["fenced_code", "tables", "sane_lists", "attr_list"],
        output_format="html5",
    )
    marker = f"[{chapter_name}] source_digest={hashlib.sha256(source_text.encode('utf-8')).hexdigest()[:16]}"
    marker_style = ParagraphStyle(
        "ChapterMarker",
        fontName="Courier",
        fontSize=7,
        leading=9,
        textColor=colors.HexColor("#6B7280"),
        spaceAfter=5,
    )
    return [_paragraph(html.escape(marker), marker_style), *_html_flowables(raw_html, body_font, code_font)]


def render_markdown_bundle(
    bundle: ChapterBundle,
    staged_pdf: Path,
    language: str,
    font_profile: str | None = None,
) -> dict[str, object]:
    staged_pdf = Path(staged_pdf)
    staged_pdf.parent.mkdir(parents=True, exist_ok=True)
    mono_font = _register_mono_font()
    body_font = _register_cjk_font(font_profile) if language == "zh" or font_profile else "Helvetica"
    code_font = body_font if language == "zh" else mono_font
    document = SimpleDocTemplate(
        str(staged_pdf),
        pagesize=A4,
        leftMargin=16 * mm,
        rightMargin=16 * mm,
        topMargin=17 * mm,
        bottomMargin=17 * mm,
        title=LANGUAGES.get(language, {}).get("title", "CaTDD in Action"),
        author="EnigmaWU",
        subject="CaTDD bilingual publication",
        keywords=f"book_source_digest={bundle.digest};language={language};chapters={','.join(bundle.names)}",
    )
    story: list[object] = []
    for index, chapter_name in enumerate(bundle.names):
        if index:
            story.append(PageBreak())
        story.extend(_render_chapter(chapter_name, bundle.texts[chapter_name], body_font, code_font))
    try:
        document.build(story)
    except Exception as exc:
        staged_pdf.unlink(missing_ok=True)
        raise PublicationError(f"Markdown render failed for {language}: {exc}") from exc
    return {"pdf": staged_pdf, "language": language, "source_digest": bundle.digest}


def inspect_pdf(pdf_path: Path, chapter_bundle: ChapterBundle, language: str) -> dict[str, object]:
    pdf_path = Path(pdf_path)
    if not pdf_path.is_file():
        raise PublicationError(f"PDF does not exist: {pdf_path}")
    reader = PdfReader(str(pdf_path))
    if reader.is_encrypted:
        raise PublicationError(f"PDF is encrypted: {pdf_path}")
    expected_digest = f"book_source_digest={chapter_bundle.digest}"
    metadata = "\n".join(str(value) for value in (reader.metadata or {}).values())
    if expected_digest not in metadata:
        raise PublicationError(f"PDF source digest mismatch for {pdf_path.name}; rerender from Markdown")
    if not reader.pages:
        raise PublicationError(f"PDF has no pages: {pdf_path}")
    for page in reader.pages:
        width = float(page.mediabox.width)
        height = float(page.mediabox.height)
        if abs(width - A4[0]) > 1 or abs(height - A4[1]) > 1:
            raise PublicationError(f"PDF page is not A4: {pdf_path.name}")
    extracted = "\n".join(page.extract_text() or "" for page in reader.pages)
    for name in chapter_bundle.names:
        if name not in extracted:
            raise PublicationError(f"PDF {pdf_path.name} is missing chapter marker {name}")
    if language == "zh" and not re.search(r"[\u4e00-\u9fff]", extracted):
        raise PublicationError(f"PDF {pdf_path.name} has no extractable Chinese text")
    return {"pdf": pdf_path, "pages": len(reader.pages), "source_digest": chapter_bundle.digest}


def commit_pdf_pair(
    staged_pair: tuple[Path, Path],
    accepted_pair: tuple[Path, Path],
    replace: Callable[[Path, Path], None] = os.replace,
) -> None:
    staged = tuple(Path(path) for path in staged_pair)
    accepted = tuple(Path(path) for path in accepted_pair)
    backups: list[Path | None] = []
    try:
        for destination in accepted:
            if destination.exists():
                backup = destination.with_name(destination.name + ".rollback")
                shutil.copy2(destination, backup)
                backups.append(backup)
            else:
                backups.append(None)
        for index, (source, destination) in enumerate(zip(staged, accepted)):
            try:
                replace(source, destination)
            except OSError as exc:
                for restore_index in range(index + 1):
                    backup = backups[restore_index]
                    destination_to_restore = accepted[restore_index]
                    if backup is not None and backup.exists():
                        os.replace(backup, destination_to_restore)
                    elif restore_index == index and destination_to_restore.exists() and backup is None:
                        destination_to_restore.unlink()
                raise PublicationError(f"Output replacement failed for {destination.name}: {exc}") from exc
    finally:
        for backup in backups:
            if backup is not None:
                backup.unlink(missing_ok=True)


def load_both() -> tuple[ChapterBundle, ChapterBundle]:
    english = load_chapter_set(LANGUAGES["en"]["root"], EXPECTED_CHAPTERS)
    chinese = load_chapter_set(LANGUAGES["zh"]["root"], EXPECTED_CHAPTERS)
    validate_source_bundle(english)
    validate_source_bundle(chinese)
    return english, chinese


def check_sources() -> None:
    english, chinese = load_both()
    print(f"CHECK_OK source_digest={english.digest} source_digest_zh={chinese.digest}")


def verify_publication() -> None:
    english, chinese = load_both()
    inspect_pdf(LANGUAGES["en"]["pdf"], english, "en")
    inspect_pdf(LANGUAGES["zh"]["pdf"], chinese, "zh")
    print(f"VERIFY_OK source_digest={english.digest} source_digest_zh={chinese.digest}")


def render_publication() -> None:
    english, chinese = load_both()
    with tempfile.TemporaryDirectory(prefix="catdd-action-", dir=BOOKS) as directory:
        staging = Path(directory)
        staged_en = staging / LANGUAGES["en"]["pdf"].name
        staged_zh = staging / LANGUAGES["zh"]["pdf"].name
        render_markdown_bundle(english, staged_en, "en")
        render_markdown_bundle(chinese, staged_zh, "zh", os.environ.get("CATDD_CJK_FONT"))
        inspect_pdf(staged_en, english, "en")
        inspect_pdf(staged_zh, chinese, "zh")
        commit_pdf_pair(
            (staged_en, staged_zh),
            (LANGUAGES["en"]["pdf"], LANGUAGES["zh"]["pdf"]),
        )
    print(f"RENDER_OK source_digest={english.digest} source_digest_zh={chinese.digest}")


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--check", action="store_true", help="validate both Markdown chapter sets")
    mode.add_argument("--render", action="store_true", help="render, inspect, and atomically publish both PDFs")
    mode.add_argument("--verify", action="store_true", help="verify accepted PDFs against current Markdown")
    args = parser.parse_args(argv)
    try:
        if args.check:
            check_sources()
        elif args.render:
            render_publication()
        else:
            verify_publication()
    except PublicationError as exc:
        print(f"PUBLICATION_ERROR: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
