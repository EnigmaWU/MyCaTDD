"""CaTDD UserTesting acceptance skeleton for Action-book publication.

SUT: final bilingual Markdown and PDF publication artifacts
TestLevel: UserTesting
TestScope: realSysRtm
SourceSPEC: .catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md
PromotionDesign: devBooks/README_ArchVerifyDesign.md
DiscoveryLedger: devBooks/README_DetailVerifyDesign.md
CommandSource: SPEC_designTests

This file defines manual acceptance TCs. Executable evidence capture is added in
SPEC_implTests, and the human inspection record remains in the active story TASKs.
"""

import unittest
from pathlib import Path


EVIDENCE = Path(__file__).with_name("UserAcceptanceEvidence.md")


class UserAcceptanceActionBookTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        if not EVIDENCE.exists():
            cls.evidence = ""
        else:
            cls.evidence = EVIDENCE.read_text(encoding="utf-8")

    def assert_acceptance(self, tc_id: str):
        self.assertRegex(
            self.evidence,
            rf"(?ms)^- {tc_id}: PASS\b(?:(?!^- TC-).)*",
            f"Missing completed user acceptance evidence for {tc_id}",
        )

    def test_TC017_verifyChapterClaims_byCurrentMethodSources_expectAccurateCurrentTeaching(self):
        # === SETUP ===
        # Manual evidence is loaded by setUpClass.
        # === BEHAVIOR ===
        self.assert_acceptance("TC-017")
        # === VERIFY ===
        # The acceptance record above is the observable manual oracle.
        # === CLEANUP ===
        # Read-only test; no cleanup required.

    def test_TC018_verifyReferenceEras_byDeclaredCorpus_expectHonestSourcePlacement(self):
        # === SETUP ===
        # Manual evidence is loaded by setUpClass.
        # === BEHAVIOR ===
        self.assert_acceptance("TC-018")
        # === VERIFY ===
        # The acceptance record above is the observable manual oracle.
        # === CLEANUP ===
        # Read-only test; no cleanup required.

    def test_TC019_verifyChineseTranslation_bySideBySideReview_expectIdiomaticSemanticFidelity(self):
        # === SETUP ===
        # Manual evidence is loaded by setUpClass.
        # === BEHAVIOR ===
        self.assert_acceptance("TC-019")
        # === VERIFY ===
        # The acceptance record above is the observable manual oracle.
        # === CLEANUP ===
        # Read-only test; no cleanup required.

    def test_TC020_verifyFinalPDFs_byPageWalkthrough_expectReadableCompleteOutput(self):
        # === SETUP ===
        # Manual evidence is loaded by setUpClass.
        # === BEHAVIOR ===
        self.assert_acceptance("TC-020")
        # === VERIFY ===
        # The acceptance record above is the observable manual oracle.
        # === CLEANUP ===
        # Read-only test; no cleanup required.


if __name__ == "__main__":
    unittest.main()

# =================================================================================================
# UserTesting Manual Acceptance Skeleton
# =================================================================================================
# @[SUT]: final bilingual Markdown and PDF publication artifacts
# @[TestLevel]: UserTesting
# @[TestScope]: realSysRtm
# @[Class]: User acceptance walkthrough
# @[Category]: Editorial and rendered-output inspection
# @[Intent]: Prove source accuracy, reference-era judgment, translation quality, and PDF usability.
# @[UseWhen]: Automated structural checks are GREEN and final publication candidates exist.
# @[AvoidWhen]: A source or product decision remains unresolved.
# @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
# @[StoryIdAlias]: US-261129.110338

"""
TC-017
  @[AC]: US-261129.110338-AC-Typical-01
  @[TP]: US-261129.110338-TP-017
  @[TC]: US-261129.110338-TC-017
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-01 | US-261129.110338-TP-017 | US-261129.110338-TC-017
  @[Name]: verifyChapterClaims_byCurrentMethodSources_expectAccurateCurrentTeaching
  @[Procedure]: Review representative Chapter 01-03 claims and command families against repository-root methodPrompts/ and slashCommands/.
  @[Expect]: Claims, lifecycle stages, and terminology agree with the checked-out current sources.
  @[Evidence]: UA-01 record with reviewed paths, corrections, reviewer, and date.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-018
  @[AC]: US-261129.110338-AC-Typical-05
  @[TP]: US-261129.110338-TP-018
  @[TC]: US-261129.110338-TC-018
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-05 | US-261129.110338-TP-018 | US-261129.110338-TC-018
  @[Name]: verifyReferenceEras_byDeclaredCorpus_expectHonestSourcePlacement
  @[Procedure]: Review Chapter 04 classical and Chapter 05 modern claims against the declared reference sets.
  @[Expect]: Claims are relevant, honestly placed, and supported; no citation quota is imposed.
  @[Evidence]: UA-02 source-to-claim notes and reviewer/date.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-019
  @[AC]: US-261129.110338-AC-Edge-01
  @[TP]: US-261129.110338-TP-019
  @[TC]: US-261129.110338-TC-019
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Edge-01 | US-261129.110338-TP-019 | US-261129.110338-TC-019
  @[Name]: verifyChineseTranslation_bySideBySideReview_expectIdiomaticSemanticFidelity
  @[Procedure]: Read English and Chinese sections side by side.
  @[Expect]: Chinese is accurate and idiomatic with no structural or technical drift.
  @[Evidence]: UA-03 review record with corrections and reviewer/date.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-020
  @[AC]: US-261129.110338-AC-Typical-03
  @[TP]: US-261129.110338-TP-020
  @[TC]: US-261129.110338-TC-020
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-03 | US-261129.110338-TP-020 | US-261129.110338-TC-020
  @[Name]: verifyFinalPDFs_byPageWalkthrough_expectReadableCompleteOutput
  @[Procedure]: Open both PDFs from page 1 to final page in the declared local viewer.
  @[Expect]: Text, CJK glyphs, code blocks, links, headings, and pagination are readable without clipping.
  @[Evidence]: UA-04 page-walkthrough record and reviewer/date.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED
"""
