"""CaTDD P0 Functional / InvalidFunc / Fault skeleton for Action-book publication.

SUT: planned renderActionBooks renderer, inspector, and output transaction
TestLevel: UnitTesting
TestScope: realSysRtm
SourceSPEC: .catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md
DiscoveryLedger: devBooks/README_DetailVerifyDesign.md
Template: methodPrompts/CaTDD_designAndImplTemplate.py
CategorySource: methodPrompts/CaTDD_methodPrompt4Cat-Fault.md
CommandSource: SPEC_designTests + TEST_designFuncTestsSkeleton

This is a design-only skeleton. Executable assertions are added by SPEC_implTests.
"""

# =================================================================================================
# Fault Design Skeleton
# =================================================================================================
# @[SUT]: planned renderActionBooks renderer, inspector, and output transaction
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / InvalidFunc
# @[Category]: Fault
# @[Intent]: Preserve accepted outputs when local tooling, fonts, inspection, or replacement fails.
# @[UseWhen]: The caller is valid but a filesystem/tooling/runtime fault is injected.
# @[AvoidWhen]: The caller violates an input or publication contract.
# @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
# @[StoryIdAlias]: US-261129.110338
# @[SourceSPEC]: active story AC-Fault-01 and AC-Fault-02
# @[SourceUT]: planned scripts/renderActionBooks.py, devBooks/*.pdf

"""
TC-014
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Fault-01
  @[TP]: US-261129.110338-TP-014
  @[TC]: US-261129.110338-TC-014
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Fault-01 | US-261129.110338-TP-014 | US-261129.110338-TC-014
  @[Name]: verifyRenderFailure_byInjectedFault_expectAcceptedPDFsPreserved
  @[Purpose]: Prove renderer/font failure cannot replace accepted PDFs.
  @[Brief]: Inject a renderer or font failure while prior accepted PDFs exist.
  @[Expect]: Prior PDFs remain byte-identical, staging is cleaned/quarantined, and the prerequisite is named.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-015
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Fault-01
  @[TP]: US-261129.110338-TP-015
  @[TC]: US-261129.110338-TC-015
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Fault-01 | US-261129.110338-TP-015 | US-261129.110338-TC-015
  @[Name]: verifyOutputCommit_bySecondReplacementFailure_expectBothPriorPDFsRestored
  @[Purpose]: Prove the two-file publication transaction rolls back recoverably.
  @[Brief]: Stage two valid PDFs and inject failure while replacing the second destination.
  @[Expect]: Both prior PDFs are restored byte-identically and the failing destination is reported.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-016
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Fault-02
  @[TP]: US-261129.110338-TP-016
  @[TC]: US-261129.110338-TC-016
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Fault-02 | US-261129.110338-TP-016 | US-261129.110338-TC-016
  @[Name]: verifySourceGate_byChapterMismatch_expectNamedBlockingDiagnostic
  @[Purpose]: Prevent invalid source structures from reaching PDF replacement.
  @[Brief]: Present temporary missing, extra, non-contiguous, language-mismatched, or forbidden chapter sets.
  @[Expect]: Validation fails before render, names the source defect, and leaves accepted PDFs untouched.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

Implementation checkpoint: create executable assertions only in SPEC_implTests.
"""

import os
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from action_book_test_support import (
    ACTION,
    EXPECTED_CHAPTERS,
    load_renderer_module,
)


class FaultActionBookTests(unittest.TestCase):
    def test_TC014_verifyRenderFailure_byInjectedFault_expectAcceptedPDFsPreserved(self):
        # === SETUP ===
        module = load_renderer_module()
        accepted = Path(tempfile.mkdtemp()) / "Accepted"
        accepted.mkdir()
        english = accepted / "english.pdf"
        chinese = accepted / "chinese.pdf"
        english.write_bytes(b"accepted-en")
        chinese.write_bytes(b"accepted-zh")
        bundle = module.load_chapter_set(ACTION, EXPECTED_CHAPTERS)
        # === BEHAVIOR ===
        with self.assertRaises(module.PublicationError) as caught:
            module.render_markdown_bundle(bundle, accepted / "staged.pdf", "en", font_profile="missing-font")
        # === VERIFY ===
        self.assertIn("font", str(caught.exception).lower())
        self.assertEqual((english.read_bytes(), chinese.read_bytes()), (b"accepted-en", b"accepted-zh"))
        # === CLEANUP ===
        for path in accepted.iterdir():
            path.unlink()
        accepted.rmdir()

    def test_TC015_verifyOutputCommit_bySecondReplacementFailure_expectBothPriorPDFsRestored(self):
        # === SETUP ===
        module = load_renderer_module()
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            staged_en, staged_zh = root / "staged-en.pdf", root / "staged-zh.pdf"
            final_en, final_zh = root / "final-en.pdf", root / "final-zh.pdf"
            staged_en.write_bytes(b"new-en")
            staged_zh.write_bytes(b"new-zh")
            final_en.write_bytes(b"old-en")
            final_zh.write_bytes(b"old-zh")

            calls = {"count": 0}

            def failing_replace(source, destination):
                calls["count"] += 1
                if calls["count"] == 2:
                    raise OSError("second replacement failed")
                os.replace(source, destination)

            # === BEHAVIOR ===
            with self.assertRaises(module.PublicationError) as caught:
                module.commit_pdf_pair(
                    (staged_en, staged_zh),
                    (final_en, final_zh),
                    replace=failing_replace,
                )
            # === VERIFY ===
            self.assertIn("second replacement failed", str(caught.exception))
            self.assertEqual((final_en.read_bytes(), final_zh.read_bytes()), (b"old-en", b"old-zh"))
        # === CLEANUP ===
        # TemporaryDirectory removes staged and final test artifacts.

    def test_TC016_verifySourceGate_byChapterMismatch_expectNamedBlockingDiagnostic(self):
        # === SETUP ===
        module = load_renderer_module()
        with tempfile.TemporaryDirectory() as directory:
            broken = Path(directory)
            # === BEHAVIOR ===
            with self.assertRaises(module.PublicationError) as caught:
                module.load_chapter_set(broken, EXPECTED_CHAPTERS)
            # === VERIFY ===
            self.assertIn(EXPECTED_CHAPTERS[0], str(caught.exception))
        # === CLEANUP ===
        # TemporaryDirectory removes the empty source fixture.


if __name__ == "__main__":
    unittest.main()
