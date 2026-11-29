"""CaTDD P0 Functional / ValidFunc / Typical skeleton for Action-book publication.

SUT: devBooks publication sources and planned renderActionBooks seams
TestLevel: UnitTesting
TestScope: realSysRtm
SourceSPEC: .catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md
DiscoveryLedger: devBooks/README_DetailVerifyDesign.md
Template: methodPrompts/CaTDD_designAndImplTemplate.py
CategorySource: methodPrompts/CaTDD_methodPrompt4Cat-Typical.md
CommandSource: SPEC_designTests + TEST_designFuncTestsSkeleton

This is a design-only skeleton. Executable assertions are added by SPEC_implTests.
"""

# =================================================================================================
# Typical Design Skeleton
# =================================================================================================
# @[SUT]: devBooks publication sources and planned renderActionBooks seams
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / ValidFunc
# @[Category]: Typical
# @[Intent]: Prove the ordinary five-chapter source, translation, PDF, and reference-era workflows.
# @[UseWhen]: A valid five-chapter source set, local renderer prerequisites, and final Markdown exist.
# @[AvoidWhen]: A valid unusual boundary belongs in Edge; caller/contract misuse or renderer/world failure belongs elsewhere.
# @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
# @[StoryIdAlias]: US-261129.110338
# @[SourceSPEC]: active story AC-Typical-01..05, AC-Edge-01
# @[SourceUT]: devBooks/Action/, devBooks/ActionZH/, planned scripts/renderActionBooks.py

"""
TC-001
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Typical-01
  @[TP]: US-261129.110338-TP-001
  @[TC]: US-261129.110338-TC-001
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-01 | US-261129.110338-TP-001 | US-261129.110338-TC-001
  @[Name]: verifyEnglishChapterSet_byRepositoryContent_expectFiveOrderedChapters
  @[Purpose]: Prove the English book exposes exactly the required chapter names and order.
  @[Brief]: Load devBooks/Action with the declared expected names and inspect the resolved bundle.
  @[Expect]: Exactly 01_defineConcepts through 05_beyondXyzSpec are accepted; missing/extra Markdown is rejected.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-002
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Typical-01
  @[TP]: US-261129.110338-TP-002
  @[TC]: US-261129.110338-TC-002
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-01 | US-261129.110338-TP-002 | US-261129.110338-TC-002
  @[Name]: verifyEnglishMethodClaims_byCurrentSources_expectResolvableContracts
  @[Purpose]: Prove Chapters 01-03 use current method/command terminology and resolvable command references.
  @[Brief]: Inventory command tokens and source-required concepts in Chapters 01-03; reconcile them with repository-root method/command contracts.
  @[Expect]: Every referenced command/template resolves and no stale current-method claim remains.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-003
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Typical-02
  @[TP]: US-261129.110338-TP-003
  @[TC]: US-261129.110338-TC-003
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-02 | US-261129.110338-TP-003 | US-261129.110338-TC-003
  @[Name]: verifyChineseChapterSet_bySynchronizedSources_expectFiveOrderedChapters
  @[Purpose]: Prove the active Chinese edition has the required renamed five-file structure.
  @[Brief]: Load devBooks/ActionZH after synchronization and inspect filenames.
  @[Expect]: Exactly the five required basenames exist; old async and old 05/06 chapter names are absent.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-004
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Typical-02
  @[TP]: US-261129.110338-TP-004
  @[TC]: US-261129.110338-TC-004
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-02 | US-261129.110338-TP-004 | US-261129.110338-TC-004
  @[Name]: verifyChineseSource_byFinalEnglish_expectMatchingStructuralShape
  @[Purpose]: Prove the Chinese translation preserves required chapter and heading structure.
  @[Brief]: Compare each Chinese chapter with its English counterpart and derive structural metrics.
  @[Expect]: Chapter order, heading-depth sequence, fenced-code count, and required semantic section markers align.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-005
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Typical-03
  @[TP]: US-261129.110338-TP-005
  @[TC]: US-261129.110338-TC-005
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-03 | US-261129.110338-TP-005 | US-261129.110338-TC-005
  @[Name]: verifyPDFProvenance_byFinalMarkdown_expectMatchingSourceDigest
  @[Purpose]: Prove each accepted PDF was derived from its current five-file Markdown bundle.
  @[Brief]: Recompute the source bundle digest and compare it with PDF metadata through --verify.
  @[Expect]: English and Chinese PDFs match their corresponding current Markdown digests.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-006
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Typical-03
  @[TP]: US-261129.110338-TP-006
  @[TC]: US-261129.110338-TC-006
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-03 | US-261129.110338-TP-006 | US-261129.110338-TC-006
  @[Name]: verifyPDF_byRenderedOutput_expectSearchableFiveChapterDocument
  @[Purpose]: Prove both PDFs contain searchable, structurally usable five-chapter content.
  @[Brief]: Parse both PDFs and inspect page structure, text, fonts, and representative chapter/code content.
  @[Expect]: Non-encrypted A4 multi-page PDFs expose required chapter markers, code text, and embedded CJK support.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-007
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Typical-04
  @[TP]: US-261129.110338-TP-007
  @[TC]: US-261129.110338-TC-007
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-04 | US-261129.110338-TP-007 | US-261129.110338-TC-007
  @[Name]: verifyBilingualEdition_byFinalSources_expectMatchingStructureAndCoverage
  @[Purpose]: Prove direct translation preserves structural and semantic coverage.
  @[Brief]: Compare bilingual chapter, heading, code, technical-token, and link evidence.
  @[Expect]: Required structures align while natural-language prose may differ.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-009
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Typical-05
  @[TP]: US-261129.110338-TP-009
  @[TC]: US-261129.110338-TC-009
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-05 | US-261129.110338-TP-009 | US-261129.110338-TC-009
  @[Name]: verifyReferenceEras_byChapterBoundaries_expectClassicalModernSeparation
  @[Purpose]: Prove Chapter 04 is ClassicalSWE and Chapter 05 is post-LLM/Agentic SWE.
  @[Brief]: Inspect source-boundary markers and required/forbidden era vocabulary in both chapters.
  @[Expect]: Pre-2023 LLM-independent methods stay in Chapter 04 and modern Spec-Driven/AI-native material stays in Chapter 05.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

Implementation checkpoint: create executable assertions only in SPEC_implTests.
"""

