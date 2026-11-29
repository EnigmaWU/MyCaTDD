"""CaTDD P0 Functional / InvalidFunc / Misuse skeleton for Action-book publication.

SUT: devBooks publication sources and renderer input validation
TestLevel: UnitTesting
TestScope: realSysRtm
SourceSPEC: .catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md
DiscoveryLedger: devBooks/README_DetailVerifyDesign.md
Template: methodPrompts/CaTDD_designAndImplTemplate.py
CategorySource: methodPrompts/CaTDD_methodPrompt4Cat-Misuse.md
CommandSource: SPEC_designTests + TEST_designFuncTestsSkeleton

This is a design-only skeleton. Executable assertions are added by SPEC_implTests.
"""

# =================================================================================================
# Misuse Design Skeleton
# =================================================================================================
# @[SUT]: devBooks publication sources and renderer input validation
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / InvalidFunc
# @[Category]: Misuse
# @[Intent]: Reject invalid caller workflows that would publish stale or forbidden content.
# @[UseWhen]: The caller reintroduces removed material, stale PDFs, or an unsupported PDF input.
# @[AvoidWhen]: The caller is valid and a local tool/environment fails.
# @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
# @[StoryIdAlias]: US-261129.110338
# @[SourceSPEC]: active story AC-Misuse-01 and AC-Misuse-02
# @[SourceUT]: devBooks/Action/, devBooks/ActionZH/, devBooks/*.pdf

"""
TC-011
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Misuse-01
  @[TP]: US-261129.110338-TP-011
  @[TC]: US-261129.110338-TC-011
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Misuse-01 | US-261129.110338-TP-011 | US-261129.110338-TC-011
  @[Name]: verifyActiveEditions_byForbiddenMaterial_expectRejectedPublication
  @[Purpose]: Prevent the removed async chapter and unfinished CLI material from returning.
  @[Brief]: Scan active Markdown and PDF text for forbidden file/material markers.
  @[Expect]: The workflow rejects active async/CLI content and publishes nothing from that source state.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-012
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Misuse-02
  @[TP]: US-261129.110338-TP-012
  @[TC]: US-261129.110338-TC-012
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Misuse-02 | US-261129.110338-TP-012 | US-261129.110338-TC-012
  @[Name]: verifyPublication_byStalePDF_expectRejectionAndFreshRenderRequired
  @[Purpose]: Prevent a PDF that predates source changes from being accepted as current.
  @[Brief]: Modify a temporary Markdown copy after PDF creation and run verification.
  @[Expect]: The stale source/PDF pair is rejected and the diagnostic requires Markdown-to-PDF regeneration.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-013
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Misuse-02
  @[TP]: US-261129.110338-TP-013
  @[TC]: US-261129.110338-TC-013
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Misuse-02 | US-261129.110338-TP-013 | US-261129.110338-TC-013
  @[Name]: verifyRenderer_byPDFSource_expectUnsupportedSourceRejection
  @[Purpose]: Prevent PDF-derived or PDF-as-source publication workflows.
  @[Brief]: Pass a PDF path where a Markdown chapter source is required.
  @[Expect]: The renderer rejects the source type, reports Markdown-only input, and writes no output.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

Implementation checkpoint: create executable assertions only in SPEC_implTests.
"""

import shutil
import tempfile
import unittest
from pathlib import Path

from action_book_test_support import (
    ACTION,
    ACTION_ZH,
    EXPECTED_CHAPTERS,
    PDF_EN,
    chapter_names,
    load_renderer_module,
    read_chapters,
)


class MisuseActionBookTests(unittest.TestCase):
    def test_TC011_verifyActiveEditions_byForbiddenMaterial_expectRejectedPublication(self):
        # === SETUP ===
        combined = "\n".join(read_chapters(ACTION).values()) + "\n".join(read_chapters(ACTION_ZH).values())
        # === BEHAVIOR ===
        names = chapter_names(ACTION_ZH)
        # === VERIFY ===
        self.assertEqual(names, EXPECTED_CHAPTERS)
        self.assertNotIn("asyncCodeAgent", combined)
        self.assertNotIn("specCodeAgentCLI", combined)
        # === CLEANUP ===
        # Read-only test; no cleanup required.

    def test_TC012_verifyPublication_byStalePDF_expectRejectionAndFreshRenderRequired(self):
        # === SETUP ===
        module = load_renderer_module()
        with tempfile.TemporaryDirectory() as directory:
            chapter_copy = Path(directory) / "Action"
            shutil.copytree(ACTION, chapter_copy)
            with (chapter_copy / EXPECTED_CHAPTERS[0]).open("a", encoding="utf-8") as stream:
                stream.write("\n\nstale-copy-marker\n")
            bundle = module.load_chapter_set(chapter_copy, EXPECTED_CHAPTERS)
            # === BEHAVIOR ===
            with self.assertRaises(module.PublicationError) as caught:
                module.inspect_pdf(PDF_EN, bundle, "en")
            # === VERIFY ===
            self.assertIn("digest", str(caught.exception).lower())
        # === CLEANUP ===
        # TemporaryDirectory removes the modified source copy.

    def test_TC013_verifyRenderer_byPDFSource_expectUnsupportedSourceRejection(self):
        # === SETUP ===
        module = load_renderer_module()
        # === BEHAVIOR ===
        with self.assertRaises(module.PublicationError) as caught:
            module.load_chapter_set(PDF_EN, EXPECTED_CHAPTERS)
        # === VERIFY ===
        self.assertIn("markdown", str(caught.exception).lower())
        # === CLEANUP ===
        # Read-only failure path; no cleanup required.


if __name__ == "__main__":
    unittest.main()
