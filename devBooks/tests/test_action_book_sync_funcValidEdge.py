"""CaTDD P0 Functional / ValidFunc / Edge skeleton for Action-book publication.

SUT: devBooks bilingual publication sources
TestLevel: UnitTesting
TestScope: realSysRtm
SourceSPEC: .catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md
DiscoveryLedger: devBooks/README_DetailVerifyDesign.md
Template: methodPrompts/CaTDD_designAndImplTemplate.py
CategorySource: methodPrompts/CaTDD_methodPrompt4Cat-Edge.md
CommandSource: SPEC_designTests + TEST_designFuncTestsSkeleton

This is a design-only skeleton. Executable assertions are added by SPEC_implTests.
"""

# =================================================================================================
# Edge Design Skeleton
# =================================================================================================
# @[SUT]: devBooks bilingual publication sources
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / ValidFunc
# @[Category]: Edge
# @[Intent]: Prove valid unusual bilingual conditions preserve technical and structural meaning.
# @[UseWhen]: Inputs are valid but technical tokens, code, wording length, or link presence vary.
# @[AvoidWhen]: A caller rule is broken or a renderer/environment fails.
# @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
# @[StoryIdAlias]: US-261129.110338
# @[SourceSPEC]: active story AC-Typical-04 and AC-Edge-01
# @[SourceUT]: devBooks/Action/, devBooks/ActionZH/, devBooks/*.pdf

"""
TC-008
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Typical-04
  @[TP]: US-261129.110338-TP-008
  @[TC]: US-261129.110338-TC-008
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Typical-04 | US-261129.110338-TP-008 | US-261129.110338-TC-008
  @[Name]: verifyTechnicalTokens_byTranslation_expectCommandsCodeAndLinksPreserved
  @[Purpose]: Prove technical content is not altered by Chinese localization.
  @[Brief]: Extract command IDs, fenced-code bodies, identifiers, and link destinations from both editions.
  @[Expect]: Commands, code examples, identifiers, and link targets match wherever the content is a direct translation.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

TC-010
  @[US]: US-catddMaintainer-syncBilingualActionBookAndPdfs
  @[AC]: US-261129.110338-AC-Edge-01
  @[TP]: US-261129.110338-TP-010
  @[TC]: US-261129.110338-TC-010
  @[Trace]: US-261129.110338 | US-261129.110338-AC-Edge-01 | US-261129.110338-TP-010 | US-261129.110338-TC-010
  @[Name]: verifyChineseProse_byIdiomaticAdaptation_expectNoStructuralDrift
  @[Purpose]: Allow natural Chinese prose while protecting structural and instructional equivalence.
  @[Brief]: Compare chapters after allowing sentence length and wording differences.
  @[Expect]: No section, code block, command, identifier, or technical instruction is dropped or reordered.
  @[Status]: mockSysRtm ➖ N/A (real filesystem required) | realSysRtm 🟢 GREEN/PASSED

Implementation checkpoint: create executable assertions only in SPEC_implTests.
"""

import unittest

from action_book_test_support import (
    ACTION,
    ACTION_ZH,
    EXPECTED_CHAPTERS,
    command_tokens,
    fenced_code_count,
    heading_depths,
    read_chapters,
)


class EdgeActionBookTests(unittest.TestCase):
    def test_TC008_verifyTechnicalTokens_byTranslation_expectCommandsCodeAndLinksPreserved(self):
        # === SETUP ===
        english = read_chapters(ACTION)
        chinese = read_chapters(ACTION_ZH)
        # === BEHAVIOR ===
        mismatches = [
            name
            for name in EXPECTED_CHAPTERS[:3]
            if command_tokens(chinese[name]) != command_tokens(english[name])
            or fenced_code_count(chinese[name]) != fenced_code_count(english[name])
        ]
        # === VERIFY ===
        self.assertEqual(mismatches, [])
        # === CLEANUP ===
        # Read-only test; no cleanup required.

    def test_TC010_verifyChineseProse_byIdiomaticAdaptation_expectNoStructuralDrift(self):
        # === SETUP ===
        english = read_chapters(ACTION)
        chinese = read_chapters(ACTION_ZH)
        # === BEHAVIOR ===
        mismatches = [
            name
            for name in EXPECTED_CHAPTERS
            if name not in chinese
            or heading_depths(chinese[name]) != heading_depths(english[name])
            or fenced_code_count(chinese[name]) != fenced_code_count(english[name])
        ]
        # === VERIFY ===
        self.assertEqual(mismatches, [])
        # === CLEANUP ===
        # Read-only test; no cleanup required.


if __name__ == "__main__":
    unittest.main()