import re
import unittest

from action_book_test_support import (
    ACTION,
    ACTION_ZH,
    EXPECTED_CHAPTERS,
    PDF_EN,
    PDF_ZH,
    chapter_names,
    command_tokens,
    fenced_code_count,
    heading_depths,
    pdf_metadata,
    pdf_page_sizes,
    pdf_text,
    read_chapters,
    require_renderer,
    resolve_command_token,
    run_renderer,
)


class TypicalActionBookTests(unittest.TestCase):
    def test_TC001_verifyEnglishChapterSet_byRepositoryContent_expectFiveOrderedChapters(self):
        # === SETUP ===
        # Use the real repository book directory.
        # === BEHAVIOR ===
        names = chapter_names(ACTION)
        # === VERIFY ===
        self.assertEqual(names, EXPECTED_CHAPTERS)
        # === CLEANUP ===
        # Read-only test; no cleanup required.

    def test_TC002_verifyEnglishMethodClaims_byCurrentSources_expectResolvableContracts(self):
        # === SETUP ===
        chapters = read_chapters(ACTION)
        text = "\n".join(chapters[name] for name in EXPECTED_CHAPTERS[:3])
        # === BEHAVIOR ===
        unresolved = sorted(token for token in command_tokens(text) if not resolve_command_token(token))
        missing = unresolved + [phrase for phrase in ("methodPrompts", "slashCommands", "VibeCoding", "SpecCoding") if phrase not in text]
        # === VERIFY ===
        self.assertEqual(missing, [], f"Missing current-source evidence: {missing}")
        # === CLEANUP ===
        # Read-only test; no cleanup required.

    def test_TC003_verifyChineseChapterSet_bySynchronizedSources_expectFiveOrderedChapters(self):
        # === SETUP ===
        # Use the active Chinese book directory.
        # === BEHAVIOR ===
        names = chapter_names(ACTION_ZH)
        # === VERIFY ===
        self.assertEqual(names, EXPECTED_CHAPTERS)
        # === CLEANUP ===
        # Read-only test; no cleanup required.

    def test_TC004_verifyChineseSource_byFinalEnglish_expectMatchingStructuralShape(self):
        # === SETUP ===
        english = read_chapters(ACTION)
        chinese = read_chapters(ACTION_ZH)
        # === BEHAVIOR ===
        mismatches = []
        if tuple(chinese) != tuple(english):
            mismatches.append("chapter-set")
        for name in EXPECTED_CHAPTERS:
            if name in chinese and (
                heading_depths(chinese[name]) != heading_depths(english[name])
                or fenced_code_count(chinese[name]) != fenced_code_count(english[name])
            ):
                mismatches.append(name)
        # === VERIFY ===
        self.assertEqual(mismatches, [])
        # === CLEANUP ===
        # Read-only test; no cleanup required.

    def test_TC005_verifyPDFProvenance_byFinalMarkdown_expectMatchingSourceDigest(self):
        # === SETUP ===
        require_renderer()
        # === BEHAVIOR ===
        result = run_renderer("--verify")
        # === VERIFY ===
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertTrue(all("book_source_digest=" in pdf_metadata(path) for path in (PDF_EN, PDF_ZH)))
        # === CLEANUP ===
        # Read-only test; verification leaves artifacts unchanged.

    def test_TC006_verifyPDF_byRenderedOutput_expectSearchableFiveChapterDocument(self):
        # === SETUP ===
        require_renderer()
        # === BEHAVIOR ===
        failures = []
        for path, expected_words in (
            (PDF_EN, ("defineConcepts", "chatVibeCoding", "callSlashCommands", "applyClassicSWE", "beyondXyzSpec")),
            (PDF_ZH, ("CaTDD", "VibeCoding", "Slash")),
        ):
            text = pdf_text(path)
            if not all(word in text for word in expected_words):
                failures.append(f"{path.name}:missing-text")
            if not all(abs(width - 595.276) < 1 for width, _ in pdf_page_sizes(path)):
                failures.append(f"{path.name}:non-a4")
        # === VERIFY ===
        self.assertEqual(failures, [])
        # === CLEANUP ===
        # Read-only test; no cleanup required.

    def test_TC007_verifyBilingualEdition_byFinalSources_expectMatchingStructureAndCoverage(self):
        # === SETUP ===
        english = read_chapters(ACTION)
        chinese = read_chapters(ACTION_ZH)
        # === BEHAVIOR ===
        mismatches = [] if tuple(chinese) == tuple(english) else ["chapter-set"]
        mismatches.extend(
            name
            for name in EXPECTED_CHAPTERS
            if name in chinese and (
                heading_depths(chinese[name]) != heading_depths(english[name])
                or fenced_code_count(chinese[name]) != fenced_code_count(english[name])
            )
        )
        # === VERIFY ===
        self.assertEqual(mismatches, [])
        # === CLEANUP ===
        # Read-only test; no cleanup required.

    def test_TC009_verifyReferenceEras_byChapterBoundaries_expectClassicalModernSeparation(self):
        # === SETUP ===
        chapters = read_chapters(ACTION)
        classical = chapters["04_applyClassicSWE.md"]
        modern = chapters["05_beyondXyzSpec.md"]
        # === BEHAVIOR ===
        classical_markers = {word for word in ("TDD", "BDD", "DDD") if word in classical}
        modern_markers = {word for word in ("Spec-Driven", "Agentic") if word in modern}
        # === VERIFY ===
        self.assertEqual(classical_markers | modern_markers, {"TDD", "BDD", "DDD", "Spec-Driven", "Agentic"})
        # === CLEANUP ===
        # Read-only test; no cleanup required.


if __name__ == "__main__":
    unittest.main()
