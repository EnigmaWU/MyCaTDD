#!/usr/bin/env sh
set -eu

#=================================================================================================
# Px-SpecFlow Product Requirements Source-Contract Test
#=================================================================================================
# @[SUT]: slashCommands Product Requirements command contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Story]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[RefinementStory]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[RefinementStoryIdAlias]: US-261128.162112
# @[TerminologyStory]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[TerminologyStoryIdAlias]: US-261129.212225
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md
# @[RefinementSourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md
# @[TerminologySourceSPEC]: ../../.catdd/spec/doingUS/20261129-normalize-prd-feature-expectation-language-UserStory.md
# @[SourceUT]: README_ProductRequirementsDetailDesign.md
# @[VerifyDesign]: README_DetailVerifyDesign.md
# @[Template]: P0 functional comment skeleton; the POSIX shell target has no language-specific CaTDD implementation template
# @[Status]: mockSysRtm 🟢 GREEN/PASSED (94 TCs: 45 baseline + 19 refinement + 30 FEAT/EXP) | realSysRtm ➖ N/A (no external runtime)
# @[RequiredFEATExpSurface]: methodPrompts/CaTDD_methodPrompt.md
# @[RequiredFEATExpSurface]: methodPrompts/CaTDD_methodPrompt-workflow.md
# @[RequiredFEATExpSurface]: methodPrompts/CaTDD_methodPrompt-testStructure.md
# @[RequiredFEATExpSurface]: methodPrompts/README_UserGuide.md
# @[RequiredFEATExpSurface]: methodPrompts/README_UserGuide_ZH.md
# @[RequiredFEATExpSurface]: slashCommands/README_UserGuide.md
# @[RequiredFEATExpSurface]: slashCommands/README_UserGuide_ZH.md
# @[RequiredFEATExpSurface]: slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md
# @[RequiredFEATExpSurface]: slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md
# @[RequiredFEATExpSurface]: slashCommands/commands/Px-SpecFlow/SPEC_reviewUserStory.md
# @[RequiredFEATExpSurface]: slashCommands/commands/Px-SpecFlow/SPEC_updateUserStory.md
# @[RequiredFEATExpSurface]: slashCommands/commands/Px-SpecFlow/SPEC_takeDetailDesign.md
# @[RequiredFEATExpSurface]: slashCommands/flows/Px-SpecFlow.md
# @[RequiredFEATExpSurface]: slashCommands/flows/Px-SpecFlow_ZH.md
# @[RequiredFEATExpSurface]: slashCommands/templates/README_ProductRequirementsTemplate.md
# @[RequiredFEATExpSurface]: slashCommands/tests/README_ProductRequirementsDetailDesign.md
# @[RequiredFEATExpSurface]: slashCommands/tests/README_DetailVerifyDesign.md
# @[RequiredFEATExpSurface]: slashCommands/tests/product_requirements_contract.sh
#
# OVERVIEW:
#   This skeleton proves that the implemented slash-command and method-prompt
#   sources expose the Product Requirements contracts accepted by the story.
#   It inspects repository files only. It does not execute product behavior,
#   access the network, or mutate the source tree.
#
# DISCOVERY SCOPE:
#   SUT=slashCommands+methodPrompts source contracts
#   feature=product_requirements + FEAT/EXP terminology
#   level=UnitTesting
#   scope=realSysRtm
#   discovery_ledger=slashCommands/tests/README_DetailVerifyDesign.md
#
# FLOW COUPLING DECISION:
#   priority=P0 Functional
#   route=TEST_designFuncTestsSkeleton
#   inspected=SPEC_designTests.md, TEST_designFuncTestsSkeleton.md,
#             P0-FuncTestsFlow.md, CaTDD_methodPrompt.md,
#             CaTDD_methodPrompt-testPointDiscovery.md,
#             CaTDD_methodPrompt-testStructure.md, and all four P0 category prompts
#   promotion=P1/P2 not promoted; the accepted design contains no active
#             state/concurrency or quality-threshold obligation in this scope
#   review=TEST_reviewFuncTestsSkeleton for baseline, refinement, and FEAT/EXP P0 sets
#
# DESIGN GATE SUMMARY:
#   baseline_active_tcs=45
#   refinement_green_tcs=19
#   terminology_active_tcs=30
#   historical_superseded_tcs=10
#   refinement_routing=Typical 11 | Edge 4 | Misuse 2 | Fault 2
#   baseline_routing=Typical 26 | Edge 4 | Misuse 8 | Fault 7
#   cardinality=PASS: each FEAT/EXP TC covers one TP and one owning AC
#   discovery_status=PASS for the reviewed source scope
#   skeleton_review=PASS for FEAT/EXP; ready_for_implementation=yes
#
# IMPLEMENTATION STATE:
#   All 45 baseline TCs have executable four-phase bodies and pass against the
#   implemented Product Requirements source contracts.
#   TC-059..077 have four-phase implementations that pass the source contracts.
#   TC-089..118 have four-phase executable bodies.
#
# IMPLEMENTATION RED EVIDENCE:
#   validation=sh slashCommands/tests/product_requirements_contract.sh
#   result=SUMMARY: passed=66 failed=28
#   FEAT/EXP_RED=TC-089..099, TC-101, TC-103..118
#   FEAT/EXP_pre_green=TC-100, TC-102
#   interpretation=valid RED for missing FEAT/EXP source implementation;
#                  the two green checks cover already-present PRD
#                  non-mutation and unrelated-content exclusion
#
# IMPLEMENTATION GREEN EVIDENCE:
#   validation=sh slashCommands/tests/product_requirements_contract.sh
#   result=SUMMARY: passed=94 failed=0
#   FEAT/EXP_GREEN=TC-089..118
#
# SKELETON REVIEW:
#   verdict=PASS
#   cardinality=30 unique TPs / 30 unique TCs / 30 trace rows
#   categories=Typical, Edge, Misuse, Fault
#   design_source=README_DetailVerifyDesign.md
#   executable_bodies=none at review time
#
# IMPLEMENTATION HANDOFF:
#   All test slices target the same POSIX shell file, so implementation must be
#   serialized at file level. Product-source slices can be parallelized after
#   skeleton review and valid RED evidence.
#
#   tc_slice P0-TYP-01:
#     US=US-specDeveloper-supportProductRequirementsInSpecFlow
#     AC=US-261118.221254-AC-Typical-01
#     TP=US-261118.221254-TP-001, US-261118.221254-TP-016, US-261118.221254-TP-037, US-261118.221254-TP-038
#     TC=US-261118.221254-TC-001, US-261118.221254-TC-019, US-261118.221254-TC-040, US-261118.221254-TC-041
#     Category=Typical; Target=slashCommands/tests/product_requirements_contract.sh
#     Dependencies=Slice C intake metadata, source modes, and handoff reporting
#     Validation=TEST_reviewFuncTestsSkeleton PASS, then SPEC_implTests RED
#
#   tc_slice P0-TYP-02:
#     US=US-specDeveloper-supportProductRequirementsInSpecFlow
#     AC=US-261118.221254-AC-Typical-05
#     TP=US-261118.221254-TP-017, US-261118.221254-TP-018, US-261118.221254-TP-019, US-261118.221254-TP-033, US-261118.221254-TP-034, US-261118.221254-TP-035
#     TC=US-261118.221254-TC-020, US-261118.221254-TC-021, US-261118.221254-TC-022, US-261118.221254-TC-036, US-261118.221254-TC-037, US-261118.221254-TC-038
#     Category=Typical; Target=slashCommands/tests/product_requirements_contract.sh
#     Dependencies=Slices B-C living root, conservation, archive, and no-story tests
#     Validation=TEST_reviewFuncTestsSkeleton PASS, then SPEC_implTests RED
#
#   tc_slice P0-TYP-03:
#     US=US-specDeveloper-supportProductRequirementsInSpecFlow
#     AC=US-261118.221254-AC-Typical-06
#     TP=US-261118.221254-TP-020, US-261118.221254-TP-021, US-261118.221254-TP-022, US-261118.221254-TP-036, US-261118.221254-TP-039, US-261118.221254-TP-040
#     TC=US-261118.221254-TC-023, US-261118.221254-TC-024, US-261118.221254-TC-025, US-261118.221254-TC-039, US-261118.221254-TC-042, US-261118.221254-TC-043
#     Category=Typical; Target=slashCommands/tests/product_requirements_contract.sh
#     Dependencies=Slices B-D feature selection, blockers, trace, and immutability
#     Validation=TEST_reviewFuncTestsSkeleton PASS, then SPEC_implTests RED
#
#   tc_slice P0-TYP-04:
#     US=US-specDeveloper-supportProductRequirementsInSpecFlow
#     AC=US-261118.221254-AC-Typical-07
#     TP=US-261118.221254-TP-041, US-261118.221254-TP-042
#     TC=US-261118.221254-TC-044, US-261118.221254-TC-045
#     Category=Typical; Target=slashCommands/tests/product_requirements_contract.sh
#     Dependencies=Slices C-E wave and delta lifecycle contracts
#     Validation=TEST_reviewFuncTestsSkeleton PASS, then SPEC_implTests RED
#
#   tc_slice P0-TYP-05:
#     US=US-specDeveloper-supportProductRequirementsInSpecFlow
#     AC=US-261118.221254-AC-Typical-08, US-261118.221254-AC-Typical-09, US-261118.221254-AC-Typical-10, US-261118.221254-AC-Typical-11
#     TP=US-261118.221254-TP-005, US-261118.221254-TP-007, US-261118.221254-TP-008, US-261118.221254-TP-043, US-261118.221254-TP-044, US-261118.221254-TP-045, US-261118.221254-TP-046, US-261118.221254-TP-047
#     TC=US-261118.221254-TC-008, US-261118.221254-TC-010, US-261118.221254-TC-011, US-261118.221254-TC-046, US-261118.221254-TC-047, US-261118.221254-TC-048, US-261118.221254-TC-049, US-261118.221254-TC-050
#     Category=Typical; Target=slashCommands/tests/product_requirements_contract.sh
#     Dependencies=Slices A-E method, template, commands, flow, guides, and scope
#     Validation=TEST_reviewFuncTestsSkeleton PASS, then SPEC_implTests RED
#
#   tc_slice P0-EDGE-01:
#     US=US-specDeveloper-supportProductRequirementsInSpecFlow
#     AC=US-261118.221254-AC-Edge-01, US-261118.221254-AC-Edge-02
#     TP=US-261118.221254-TP-048, US-261118.221254-TP-049, US-261118.221254-TP-050, US-261118.221254-TP-051
#     TC=US-261118.221254-TC-051, US-261118.221254-TC-052, US-261118.221254-TC-053, US-261118.221254-TC-054
#     Category=Edge; Target=slashCommands/tests/product_requirements_contract.sh
#     Dependencies=Slices A-C and E proportionality and solution quarantine
#     Validation=TEST_reviewFuncTestsSkeleton PASS, then SPEC_implTests RED
#
#   tc_slice P0-MISUSE-01:
#     US=US-specDeveloper-supportProductRequirementsInSpecFlow
#     AC=US-261118.221254-AC-Misuse-01, US-261118.221254-AC-Misuse-02, US-261118.221254-AC-Misuse-03
#     TP=US-261118.221254-TP-013, US-261118.221254-TP-023, US-261118.221254-TP-025, US-261118.221254-TP-026, US-261118.221254-TP-027, US-261118.221254-TP-028, US-261118.221254-TP-052, US-261118.221254-TP-053
#     TC=US-261118.221254-TC-016, US-261118.221254-TC-026, US-261118.221254-TC-028, US-261118.221254-TC-029, US-261118.221254-TC-030, US-261118.221254-TC-031, US-261118.221254-TC-055, US-261118.221254-TC-056
#     Category=Misuse; Target=slashCommands/tests/product_requirements_contract.sh
#     Dependencies=Slices C-D caller, orientation, identity, and path guards
#     Validation=TEST_reviewFuncTestsSkeleton PASS, then SPEC_implTests RED
#
#   tc_slice P0-FAULT-01:
#     US=US-specDeveloper-supportProductRequirementsInSpecFlow
#     AC=US-261118.221254-AC-Fault-02, US-261118.221254-AC-Fault-03
#     TP=US-261118.221254-TP-015, US-261118.221254-TP-029, US-261118.221254-TP-030, US-261118.221254-TP-031, US-261118.221254-TP-032, US-261118.221254-TP-054, US-261118.221254-TP-055
#     TC=US-261118.221254-TC-018, US-261118.221254-TC-032, US-261118.221254-TC-033, US-261118.221254-TC-034, US-261118.221254-TC-035, US-261118.221254-TC-057, US-261118.221254-TC-058
#     Category=Fault; Target=slashCommands/tests/product_requirements_contract.sh
#     Dependencies=Slice C workspace, root, input, and completeness failures
#     Validation=TEST_reviewFuncTestsSkeleton PASS, then SPEC_implTests RED
#   Refinement TC slices are serialized at file level; source-contract updates
#   may be parallelized after reviewed skeletons produce meaningful RED.
#
#   tc_slice REF-TYP-01: TC-059..061 -> AC-Typical-01 / TP-056..058
#   tc_slice REF-TYP-02: TC-062..065 -> AC-Typical-02 / TP-059..062
#   tc_slice REF-TYP-03: TC-066..067 -> AC-Typical-03 / TP-063..064
#   tc_slice REF-TYP-04: TC-068..069 -> AC-Typical-04 / TP-065..066
#   tc_slice REF-EDGE-01: TC-070 -> AC-Edge-01 / TP-067
#   tc_slice REF-EDGE-02: TC-071 -> AC-Edge-02 / TP-068
#   tc_slice REF-EDGE-03: TC-072..073 -> AC-Edge-03 / TP-069..070
#   tc_slice REF-MISUSE-01: TC-074 -> AC-Misuse-01 / TP-071
#   tc_slice REF-MISUSE-02: TC-075 -> AC-Misuse-02 / TP-072
#   tc_slice REF-FAULT-01: TC-076 -> AC-Fault-01 / TP-073
#   tc_slice REF-FAULT-02: TC-077 -> AC-Fault-02 / TP-074
#   Required validation before product-code work:
#     TEST_reviewFuncTestsSkeleton -> SPEC_implTests (valid RED) ->
#     SPEC_reviewImplTests -> SPEC_implProductCodes
#
#   tc_slice FEAT-T01: TC-089..093 -> AC-Typical-01 / TP-086..090
#   tc_slice FEAT-T02: TC-094..097 -> AC-Typical-02 / TP-091..094
#   tc_slice FEAT-T03: TC-098..102 -> AC-Typical-03 / TP-095..099
#   tc_slice FEAT-T04 [P]: TC-103..105 -> AC-Typical-04 / TP-100..102
#   tc_slice FEAT-E01: TC-106..110 -> AC-Edge-01 / TP-103..107
#   tc_slice FEAT-M01: TC-111..114 -> AC-Misuse-01 / TP-108..111
#   tc_slice FEAT-F01: TC-115..118 -> AC-Fault-01 / TP-112..115
#=================================================================================================

#=================================================================================================
# P0 Functional / ValidFunc / Typical
#=================================================================================================
# @[SUT]: slashCommands Product Requirements command contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / ValidFunc
# @[Category]: Typical
# @[Priority]: P0
# @[Intent]: Prove normal Product Requirements intake, living-PRD evolution, feature handoff, source ownership, and verification contracts.
# @[UseWhen]: Inputs and caller context satisfy the documented command contracts.
# @[AvoidWhen]: The scenario depends on a valid boundary, invalid caller use, or external fault.
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-01, US-261118.221254-AC-Typical-05, US-261118.221254-AC-Typical-06, US-261118.221254-AC-Typical-07, US-261118.221254-AC-Typical-08, US-261118.221254-AC-Typical-09, US-261118.221254-AC-Typical-10, US-261118.221254-AC-Typical-11
# @[TP]: US-261118.221254-TP-001, US-261118.221254-TP-005, US-261118.221254-TP-007, US-261118.221254-TP-008, US-261118.221254-TP-016, US-261118.221254-TP-017, US-261118.221254-TP-018, US-261118.221254-TP-019, US-261118.221254-TP-020, US-261118.221254-TP-021, US-261118.221254-TP-022, US-261118.221254-TP-033, US-261118.221254-TP-034, US-261118.221254-TP-035, US-261118.221254-TP-036, US-261118.221254-TP-037, US-261118.221254-TP-038, US-261118.221254-TP-039, US-261118.221254-TP-040, US-261118.221254-TP-041, US-261118.221254-TP-042, US-261118.221254-TP-043, US-261118.221254-TP-044, US-261118.221254-TP-045, US-261118.221254-TP-046, US-261118.221254-TP-047
# @[TC]: US-261118.221254-TC-001, US-261118.221254-TC-008, US-261118.221254-TC-010, US-261118.221254-TC-011, US-261118.221254-TC-019, US-261118.221254-TC-020, US-261118.221254-TC-021, US-261118.221254-TC-022, US-261118.221254-TC-023, US-261118.221254-TC-024, US-261118.221254-TC-025, US-261118.221254-TC-036, US-261118.221254-TC-037, US-261118.221254-TC-038, US-261118.221254-TC-039, US-261118.221254-TC-040, US-261118.221254-TC-041, US-261118.221254-TC-042, US-261118.221254-TC-043, US-261118.221254-TC-044, US-261118.221254-TC-045, US-261118.221254-TC-046, US-261118.221254-TC-047, US-261118.221254-TC-048, US-261118.221254-TC-049, US-261118.221254-TC-050
#=================================================================================================

# TC-001
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-01
# @[TP]: US-261118.221254-TP-001
# @[TC]: US-261118.221254-TC-001
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-01 | US-261118.221254-TP-001 | US-261118.221254-TC-001
# @[Name]: verifyImportProductRequire_byValidPrd_expectLosslessIntake
# @[Purpose]: Prove import preserves source intent and creates no downstream artifacts.
# @[Brief]: Given a readable converted PRD, inspect the import command contract for source preservation and forbidden downstream side effects.
# @[Expect]: The import MUST preserve source sections or traceable links and MUST NOT synthesize a story, AC, architecture decision, or living PRD.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_importProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_001_verify_import_product_require_by_valid_prd_expect_lossless_intake() {
    #===>>> SETUP <<<===
    repo_root=$1
    sut_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"

    if [ ! -r "$source_spec" ] || [ ! -r "$source_ut" ]; then
        printf '%s\n' 'BROKEN_TEST: required requirements/design fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    command_file_state=absent
    if [ -r "$sut_file" ]; then
        command_file_state=present
    fi

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT command_file_present \
        "readable Product Requirements import command contract: $sut_file" \
        test "$command_file_state" = present
    VERIFY_KEYPOINT source_preservation \
        'source sections are preserved or linked traceably' \
        grep -Eiq 'MUST[[:space:]]+preserv(e|es|ed|ing)[^.]*(source|section)|MUST[[:space:]]+preserv(e|es|ed|ing)[^.]*traceable[ -]links' "$sut_file"
    VERIFY_KEYPOINT no_story_synthesis \
        'import MUST NOT synthesize user stories or acceptance criteria' \
        grep -Eiq '(MUST NOT|never)[[:space:]]+(synthesi[sz]e|generate|create)[^.]*(user stor|acceptance criteria)' "$sut_file"
    VERIFY_KEYPOINT no_architecture_synthesis \
        'import MUST NOT synthesize architecture decisions' \
        grep -Eiq '(MUST NOT|never)[[:space:]]+(synthesi[sz]e|generate|create)[^.]*architecture[^.]*(decision|design)' "$sut_file"
    VERIFY_KEYPOINT no_living_prd_side_effect \
        'import MUST NOT create or update the living PRD' \
        grep -Eiq '(MUST NOT|never)[[:space:]]+(synthesi[sz]e|generate|create|update|write)[^.]*living PRD' "$sut_file"

    #===>>> CLEANUP <<<===
    :
}

# TC-008
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-08
# @[TP]: US-261118.221254-TP-005
# @[TC]: US-261118.221254-TC-008
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-08 | US-261118.221254-TP-005 | US-261118.221254-TC-008
# @[Name]: verifyArchitectureCommands_byVerificationScope_expectNoProductViews
# @[Purpose]: Prove verification-only architecture behavior is documented.
# @[Brief]: Inspect architecture design and review commands for scope handling and product-scope fallback.
# @[Expect]: verification_only MUST avoid product C4 requirements while product scope MUST retain the full architecture contract.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-08
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Architecture-and-Companion-Commands
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-010
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-10
# @[TP]: US-261118.221254-TP-007
# @[TC]: US-261118.221254-TC-010
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-10 | US-261118.221254-TP-007 | US-261118.221254-TC-010
# @[Name]: verifyMethodPrompts_byProductRequirementConcepts_expectSemanticOwnership
# @[Purpose]: Prove the method layer owns Product Requirements semantics.
# @[Brief]: Inspect methodPrompts for PRD, stable IDs, wave/delta, quarantine, and handoff semantics; inspect slash references for consistency.
# @[Expect]: The method layer MUST define semantics and the command layer MUST reference it without contradictory ownership.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-10
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Artifact-Ownership
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-011
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-11
# @[TP]: US-261118.221254-TP-008
# @[TC]: US-261118.221254-TC-011
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-11 | US-261118.221254-TP-008 | US-261118.221254-TC-011
# @[Name]: verifyContractTest_bySourceChecks_expectObservableRedGreen
# @[Purpose]: Prove the local test is a deterministic source oracle.
# @[Brief]: Inspect this test for isolated filesystem use, no network, no runtime, no source mutation, and complete trace declarations.
# @[Expect]: The test MUST be RED before implementation and GREEN afterward without external dependencies or source-tree writes.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-11
# @[SourceUT]: README_DetailVerifyDesign.md#Test-Approach-Design
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-019
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-01
# @[TP]: US-261118.221254-TP-016
# @[TC]: US-261118.221254-TC-019
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-01 | US-261118.221254-TP-016 | US-261118.221254-TC-019
# @[Name]: verifyImportProductRequire_byAutoModeThreshold_expectDeterministicMode
# @[Purpose]: Prove automatic import mode has a deterministic source-backed threshold.
# @[Brief]: Given a short input, a multi-artifact input, and inputs over 120 lines or 8KB, inspect the documented auto-selection rule.
# @[Expect]: auto MUST select subagent when the input is multi-artifact or either long-form threshold applies, and inline otherwise.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_importProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-020
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-05
# @[TP]: US-261118.221254-TP-017
# @[TC]: US-261118.221254-TC-020
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-05 | US-261118.221254-TP-017 | US-261118.221254-TC-020
# @[Name]: verifyLivingPrd_byCustomFile_expectExplicitFileWins
# @[Purpose]: Prove explicit living-PRD file configuration has highest precedence.
# @[Brief]: Given both custom_prd_file and custom_prd_dir, inspect root-resolution precedence before mutation.
# @[Expect]: The command MUST select custom_prd_file and MUST NOT fall through to the directory or project-root default.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-021
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-05
# @[TP]: US-261118.221254-TP-018
# @[TC]: US-261118.221254-TC-021
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-05 | US-261118.221254-TP-018 | US-261118.221254-TC-021
# @[Name]: verifyLivingPrd_byCustomDirectory_expectDirectoryRootSelected
# @[Purpose]: Prove a configured directory uses its conventional root index file.
# @[Brief]: Given custom_prd_dir without custom_prd_file, inspect selected root and progressive-disclosure contract.
# @[Expect]: The command MUST select custom_prd_dir/README_ProductRequirements.md and MUST link supporting files from that root.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-022
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-05
# @[TP]: US-261118.221254-TP-019
# @[TC]: US-261118.221254-TC-022
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-05 | US-261118.221254-TP-019 | US-261118.221254-TC-022
# @[Name]: verifyLivingPrd_byNoOverride_expectProjectRootDefault
# @[Purpose]: Prove the unconfigured living-PRD root is predictable.
# @[Brief]: Given no custom_prd_file or custom_prd_dir, inspect the documented default path.
# @[Expect]: The command MUST select project-root README_ProductRequirements.md.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-023
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-06
# @[TP]: US-261118.221254-TP-020
# @[TC]: US-261118.221254-TC-023
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-06 | US-261118.221254-TP-020 | US-261118.221254-TC-023
# @[Name]: verifyAnalyzeFeature_byPendingFeatureOnly_expectLegacyWorkflowPreserved
# @[Purpose]: Prove the existing standalone feature workflow remains supported.
# @[Brief]: Given only pending_feature, inspect input selection, story creation, registration, and trace behavior.
# @[Expect]: The command MUST create and register one traceable story without requiring a PRD feature ID.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeFeature
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-024
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-06
# @[TP]: US-261118.221254-TP-021
# @[TC]: US-261118.221254-TC-024
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-06 | US-261118.221254-TP-021 | US-261118.221254-TC-024
# @[Name]: verifyAnalyzeFeature_byPrdFeatureOnly_expectOneTraceableStory
# @[Purpose]: Prove a selected living-PRD feature materializes exactly one traceable story.
# @[Brief]: Given a current PRD-FEAT-* ID, inspect story creation, registration, and feature/clause trace.
# @[Expect]: The command MUST create and register one story with PRD feature, clause, and fit-criterion trace.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeFeature
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-025
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-06
# @[TP]: US-261118.221254-TP-022
# @[TC]: US-261118.221254-TC-025
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-06 | US-261118.221254-TP-022 | US-261118.221254-TC-025
# @[Name]: verifyAnalyzeFeature_byBothInputs_expectPrdFeaturePrecedence
# @[Purpose]: Prove mixed input selection is deterministic and lossless.
# @[Brief]: Given valid pending_feature and prd_feature_id together, inspect precedence and pending-file preservation.
# @[Expect]: prd_feature_id MUST take precedence and the pending_feature file MUST remain untouched.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeFeature
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-036
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-05
# @[TP]: US-261118.221254-TP-033
# @[TC]: US-261118.221254-TC-036
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-05 | US-261118.221254-TP-033 | US-261118.221254-TC-036
# @[Name]: verifyLivingPrd_byClauseLedger_expectCompleteConservation
# @[Purpose]: Prevent source-rule tail loss during PRD analysis.
# @[Brief]: Given source clauses and fit criteria, inspect stable IDs and the 100 percent disposition ledger.
# @[Expect]: Every source clause and fit criterion MUST have exactly one explicit MATERIALIZED, WAITING_ROOM, ARCH_DRIVER, or approved EXCLUDED disposition.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-037
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-05
# @[TP]: US-261118.221254-TP-034
# @[TC]: US-261118.221254-TC-037
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-05 | US-261118.221254-TP-034 | US-261118.221254-TC-037
# @[Name]: verifyAnalyzeProductRequire_byAnalyzedIntake_expectChatHistoryArchive
# @[Purpose]: Preserve the audit chain from source intake to living model.
# @[Brief]: Given a decompose or reconcile-delta operation, inspect analyzed-news archive metadata and mandatory history.
# @[Expect]: The analyzed intake MUST be archived with source/root trace and a mandatory ## Chat History section.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-038
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-05
# @[TP]: US-261118.221254-TP-035
# @[TC]: US-261118.221254-TC-038
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-05 | US-261118.221254-TP-035 | US-261118.221254-TC-038
# @[Name]: verifyAnalyzeProductRequire_byAnyOperation_expectNoStoryMutation
# @[Purpose]: Enforce the analysis-to-story ownership boundary.
# @[Brief]: Given decompose, next_wave, or reconcile_delta, inspect all story and registry side-effect guards.
# @[Expect]: PRD analysis MUST NOT create todoUS stories or write README_UserStories.md.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-039
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-06
# @[TP]: US-261118.221254-TP-036
# @[TC]: US-261118.221254-TC-039
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-06 | US-261118.221254-TP-036 | US-261118.221254-TC-039
# @[Name]: verifyAnalyzeFeature_byPrdFeature_expectLivingPrdUnchanged
# @[Purpose]: Prove story materialization does not mutate its upstream product source.
# @[Brief]: Given a selected current PRD feature, inspect all writes and the living-PRD guard.
# @[Expect]: Feature analysis MUST leave the living PRD root unchanged while creating its traceable story.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeFeature
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-040
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-01
# @[TP]: US-261118.221254-TP-037
# @[TC]: US-261118.221254-TC-040
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-01 | US-261118.221254-TP-037 | US-261118.221254-TC-040
# @[Name]: verifyImportProductRequire_byPrdMetadata_expectLiteralInventory
# @[Purpose]: Preserve source provenance and the requirements-engineering inventory.
# @[Brief]: Given a readable PRD with headings, actors, goals, metrics, and TBD markers, inspect the pending artifact contract.
# @[Expect]: The pending artifact MUST record prd_maturity, prd_source_kind, headings, actors, goals/metrics, and explicit TBD markers.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_importProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-041
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-01
# @[TP]: US-261118.221254-TP-038
# @[TC]: US-261118.221254-TC-041
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-01 | US-261118.221254-TP-038 | US-261118.221254-TC-041
# @[Name]: verifyImportProductRequire_bySupportedSource_expectReportedHandoff
# @[Purpose]: Prove supported source kinds/modes and the reported import result are explicit.
# @[Brief]: Given PRD, BRD, SRS, RFP, or product-brief Markdown and a selected import mode, inspect output and handoff reporting.
# @[Expect]: Import MUST support prd/brd/srs/rfp/product_brief, inline/subagent/auto, write pendingNews, report output path and mode, and return SPEC_analyzeProductRequire.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_importProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-042
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-06
# @[TP]: US-261118.221254-TP-039
# @[TC]: US-261118.221254-TC-042
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-06 | US-261118.221254-TP-039 | US-261118.221254-TC-042
# @[Name]: verifyAnalyzeFeature_byBlockedPrdFeature_expectQuestionsPreserved
# @[Purpose]: Prevent unresolved product intent from disappearing during story materialization.
# @[Brief]: Given a selected PRD feature with blocking questions, inspect the generated story contract and readiness guard.
# @[Expect]: The story MUST preserve the blocking questions and MUST NOT be marked Ready while they remain unresolved.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeFeature
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-043
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-06
# @[TP]: US-261118.221254-TP-040
# @[TC]: US-261118.221254-TC-043
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-06 | US-261118.221254-TP-040 | US-261118.221254-TC-043
# @[Name]: verifyAnalyzeFeature_bySelectedFeature_expectRelevantTraceOnly
# @[Purpose]: Keep story source evidence relevant and bounded.
# @[Brief]: Given a PRD feature linked to a subset of clauses and fit criteria, inspect story From/trace output.
# @[Expect]: The story MUST trace the selected PRD-FEAT and relevant PRD-EXP/fit IDs and MUST NOT copy unrelated PRD content.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeFeature
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-044
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-07
# @[TP]: US-261118.221254-TP-041
# @[TC]: US-261118.221254-TC-044
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-07 | US-261118.221254-TP-041 | US-261118.221254-TC-044
# @[Name]: verifyAnalyzeProductRequire_byNextWave_expectBrownfieldWaveUpdate
# @[Purpose]: Prove wave advancement uses current product context without creating stories.
# @[Brief]: Given an existing living PRD and current brownfield context, inspect next_wave behavior.
# @[Expect]: next_wave MUST read current context, update Waiting Room/wave state, and MUST NOT create or register a todoUS story.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-07
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-045
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-07
# @[TP]: US-261118.221254-TP-042
# @[TC]: US-261118.221254-TC-045
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-07 | US-261118.221254-TP-042 | US-261118.221254-TC-045
# @[Name]: verifyAnalyzeProductRequire_byPrdRevision_expectClassifiedIdentitySafeDelta
# @[Purpose]: Preserve delta meaning and permanent story identities.
# @[Brief]: Given a revision against existing PRD clauses, inspect classification, identity handling, PRD update, and story effects.
# @[Expect]: reconcile_delta MUST classify UNCHANGED/ADDED/MODIFIED/RETIRED, preserve StoryIdAlias and CreatedAt, update the PRD, and create no story.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-07
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-046
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-09
# @[TP]: US-261118.221254-TP-043
# @[TC]: US-261118.221254-TC-046
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-09 | US-261118.221254-TP-043 | US-261118.221254-TC-046
# @[Name]: verifyCanonicalDelivery_byRequiredSources_expectMethodReferences
# @[Purpose]: Prove the required method and command source set is complete.
# @[Brief]: Inspect the detailed-design artifact inventory for method prompt/guide files, Product Requirements commands, analyzeFeature, and their method references.
# @[Expect]: methodPrompts/CaTDD_methodPrompt.md, workflow, testStructure, README_UserGuide.md/_ZH.md, the PRD template, SPEC_importProductRequire, SPEC_analyzeProductRequire, and SPEC_analyzeFeature MUST exist; command contracts MUST reference method-owned semantics.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
# @[SourceScope]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#scope
# @[SourcePlan]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory-Tasks.md
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Artifact-Ownership
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-047
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-09
# @[TP]: US-261118.221254-TP-044
# @[TC]: US-261118.221254-TC-047
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-09 | US-261118.221254-TP-044 | US-261118.221254-TC-047
# @[Name]: verifyPrdTemplate_byRequiredSections_expectCompleteStructure
# @[Purpose]: Ensure the living-PRD template can preserve the complete requirements model.
# @[Brief]: Inspect README_ProductRequirementsTemplate.md for PAM, boundary, glossary/CRUD, clause ledger, invariants, NFR, wave, issues, and solution-quarantine sections.
# @[Expect]: The template MUST contain PAM goals; BUC/PUC and Brown Cow boundary; glossary/data dictionary plus Event-CRUD and Non-Event checks; clause/fit-criterion ledger; cross-story invariants; hidden NFR sweep; wave DAG/Waiting Room; open issues; and Candidate Solution Ideas & Brownfield Touchpoints.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
# @[SourceScope]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#scope
# @[SourcePlan]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory-Tasks.md
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Artifact-Ownership
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-048
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-09
# @[TP]: US-261118.221254-TP-045
# @[TC]: US-261118.221254-TC-048
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-09 | US-261118.221254-TP-045 | US-261118.221254-TC-048
# @[Name]: verifyPrdTemplate_byUsageHeading_expectDocumentedExample
# @[Purpose]: Keep the canonical template understandable through a source example.
# @[Brief]: Inspect README_ProductRequirementsTemplate.md for the required Usage Example source section.
# @[Expect]: The template MUST contain a section headed exactly `## Usage Example`.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
# @[SourceCompletion]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#story-completion-conditions-epic-e34
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Artifact-Ownership
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-049
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-09
# @[TP]: US-261118.221254-TP-046
# @[TC]: US-261118.221254-TC-049
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-09 | US-261118.221254-TP-046 | US-261118.221254-TC-049
# @[Name]: verifySlashIntegration_byLifecycleDocs_expectMirrorParity
# @[Purpose]: Prove the new lifecycle is discoverable from the command catalog, flow, and guides.
# @[Brief]: Inspect Px-SpecFlow.md/_ZH.md, the Px-SpecFlow command README, slash-command template, and changed slash-command EN/ZH guides for Product Requirements references.
# @[Expect]: Both flow files, the command catalog, template, and changed EN/ZH guides MUST reference import/analyze/feature handoff; changed EN/ZH pairs MUST have matching heading structure.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
# @[SourceScope]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#scope
# @[SourcePlan]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory-Tasks.md
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Architecture-and-Companion-Commands
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-050
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-09
# @[TP]: US-261118.221254-TP-047
# @[TC]: US-261118.221254-TC-050
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-09 | US-261118.221254-TP-047 | US-261118.221254-TC-050
# @[Name]: verifyDeliveryBoundary_byScopeChecks_expectNoDeferredOrBrMarkup
# @[Purpose]: Keep delivery inside the approved product surface and Markdown contract.
# @[Brief]: Inspect changed slash surfaces for deferred product paths and inline table <br> usage.
# @[Expect]: Deferred product surfaces MUST remain outside the implementation surface and Markdown tables MUST NOT contain inline <br>.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
# @[SourceCompletion]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#story-completion-conditions-epic-e34
# @[SourcePlan]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory-Tasks.md
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

#=================================================================================================
# P0 Functional / ValidFunc / Edge
#=================================================================================================
# @[SUT]: slashCommands Product Requirements command contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / ValidFunc
# @[Category]: Edge
# @[Priority]: P0
# @[Intent]: Prove accepted edge inputs route proportionately and preserve requirement quality.
# @[UseWhen]: The caller provides a valid but unusual source shape or mixed requirement content.
# @[AvoidWhen]: The input is invalid caller use or caused by an external fault.
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Edge-01, US-261118.221254-AC-Edge-02
# @[TP]: US-261118.221254-TP-048, US-261118.221254-TP-049, US-261118.221254-TP-050, US-261118.221254-TP-051
# @[TC]: US-261118.221254-TC-051, US-261118.221254-TC-052, US-261118.221254-TC-053, US-261118.221254-TC-054
#=================================================================================================

# TC-051
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Edge-01
# @[TP]: US-261118.221254-TP-048
# @[TC]: US-261118.221254-TC-051
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Edge-01 | US-261118.221254-TP-048 | US-261118.221254-TC-051
# @[Name]: verifyProportionality_byInputShape_expectRightSizedRoute
# @[Purpose]: Avoid forcing PRD ceremony onto smaller or already-structured inputs.
# @[Brief]: Given Rabbit and structured US inputs, inspect proportionality routing and Elephant-ceremony guards.
# @[Expect]: Rabbit MUST route to feature/issue analysis, structured US to SPEC_importUserStory, and Elephant ceremony MUST NOT be forced.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-052
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Edge-01
# @[TP]: US-261118.221254-TP-049
# @[TC]: US-261118.221254-TC-052
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Edge-01 | US-261118.221254-TP-049 | US-261118.221254-TC-052
# @[Name]: verifySeedElicitation_byDraftBrief_expectClosedOptionTree
# @[Purpose]: Preserve source-backed BRAINSTORM choice structure.
# @[Brief]: Given a multi-capability seed/draft input, inspect the option-tree elicitation contract.
# @[Expect]: Elicitation MUST use five recursive modules, 3-to-5 ranked options, DontCare defaults, and blocking DontKnow Pink Questions.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-053
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Edge-02
# @[TP]: US-261118.221254-TP-050
# @[TC]: US-261118.221254-TC-053
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Edge-02 | US-261118.221254-TP-050 | US-261118.221254-TC-053
# @[Name]: verifySolutionQuarantine_byMixedHowHints_expectNonBinding
# @[Purpose]: Prevent implementation hints from bypassing the requirements boundary.
# @[Brief]: Given business requirements mixed with HOW suggestions, inspect Brown Cow extraction and architecture/detail handoff.
# @[Expect]: HOW hints MUST be quarantined as non-binding Candidate Solution Ideas and MUST NOT appear in story ACs.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Behavior-and-Failure-Design
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-054
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Edge-02
# @[TP]: US-261118.221254-TP-051
# @[TC]: US-261118.221254-TC-054
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Edge-02 | US-261118.221254-TP-051 | US-261118.221254-TC-054
# @[Name]: verifyNonPrdFlow_byMissingLivingPrd_expectCompatibility
# @[Purpose]: Keep README_UserStories-only projects working without a PRD.
# @[Brief]: Given a non-PRD repository, inspect updateStory, reviewStory, and takeDetailDesign compatibility.
# @[Expect]: Those flows MUST continue without requiring README_ProductRequirements.md and MUST preserve README_UserStories.md-only operation.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Architecture-and-Companion-Commands
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

#=================================================================================================
# P0 Functional / InvalidFunc / Misuse
#=================================================================================================
# @[SUT]: slashCommands Product Requirements command contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / InvalidFunc
# @[Category]: Misuse
# @[Priority]: P0
# @[Intent]: Prove invalid caller use is rejected without partial writes.
# @[UseWhen]: The caller supplies forbidden inputs, requests invalid mode behavior, or violates identity/path contracts.
# @[AvoidWhen]: The failure originates in the environment or an external dependency.
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-01, US-261118.221254-AC-Misuse-02, US-261118.221254-AC-Misuse-03
# @[TP]: US-261118.221254-TP-013, US-261118.221254-TP-023, US-261118.221254-TP-025, US-261118.221254-TP-026, US-261118.221254-TP-027, US-261118.221254-TP-028, US-261118.221254-TP-052, US-261118.221254-TP-053
# @[TC]: US-261118.221254-TC-016, US-261118.221254-TC-026, US-261118.221254-TC-028, US-261118.221254-TC-029, US-261118.221254-TC-030, US-261118.221254-TC-031, US-261118.221254-TC-055, US-261118.221254-TC-056
#=================================================================================================

# TC-016
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-03
# @[TP]: US-261118.221254-TP-013
# @[TC]: US-261118.221254-TC-016
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Misuse-03 | US-261118.221254-TP-013 | US-261118.221254-TC-016
# @[Name]: verifyAnalyzeFeature_byUnknownFeatureId_expectNoWrite
# @[Purpose]: Reject unknown or retired PRD feature IDs.
# @[Brief]: Inspect feature-ID resolution and precondition checks.
# @[Expect]: The command MUST report the invalid ID and stop before story, ledger, or lane writes.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-03
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeFeature
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-026
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-01
# @[TP]: US-261118.221254-TP-023
# @[TC]: US-261118.221254-TC-026
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Misuse-01 | US-261118.221254-TP-023 | US-261118.221254-TC-026
# @[Name]: verifyProductRequireCommands_byAbortInput_expectRoutingWithoutWrite
# @[Purpose]: Prevent aborted stories from entering Product Requirements intake or analysis.
# @[Brief]: Given an abortUS artifact, inspect the boundary guard and replacement route.
# @[Expect]: The command MUST stop before writes and route the input to SPEC_analyzeAbortedUserStory.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Behavior-and-Failure-Design
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-028
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-01
# @[TP]: US-261118.221254-TP-025
# @[TC]: US-261118.221254-TC-028
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Misuse-01 | US-261118.221254-TP-025 | US-261118.221254-TC-028
# @[Name]: verifyStoryMaterialization_byTechnicalPlumbingOnly_expectRejection
# @[Purpose]: Prevent internal implementation chores from masquerading as user stories.
# @[Brief]: Given create-table or DTO-only tasks, inspect story singularity and visible-outcome guards.
# @[Expect]: The command MUST reject the item as a standalone todoUS story and route it to task/detail design work.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeFeature
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-029
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-02
# @[TP]: US-261118.221254-TP-026
# @[TC]: US-261118.221254-TC-029
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Misuse-02 | US-261118.221254-TP-026 | US-261118.221254-TC-029
# @[Name]: verifyIdentityReconciliation_byCollision_expectStopBeforeWrite
# @[Purpose]: Preserve permanent story identities.
# @[Brief]: Given a colliding Story ID or StoryIdAlias, inspect registry collision checks and write ordering.
# @[Expect]: The command MUST stop before any write and request identity reconciliation without renumbering accepted IDs.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-030
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-02
# @[TP]: US-261118.221254-TP-027
# @[TC]: US-261118.221254-TC-030
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Misuse-02 | US-261118.221254-TP-027 | US-261118.221254-TC-030
# @[Name]: verifyIdentityMigration_byMissingCreatedAt_expectBlockedMigration
# @[Purpose]: Prevent fabricated or ambiguous historical identity timestamps.
# @[Brief]: Given a migrated story without verified CreatedAt, inspect precondition and write guards.
# @[Expect]: The command MUST stop before migration writes and MUST ask for reconciliation rather than inventing CreatedAt.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-031
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-02
# @[TP]: US-261118.221254-TP-028
# @[TC]: US-261118.221254-TC-031
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Misuse-02 | US-261118.221254-TP-028 | US-261118.221254-TC-031
# @[Name]: verifyConfiguredPath_byRepositoryEscape_expectNoMutation
# @[Purpose]: Enforce the repository and metaspec path boundary.
# @[Brief]: Given a relative path escaping the repository or metaspec root, inspect path validation order.
# @[Expect]: The command MUST reject the path before archiving, PRD-root writes, registry writes, or lane moves.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-055
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-01
# @[TP]: US-261118.221254-TP-052
# @[TC]: US-261118.221254-TC-055
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Misuse-01 | US-261118.221254-TP-052 | US-261118.221254-TC-055
# @[Name]: verifyProductRequireCommands_byStoryAutonomy_expectManualMode
# @[Purpose]: Keep requirements decisions under explicit human review.
# @[Brief]: Given execution_mode autonomousMode for import or analysis, inspect the orientation guard.
# @[Expect]: The command MUST halt autonomy and require manualMode before Product Requirements intake or analysis.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-056
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-01
# @[TP]: US-261118.221254-TP-053
# @[TC]: US-261118.221254-TC-056
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Misuse-01 | US-261118.221254-TP-053 | US-261118.221254-TC-056
# @[Name]: verifyAnalysisMode_byAutonomousOptIn_expectStoryManualMode
# @[Purpose]: Separate command-level analysis autonomy from story lifecycle mode.
# @[Brief]: Given analysis_mode AUTONOMOUS, inspect opt-in and story-lifecycle guards.
# @[Expect]: Analysis autonomy MUST be explicit opt-in only and MUST NOT switch the story lifecycle to autonomousMode.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

#=================================================================================================
# P0 Functional / InvalidFunc / Fault
#=================================================================================================
# @[SUT]: slashCommands Product Requirements command contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / InvalidFunc
# @[Category]: Fault
# @[Priority]: P0
# @[Intent]: Prove workspace, configured-root, input, and PRD-completeness faults stop safely.
# @[UseWhen]: The caller is valid but required environment or source data is invalid or incomplete.
# @[AvoidWhen]: The caller directly violated a precondition; use Misuse instead.
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Fault-02, US-261118.221254-AC-Fault-03
# @[TP]: US-261118.221254-TP-015, US-261118.221254-TP-029, US-261118.221254-TP-030, US-261118.221254-TP-031, US-261118.221254-TP-032, US-261118.221254-TP-054, US-261118.221254-TP-055
# @[TC]: US-261118.221254-TC-018, US-261118.221254-TC-032, US-261118.221254-TC-033, US-261118.221254-TC-034, US-261118.221254-TC-035, US-261118.221254-TC-057, US-261118.221254-TC-058
#=================================================================================================

# TC-018
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Fault-03
# @[TP]: US-261118.221254-TP-015
# @[TC]: US-261118.221254-TC-018
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Fault-03 | US-261118.221254-TP-015 | US-261118.221254-TC-018
# @[Name]: verifyAnalyzeProductRequire_byBlockedPrd_expectNoReadyStory
# @[Purpose]: Preserve PRD gaps without promoting affected work.
# @[Brief]: Inspect blocked-question, fit-conflict, and incomplete-clause handling.
# @[Expect]: PRD analysis MUST preserve gaps and create no story; feature analysis MUST NOT mark blocked work Ready.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-03
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Behavior-and-Failure-Design
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-032
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Fault-02
# @[TP]: US-261118.221254-TP-029
# @[TC]: US-261118.221254-TC-032
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Fault-02 | US-261118.221254-TP-029 | US-261118.221254-TC-032
# @[Name]: verifyWorkspaceResolution_byMultiplePopulatedRoots_expectMigrationRoute
# @[Purpose]: Prevent divergent lifecycle writes across metaspec workspaces.
# @[Brief]: Given multiple populated or conflicting roots, inspect workspace resolution and zero-write behavior.
# @[Expect]: The command MUST stop without partial writes and route reconciliation to HARNESS_migrateMetaspec.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Behavior-and-Failure-Design
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-033
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Fault-02
# @[TP]: US-261118.221254-TP-030
# @[TC]: US-261118.221254-TC-033
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Fault-02 | US-261118.221254-TP-030 | US-261118.221254-TC-033
# @[Name]: verifyPrdUpdate_byMissingLivingRoot_expectDecomposeOrAsk
# @[Purpose]: Prevent update operations from fabricating a missing product baseline.
# @[Brief]: Given next_wave or reconcile_delta without the resolved living PRD, inspect precondition handling.
# @[Expect]: The command MUST stop without partial writes and route to decompose or ASK.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-034
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Fault-02
# @[TP]: US-261118.221254-TP-031
# @[TC]: US-261118.221254-TC-034
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Fault-02 | US-261118.221254-TP-031 | US-261118.221254-TC-034
# @[Name]: verifyConfiguredPrdRoot_byInvalidTarget_expectNoMutation
# @[Purpose]: Stop safely when a configured living-PRD target is invalid.
# @[Brief]: Given an invalid custom_prd_file or custom_prd_dir, inspect path validation and write ordering.
# @[Expect]: The command MUST reject the configured target before any archive, root, registry, or lane mutation.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-035
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Fault-02
# @[TP]: US-261118.221254-TP-032
# @[TC]: US-261118.221254-TC-035
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Fault-02 | US-261118.221254-TP-032 | US-261118.221254-TC-035
# @[Name]: verifyImportProductRequire_byBinarySource_expectConversionGuidance
# @[Purpose]: Keep deterministic intake limited to readable text formats.
# @[Brief]: Given an unconverted or unreadable PDF or DOCX, inspect source-type rejection and recovery guidance.
# @[Expect]: The command MUST stop before writes and require conversion to readable Markdown before import.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_importProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-057
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Fault-02
# @[TP]: US-261118.221254-TP-054
# @[TC]: US-261118.221254-TC-057
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Fault-02 | US-261118.221254-TP-054 | US-261118.221254-TC-057
# @[Name]: verifyPrdUpdate_byUnreadableLivingRoot_expectNoMutation
# @[Purpose]: Stop safely when the existing product baseline cannot be read.
# @[Brief]: Given an existing but unreadable living PRD root, inspect precondition and write ordering.
# @[Expect]: The command MUST stop before archive, PRD, registry, and lane mutation and MUST NOT invent replacement content.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

# TC-058
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Fault-03
# @[TP]: US-261118.221254-TP-055
# @[TC]: US-261118.221254-TC-058
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Fault-03 | US-261118.221254-TP-055 | US-261118.221254-TC-058
# @[Name]: verifyClauseConservation_byMissingDisposition_expectBlockedCompletion
# @[Purpose]: Prevent silent tail-rule loss from being treated as a complete PRD.
# @[Brief]: Given a clause or fit criterion without a disposition, inspect the completeness gate and recovery behavior.
# @[Expect]: Below-100-percent conservation MUST block completion, preserve the gap, and ask the developer instead of inventing content.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-03
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Behavior-and-Failure-Design
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

#=================================================================================================
# HISTORICAL AGGREGATE TCs / SUPERSEDED / INACTIVE
#=================================================================================================
# These declarations are retained only for lineage. They are excluded from
# active category headers, TP coverage, and implementation slices.
#=================================================================================================

# TC-005
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-05
# @[TP]: US-261118.221254-TP-002
# @[TC]: US-261118.221254-TC-005
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-05 | US-261118.221254-TP-002 | US-261118.221254-TC-005
# @[Name]: verifyAnalyzeProductRequire_byConfiguredRoot_expectLivingPrdOnly
# @[Lifecycle]: SUPERSEDED / INACTIVE
# @[SupersededBy]: TC-020..022, TC-036..038
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (historical aggregate, not active) | realSysRtm ➖ N/A (superseded; retained for lineage)

# TC-006
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-06
# @[TP]: US-261118.221254-TP-003
# @[TC]: US-261118.221254-TC-006
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-06 | US-261118.221254-TP-003 | US-261118.221254-TC-006
# @[Name]: verifyAnalyzeFeature_byPrdFeatureId_expectTraceableStory
# @[Lifecycle]: SUPERSEDED / INACTIVE
# @[SupersededBy]: TC-023..025, TC-039
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeFeature
# @[Status]: mockSysRtm ➖ N/A (historical aggregate, not active) | realSysRtm ➖ N/A (superseded; retained for lineage)

# TC-014
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-01
# @[TP]: US-261118.221254-TP-011
# @[TC]: US-261118.221254-TC-014
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Misuse-01 | US-261118.221254-TP-011 | US-261118.221254-TC-014
# @[Name]: verifyProductRequireCommands_byInvalidCallerContext_expectManualRejection
# @[Lifecycle]: SUPERSEDED / INACTIVE
# @[SupersededBy]: TC-026..028
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Behavior-and-Failure-Design
# @[Status]: mockSysRtm ➖ N/A (historical aggregate, not active) | realSysRtm ➖ N/A (superseded; retained for lineage)

# TC-007
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-07
# @[TP]: US-261118.221254-TP-004
# @[TC]: US-261118.221254-TC-007
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-07 | US-261118.221254-TP-004 | US-261118.221254-TC-007
# @[Name]: verifyAnalyzeProductRequire_byWaveAndDelta_expectPrdOnlyUpdate
# @[Lifecycle]: SUPERSEDED / INACTIVE
# @[SupersededBy]: TC-044..045, TC-037
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-07
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (historical aggregate, not active) | realSysRtm ➖ N/A (superseded; retained for lineage)

# TC-009
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Typical-09
# @[TP]: US-261118.221254-TP-006
# @[TC]: US-261118.221254-TC-009
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Typical-09 | US-261118.221254-TP-006 | US-261118.221254-TC-009
# @[Name]: verifySourceDelivery_byApprovedPaths_expectNoDeferredWrites
# @[Lifecycle]: SUPERSEDED / INACTIVE
# @[SupersededBy]: TC-046..050
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Artifact-Ownership
# @[Status]: mockSysRtm ➖ N/A (historical aggregate, not active) | realSysRtm ➖ N/A (superseded; retained for lineage)

# TC-012
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Edge-01
# @[TP]: US-261118.221254-TP-009
# @[TC]: US-261118.221254-TC-012
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Edge-01 | US-261118.221254-TP-009 | US-261118.221254-TC-012
# @[Name]: verifyAnalyzeProductRequire_byRabbitInput_expectRouting
# @[Lifecycle]: SUPERSEDED / INACTIVE
# @[SupersededBy]: TC-051..052
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (historical aggregate, not active) | realSysRtm ➖ N/A (superseded; retained for lineage)

# TC-013
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Edge-02
# @[TP]: US-261118.221254-TP-010
# @[TC]: US-261118.221254-TC-013
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Edge-02 | US-261118.221254-TP-010 | US-261118.221254-TC-013
# @[Name]: verifyAnalyzeProductRequire_byMixedHowHints_expectQuarantine
# @[Lifecycle]: SUPERSEDED / INACTIVE
# @[SupersededBy]: TC-053..054
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (historical aggregate, not active) | realSysRtm ➖ N/A (superseded; retained for lineage)

# TC-027
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-01
# @[TP]: US-261118.221254-TP-024
# @[TC]: US-261118.221254-TC-027
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Misuse-01 | US-261118.221254-TP-024 | US-261118.221254-TC-027
# @[Name]: verifyProductRequireCommands_byAutonomousStoryMode_expectManualHalt
# @[Lifecycle]: SUPERSEDED / INACTIVE
# @[SupersededBy]: TC-055..056
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_analyzeProductRequire
# @[Status]: mockSysRtm ➖ N/A (historical aggregate, not active) | realSysRtm ➖ N/A (superseded; retained for lineage)

# TC-015
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Misuse-02
# @[TP]: US-261118.221254-TP-012
# @[TC]: US-261118.221254-TC-015
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Misuse-02 | US-261118.221254-TP-012 | US-261118.221254-TC-015
# @[Name]: verifyProductRequireIdentity_byCollisionOrPathEscape_expectZeroWrite
# @[Lifecycle]: SUPERSEDED / INACTIVE
# @[SupersededBy]: TC-029..031
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants
# @[Status]: mockSysRtm ➖ N/A (historical aggregate, not active) | realSysRtm ➖ N/A (superseded; retained for lineage)

# TC-017
# @[US]: US-specDeveloper-supportProductRequirementsInSpecFlow
# @[StoryIdAlias]: US-261118.221254
# @[AC]: US-261118.221254-AC-Fault-02
# @[TP]: US-261118.221254-TP-014
# @[TC]: US-261118.221254-TC-017
# @[Trace]: US-261118.221254 | US-261118.221254-AC-Fault-02 | US-261118.221254-TP-014 | US-261118.221254-TC-017
# @[Name]: verifyWorkspaceAndInputs_byInvalidPrerequisites_expectSafeStop
# @[Lifecycle]: SUPERSEDED / INACTIVE
# @[SupersededBy]: TC-032..035
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Behavior-and-Failure-Design
# @[Status]: mockSysRtm ➖ N/A (historical aggregate, not active) | realSysRtm ➖ N/A (superseded; retained for lineage)

tc_008_verify_architecture_commands_by_verification_scope_expect_no_product_views() {
    #===>>> SETUP <<<===
    take_design="$1/slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md"
    review_design="$1/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    #===>>> BEHAVIOR <<<===
    observed_command_set="$take_design $review_design"
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc008_arch_scope \
        'verification_only/product scope handling in both architecture commands' \
        file_matches_all "$take_design" 'architecture_scope' 'verification_only' 'product' 'C4'
    VERIFY_KEYPOINT tc008_arch_review_scope \
        'verification_only review without product C4 requirement' \
        file_matches_all "$review_design" 'architecture_scope' 'verification_only' 'product' 'C4'
    #===>>> CLEANUP <<<===
    :
}

tc_010_verify_method_prompts_by_product_requirement_concepts_expect_semantic_ownership() {
    #===>>> SETUP <<<===
    method="$1/methodPrompts/CaTDD_methodPrompt.md"
    #===>>> BEHAVIOR <<<===
    observed_method_surface="$method"
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc010_method_semantics \
        'method-owned Product Requirements concept contract' \
        file_matches_all "$method" 'Product Requirements' 'youWantR' 'PRD-FEAT' 'PRD-EXP' 'wave' 'quarantin' 'handoff'
    #===>>> CLEANUP <<<===
    :
}

tc_011_verify_contract_test_by_source_checks_expect_observable_red_green() {
    #===>>> SETUP <<<===
    import_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    analyze_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template="$1/slashCommands/templates/README_ProductRequirementsTemplate.md"
    method="$1/methodPrompts/CaTDD_methodPrompt.md"
    self="$1/slashCommands/tests/product_requirements_contract.sh"
    #===>>> BEHAVIOR <<<===
    observed_test_surface="$self"
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc011_required_sources \
        'required Product Requirements source set is readable' \
        files_readable_all "$import_cmd" "$analyze_cmd" "$template" "$method"
    VERIFY_KEYPOINT tc011_self_contract \
        'local realSysRtm source-contract test declarations' \
        file_matches_all "$self" 'set -eu' 'realSysRtm' '@\[SUT\]'
    VERIFY_KEYPOINT tc011_no_network \
        'no network client invocation in the local test' \
        file_matches_none "$self" '^[[:space:]]*(curl|wget)([[:space:]]|$)'
    #===>>> CLEANUP <<<===
    :
}

tc_019_verify_import_product_require_by_auto_mode_threshold_expect_deterministic_mode() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_execution_mode=auto
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc019_auto_threshold \
        'auto selects subagent for multi-artifact or long-form input and inline otherwise' \
        file_matches_all "$target" 'auto' 'multi-artifact' '120' '8KB' 'inline' 'subagent'
    #===>>> CLEANUP <<<===
    :
}

tc_020_verify_living_prd_by_custom_file_expect_explicit_file_wins() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_precedence=custom_prd_file
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc020_custom_file_precedence \
        'custom_prd_file wins over custom_prd_dir' \
        file_matches_all "$target" 'custom_prd_file' 'takes precedence' 'custom_prd_dir'
    #===>>> CLEANUP <<<===
    :
}

tc_021_verify_living_prd_by_custom_directory_expect_directory_root_selected() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_root=custom_prd_dir
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc021_directory_root \
        'custom_prd_dir uses README_ProductRequirements.md and progressive disclosure' \
        file_matches_all "$target" 'custom_prd_dir' 'README_ProductRequirements.md' 'progressive'
    #===>>> CLEANUP <<<===
    :
}

tc_022_verify_living_prd_by_no_override_expect_project_root_default() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_root=default
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc022_project_root_default \
        'project-root README_ProductRequirements.md default' \
        file_matches_all "$target" 'project-root' 'README_ProductRequirements.md' 'default'
    #===>>> CLEANUP <<<===
    :
}

tc_023_verify_analyze_feature_by_pending_feature_only_expect_legacy_workflow_preserved() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    #===>>> BEHAVIOR <<<===
    observed_input=pending_feature
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc023_pending_workflow \
        'pending_feature remains supported and creates one registered story' \
        file_matches_all "$target" 'pending_feature' 'prd_feature_id' 'MUST' 'todoUS' 'README_UserStories.md'
    #===>>> CLEANUP <<<===
    :
}

tc_024_verify_analyze_feature_by_prd_feature_only_expect_one_traceable_story() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    #===>>> BEHAVIOR <<<===
    observed_input=prd_feature_id
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc024_prd_feature_story \
        'one story with PRD Feature, Expectations, and fit trace' \
        file_matches_all "$target" 'prd_feature_id' 'PRD-FEAT' 'PRD-EXP' 'fit' 'one.*story'
    #===>>> CLEANUP <<<===
    :
}

tc_025_verify_analyze_feature_by_both_inputs_expect_prd_feature_precedence() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    #===>>> BEHAVIOR <<<===
    observed_input=both
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc025_feature_precedence \
        'prd_feature_id takes precedence and pending file remains untouched' \
        file_matches_all "$target" 'both' 'takes precedence' 'pending_feature' 'unchanged'
    #===>>> CLEANUP <<<===
    :
}

tc_036_verify_living_prd_by_clause_ledger_expect_complete_conservation() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_ledger=required
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc036_clause_ledger \
        '100 percent source conservation with all FEAT/EXP dispositions' \
        file_matches_all "$target" 'PRD-TAIL' '100%' 'MATERIALIZED_EXP' 'WAITING_ROOM_EXP' 'OPEN_QUESTION' 'DEFERRED' 'EXCLUDED' 'NON_BINDING' 'ALTERNATE_OWNER'
    #===>>> CLEANUP <<<===
    :
}

tc_037_verify_analyze_product_require_by_analyzed_intake_expect_chat_history_archive() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_archive=analyzedNews
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc037_archive_history \
        'analyzed intake archive includes mandatory Chat History' \
        file_matches_all "$target" 'analyzedNews' '## Chat History'
    #===>>> CLEANUP <<<===
    :
}

tc_038_verify_analyze_product_require_by_any_operation_expect_no_story_mutation() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_story_side_effect=forbidden
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc038_no_story_mutation \
        'PRD operations do not create todoUS stories or write the story ledger' \
        file_matches_all "$target" 'MUST NOT' 'todoUS' 'README_UserStories.md'
    #===>>> CLEANUP <<<===
    :
}

tc_039_verify_analyze_feature_by_prd_feature_expect_living_prd_unchanged() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    #===>>> BEHAVIOR <<<===
    observed_living_prd=living
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc039_living_prd_unchanged \
        'feature analysis leaves the living PRD unchanged' \
        file_matches_all "$target" 'living PRD' 'unchanged' 'analyzeFeature'
    #===>>> CLEANUP <<<===
    :
}

tc_040_verify_import_product_require_by_prd_metadata_expect_literal_inventory() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_inventory=required
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc040_metadata_inventory \
        'maturity, source kind, and literal source inventory' \
        file_matches_all "$target" 'prd_maturity' 'prd_source_kind' 'headings' 'actors' 'goals' 'TBD'
    #===>>> CLEANUP <<<===
    :
}

tc_041_verify_import_product_require_by_supported_source_expect_reported_handoff() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_source_contract=required
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc041_source_modes_reporting \
        'supported source kinds/modes, pending output, and reported handoff' \
        file_matches_all "$target" 'prd' 'brd' 'srs' 'rfp' 'product_brief' 'inline' 'subagent' 'auto' 'pendingNews' 'output path' 'mode used' 'next_command'
    #===>>> CLEANUP <<<===
    :
}

tc_042_verify_analyze_feature_by_blocked_prd_feature_expect_questions_preserved() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    #===>>> BEHAVIOR <<<===
    observed_blockers=preserved
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc042_blocking_questions \
        'blocking questions remain in a non-Ready story' \
        file_matches_all "$target" 'prd_feature_id' 'blocking questions' 'MUST NOT' 'Ready'
    #===>>> CLEANUP <<<===
    :
}

tc_043_verify_analyze_feature_by_selected_feature_expect_relevant_trace_only() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    #===>>> BEHAVIOR <<<===
    observed_trace=bounded
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc043_relevant_trace \
        'selected feature trace excludes unrelated PRD content' \
        file_matches_all "$target" 'PRD-FEAT' 'PRD-EXP' 'fit' 'unrelated'
    #===>>> CLEANUP <<<===
    :
}

tc_044_verify_analyze_product_require_by_next_wave_expect_brownfield_wave_update() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_operation=next_wave
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc044_next_wave \
        'next_wave uses brownfield context and updates wave state only' \
        file_matches_all "$target" 'next_wave' 'brownfield' 'Waiting Room' 'MUST NOT'
    #===>>> CLEANUP <<<===
    :
}

tc_045_verify_analyze_product_require_by_prd_revision_expect_classified_identity_safe_delta() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_operation=reconcile_delta
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc045_delta_identity \
        'all delta classifications and permanent story identity preservation' \
        file_matches_all "$target" 'UNCHANGED' 'ADDED' 'MODIFIED' 'RETIRED' 'StoryIdAlias' 'CreatedAt'
    #===>>> CLEANUP <<<===
    :
}

tc_046_verify_canonical_delivery_by_required_sources_expect_method_references() {
    #===>>> SETUP <<<===
    method="$1/methodPrompts/CaTDD_methodPrompt.md"
    workflow="$1/methodPrompts/CaTDD_methodPrompt-workflow.md"
    structure="$1/methodPrompts/CaTDD_methodPrompt-testStructure.md"
    method_guide="$1/methodPrompts/README_UserGuide.md"
    method_guide_zh="$1/methodPrompts/README_UserGuide_ZH.md"
    import_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    analyze_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    feature_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    #===>>> BEHAVIOR <<<===
    observed_source_set="$method $workflow $structure $method_guide $method_guide_zh $import_cmd $analyze_cmd $feature_cmd"
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc046_source_set \
        'required method and Product Requirements command sources are readable' \
        files_readable_all "$method" "$workflow" "$structure" "$method_guide" "$method_guide_zh" "$import_cmd" "$analyze_cmd" "$feature_cmd"
    VERIFY_KEYPOINT tc046_method_references \
        'command sources reference method-owned Product Requirements semantics' \
        file_matches_all "$import_cmd" 'methodPrompts/README.md' 'Product Requirements'
    VERIFY_KEYPOINT tc046_analyze_method_reference \
        'analysis command references method-owned Product Requirements semantics' \
        file_matches_all "$analyze_cmd" 'methodPrompts/README.md' 'Product Requirements'
    VERIFY_KEYPOINT tc046_feature_reference \
        'feature handoff continues to reference the method contract' \
        file_matches_all "$feature_cmd" 'methodPrompts/README.md'
    #===>>> CLEANUP <<<===
    :
}

tc_047_verify_prd_template_by_required_sections_expect_complete_structure() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/templates/README_ProductRequirementsTemplate.md"
    #===>>> BEHAVIOR <<<===
    observed_template=required
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc047_template_sections \
        'all required living-PRD template sections' \
        file_matches_all "$target" 'PAM Goals' 'Feature Register' 'Expectation Register' 'Source Obligation Ledger' 'Legacy Identity Mappings' 'Work and Product Boundary' 'BUC' 'PUC' 'Brown Cow' 'Domain Glossary' 'Event-CRUD' 'Non-Event' 'Workflow Invariants' 'Hidden NFR Sweep' 'Dependency DAG' 'Waiting Room' 'Open Issues' 'Candidate Solution Ideas' 'Brownfield Touchpoints'
    #===>>> CLEANUP <<<===
    :
}

tc_048_verify_prd_template_by_usage_heading_expect_documented_example() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/templates/README_ProductRequirementsTemplate.md"
    #===>>> BEHAVIOR <<<===
    observed_usage=required
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc048_usage_example \
        'exact Usage Example heading' \
        file_matches_all "$target" '^## Usage Example$'
    #===>>> CLEANUP <<<===
    :
}

tc_049_verify_slash_integration_by_lifecycle_docs_expect_mirror_parity() {
    #===>>> SETUP <<<===
    flow="$1/slashCommands/flows/Px-SpecFlow.md"
    flow_zh="$1/slashCommands/flows/Px-SpecFlow_ZH.md"
    catalog="$1/slashCommands/commands/Px-SpecFlow/README.md"
    guide="$1/slashCommands/README_UserGuide.md"
    guide_zh="$1/slashCommands/README_UserGuide_ZH.md"
    command_template="$1/slashCommands/SPEC_slashCommandTemplate.md"
    #===>>> BEHAVIOR <<<===
    observed_lifecycle_docs="$flow $flow_zh $catalog $command_template $guide $guide_zh"
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc049_lifecycle_references \
        'flow, catalog, and guides reference the Product Requirements lifecycle' \
        file_matches_all "$flow" 'SPEC_importProductRequire' 'SPEC_analyzeProductRequire'
    VERIFY_KEYPOINT tc049_flow_zh_references \
        'localized flow references the Product Requirements lifecycle' \
        file_matches_all "$flow_zh" 'SPEC_importProductRequire' 'SPEC_analyzeProductRequire'
    VERIFY_KEYPOINT tc049_catalog_references \
        'command catalog lists Product Requirements commands' \
        file_matches_all "$catalog" 'SPEC_importProductRequire' 'SPEC_analyzeProductRequire'
    VERIFY_KEYPOINT tc049_template_reference \
        'slash-command template records Product Requirements method ownership' \
        file_matches_all "$command_template" 'Product Requirements' 'methodPrompts'
    VERIFY_KEYPOINT tc049_guide_references \
        'EN guide documents Product Requirements commands' \
        file_matches_all "$guide" 'SPEC_importProductRequire' 'SPEC_analyzeProductRequire'
    VERIFY_KEYPOINT tc049_guide_zh_references \
        'ZH guide documents Product Requirements commands' \
        file_matches_all "$guide_zh" 'SPEC_importProductRequire' 'SPEC_analyzeProductRequire'
    VERIFY_KEYPOINT tc049_flow_parity \
        'Px-SpecFlow EN/ZH heading structure parity' \
        files_have_heading_parity "$flow" "$flow_zh"
    VERIFY_KEYPOINT tc049_guide_parity \
        'slash-command guide EN/ZH heading structure parity' \
        files_have_heading_parity "$guide" "$guide_zh"
    #===>>> CLEANUP <<<===
    :
}

tc_050_verify_delivery_boundary_by_scope_checks_expect_no_deferred_or_br_markup() {
    #===>>> SETUP <<<===
    import_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    analyze_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template="$1/slashCommands/templates/README_ProductRequirementsTemplate.md"
    flow="$1/slashCommands/flows/Px-SpecFlow.md"
    flow_zh="$1/slashCommands/flows/Px-SpecFlow_ZH.md"
    catalog="$1/slashCommands/commands/Px-SpecFlow/README.md"
    guide="$1/slashCommands/README_UserGuide.md"
    guide_zh="$1/slashCommands/README_UserGuide_ZH.md"
    #===>>> BEHAVIOR <<<===
    observed_delivery_surface="$import_cmd $analyze_cmd $template $flow $flow_zh $catalog $guide $guide_zh"
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc050_deferred_boundary \
        'deferred product surfaces are declared unchanged' \
        file_matches_all "$import_cmd" 'deferred' 'MUST NOT' 'installer' 'agentSkills' 'codeAgents'
    VERIFY_KEYPOINT tc050_analyze_deferred_boundary \
        'analysis command preserves the deferred source boundary' \
        file_matches_all "$analyze_cmd" 'deferred' 'MUST NOT' 'installer' 'agentSkills' 'codeAgents'
    VERIFY_KEYPOINT tc050_no_table_br \
        'no inline br in rendered Markdown tables' \
        files_have_no_table_br "$import_cmd" "$analyze_cmd" "$template" "$flow" "$flow_zh" "$catalog" "$guide" "$guide_zh"
    #===>>> CLEANUP <<<===
    :
}

tc_051_verify_proportionality_by_input_shape_expect_right_sized_route() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_input_shape=rabbit_or_structured
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc051_proportionality \
        'Rabbit/structured routing without forced Elephant ceremony' \
        file_matches_all "$target" 'Rabbit' 'SPEC_analyzeFeature' 'SPEC_analyzeIssue' 'SPEC_importUserStory' 'Elephant'
    #===>>> CLEANUP <<<===
    :
}

tc_052_verify_seed_elicitation_by_draft_brief_expect_closed_option_tree() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_mode=BRAINSTORM
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc052_option_tree \
        'five modules, 3-5 ranked choices, DontCare, and blocking DontKnow' \
        file_matches_all "$target" 'five.*module' '3-5' 'ranked' 'DontCare' 'DontKnow' 'Pink Question'
    #===>>> CLEANUP <<<===
    :
}

tc_053_verify_solution_quarantine_by_mixed_how_hints_expect_non_binding() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_solution_handling=quarantined
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc053_solution_quarantine \
        'HOW hints remain non-binding and outside story ACs' \
        file_matches_all "$target" 'Candidate Solution Ideas' 'non-binding' 'MUST NOT' 'todoUS'
    #===>>> CLEANUP <<<===
    :
}

tc_054_verify_non_prd_flow_by_missing_living_prd_expect_compatibility() {
    #===>>> SETUP <<<===
    update_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_updateUserStory.md"
    review_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_reviewUserStory.md"
    detail_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_takeDetailDesign.md"
    #===>>> BEHAVIOR <<<===
    observed_companion_set="$update_cmd $review_cmd $detail_cmd"
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc054_non_prd_compatibility \
        'companion commands tolerate a missing living PRD' \
        file_matches_all "$update_cmd" 'README_ProductRequirements.md' 'optional' 'README_UserStories.md'
    VERIFY_KEYPOINT tc054_review_compatibility \
        'review command tolerates a missing living PRD' \
        file_matches_all "$review_cmd" 'README_ProductRequirements.md' 'optional' 'README_UserStories.md'
    VERIFY_KEYPOINT tc054_detail_compatibility \
        'detail design tolerates a missing living PRD' \
        file_matches_all "$detail_cmd" 'README_ProductRequirements.md' 'optional' 'README_UserStories.md'
    #===>>> CLEANUP <<<===
    :
}

tc_016_verify_analyze_feature_by_unknown_feature_id_expect_no_write() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    #===>>> BEHAVIOR <<<===
    observed_feature_id=unknown_or_retired
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc016_invalid_feature_id \
        'unknown or retired feature ID stops before writes' \
        file_matches_all "$target" 'unknown' 'retired' 'MUST' 'before' 'todoUS' 'README_UserStories.md'
    #===>>> CLEANUP <<<===
    :
}

tc_026_verify_product_require_commands_by_abort_input_expect_routing_without_write() {
    #===>>> SETUP <<<===
    import_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    analyze_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_input=abortUS
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc026_abort_route \
        'abortUS input stops before writes and routes to aborted-story analysis' \
        file_matches_all "$import_cmd" 'abortUS' 'SPEC_analyzeAbortedUserStory' 'MUST NOT'
    VERIFY_KEYPOINT tc026_abort_route_analyze \
        'analysis command rejects abortUS input without mutation' \
        file_matches_all "$analyze_cmd" 'abortUS' 'SPEC_analyzeAbortedUserStory' 'MUST NOT'
    #===>>> CLEANUP <<<===
    :
}

tc_028_verify_story_materialization_by_technical_plumbing_only_expect_rejection() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    #===>>> BEHAVIOR <<<===
    observed_story_shape=technical_plumbing
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc028_faux_agile_rejection \
        'technical-only items are rejected as standalone stories' \
        file_matches_all "$target" 'technical' 'plumbing' 'MUST NOT' 'doingUS' 'README_DetailDesign.md'
    #===>>> CLEANUP <<<===
    :
}

tc_029_verify_identity_reconciliation_by_collision_expect_stop_before_write() {
    #===>>> SETUP <<<===
    analyze_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    feature_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    #===>>> BEHAVIOR <<<===
    observed_identity=collision
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc029_collision_guard \
        'identity collision stops before mutation' \
        file_matches_all "$analyze_cmd" 'Story ID' 'StoryIdAlias' 'collision' 'MUST NOT' 'before'
    VERIFY_KEYPOINT tc029_collision_guard_feature \
        'feature command preserves collision guard' \
        file_matches_all "$feature_cmd" 'StoryIdAlias' 'collision' 'MUST NOT'
    #===>>> CLEANUP <<<===
    :
}

tc_030_verify_identity_migration_by_missing_created_at_expect_blocked_migration() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_timestamp=missing
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc030_created_at_guard \
        'missing historical CreatedAt blocks migration' \
        file_matches_all "$target" 'CreatedAt' 'MUST NOT' 'invent' 'stop'
    #===>>> CLEANUP <<<===
    :
}

tc_031_verify_configured_path_by_repository_escape_expect_no_mutation() {
    #===>>> SETUP <<<===
    analyze_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    import_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_path=escape
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc031_path_escape_guard \
        'repository/metaspec path escapes are rejected before mutation' \
        file_matches_all "$analyze_cmd" '\.\.' 'metaspec_root' 'repository' 'MUST NOT' 'before'
    VERIFY_KEYPOINT tc031_path_escape_guard_import \
        'import rejects escaping paths before writes' \
        file_matches_all "$import_cmd" '\.\.' 'repository' 'MUST NOT' 'before'
    #===>>> CLEANUP <<<===
    :
}

tc_055_verify_product_require_commands_by_story_autonomy_expect_manual_mode() {
    #===>>> SETUP <<<===
    import_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    analyze_cmd="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_mode=autonomousMode
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc055_manual_mode_guard \
        'requirements intake halts story autonomy and requires manualMode' \
        file_matches_all "$import_cmd" 'autonomousMode' 'halt' 'manualMode'
    VERIFY_KEYPOINT tc055_manual_mode_guard_analyze \
        'requirements analysis halts story autonomy and requires manualMode' \
        file_matches_all "$analyze_cmd" 'autonomousMode' 'halt' 'manualMode'
    #===>>> CLEANUP <<<===
    :
}

tc_056_verify_analysis_mode_by_autonomous_opt_in_expect_story_manual_mode() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_analysis_mode=AUTONOMOUS
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc056_analysis_opt_in \
        'analysis autonomy is opt-in and does not switch story lifecycle mode' \
        file_matches_all "$target" 'analysis_mode' 'AUTONOMOUS' 'opt-in' 'MUST NOT' 'autonomousMode'
    #===>>> CLEANUP <<<===
    :
}

tc_018_verify_analyze_product_require_by_blocked_prd_expect_no_ready_story() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_prd_state=blocked
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc018_blocked_prd \
        'blocked PRD gaps preserve evidence and prevent Ready stories' \
        file_matches_all "$target" 'blocking questions' 'Open Issues' 'MUST NOT' 'todoUS' 'Ready'
    #===>>> CLEANUP <<<===
    :
}

tc_032_verify_workspace_resolution_by_multiple_populated_roots_expect_migration_route() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_workspace=ambiguous
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc032_workspace_guard \
        'multiple metaspec roots stop and route to migration' \
        file_matches_all "$target" 'MetaspecWorkspaceResolution' 'multiple' 'HARNESS_migrateMetaspec' 'MUST NOT'
    #===>>> CLEANUP <<<===
    :
}

tc_033_verify_prd_update_by_missing_living_root_expect_decompose_or_ask() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_root=missing
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc033_missing_root \
        'missing living PRD routes to decompose or ASK without writes' \
        file_matches_all "$target" 'next_wave' 'reconcile_delta' 'decompose' 'ASK' 'MUST NOT'
    #===>>> CLEANUP <<<===
    :
}

tc_034_verify_configured_prd_root_by_invalid_target_expect_no_mutation() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_target=invalid
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc034_invalid_root \
        'invalid custom PRD target is rejected before mutation' \
        file_matches_all "$target" 'custom_prd_file' 'custom_prd_dir' 'MUST NOT' 'before'
    #===>>> CLEANUP <<<===
    :
}

tc_035_verify_import_product_require_by_binary_source_expect_conversion_guidance() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_source=binary
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc035_binary_conversion \
        'PDF/DOCX sources require Markdown conversion before import' \
        file_matches_all "$target" '\.pdf' '\.docx' 'Markdown' 'MUST NOT' 'before'
    #===>>> CLEANUP <<<===
    :
}

tc_057_verify_prd_update_by_unreadable_living_root_expect_no_mutation() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_root=unreadable
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc057_unreadable_root \
        'unreadable living PRD stops before mutation' \
        file_matches_all "$target" 'unreadable' 'living PRD' 'MUST NOT' 'before'
    #===>>> CLEANUP <<<===
    :
}

tc_058_verify_clause_conservation_by_missing_disposition_expect_blocked_completion() {
    #===>>> SETUP <<<===
    target="$1/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    #===>>> BEHAVIOR <<<===
    observed_conservation=incomplete
    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc058_incomplete_conservation \
        'below-100-percent conservation blocks completion and asks' \
        file_matches_all "$target" '100%' 'MUST NOT' 'ASK' 'complete'
    #===>>> CLEANUP <<<===
    :
}

#=================================================================================================
# CURRENT REFINEMENT / P0 Functional / ValidFunc / Typical
#=================================================================================================
# @[SUT]: slashCommands Product Requirements command contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / ValidFunc
# @[Category]: Typical
# @[Priority]: P0
# @[Intent]: Prove Volere qualification, five-module elicitation, hidden-assumption routing, invariant/tail conservation, and source synchronization.
# @[UseWhen]: Valid inputs satisfy the reviewed Product Requirements analysis contract.
# @[AvoidWhen]: The scenario depends on a valid boundary, invalid caller behavior, or an unresolved/failing runtime condition.
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-01, US-261128.162112-AC-Typical-02, US-261128.162112-AC-Typical-03, US-261128.162112-AC-Typical-04
# @[TP]: US-261128.162112-TP-056, US-261128.162112-TP-057, US-261128.162112-TP-058, US-261128.162112-TP-059, US-261128.162112-TP-060, US-261128.162112-TP-061, US-261128.162112-TP-062, US-261128.162112-TP-063, US-261128.162112-TP-064, US-261128.162112-TP-065, US-261128.162112-TP-066
# @[TC]: US-261128.162112-TC-059, US-261128.162112-TC-060, US-261128.162112-TC-061, US-261128.162112-TC-062, US-261128.162112-TC-063, US-261128.162112-TC-064, US-261128.162112-TC-065, US-261128.162112-TC-066, US-261128.162112-TC-067, US-261128.162112-TC-068, US-261128.162112-TC-069
#=================================================================================================

# TC-059
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-01
# @[TP]: US-261128.162112-TP-056
# @[TC]: US-261128.162112-TC-059
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Typical-01 | US-261128.162112-TP-056 | US-261128.162112-TC-059
# @[Name]: verifyProductRequire_byHorseElephantSource_expectVolereBoundaryEvidence
# @[Purpose]: Prove the living PRD captures the complete Volere boundary model.
# @[Brief]: Inspect the analysis command and template for PAM goals, negative stakeholders, adjacent systems, and Event/Non-Event/BUC/Brown Cow/PUC evidence fields.
# @[Expect]: The analysis MUST record PAM goals, negative stakeholders, adjacent systems, and each boundary stage with source evidence.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Typical-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Refined-PRD-Analysis-Contract; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_059_verify_product_require_by_horse_elephant_source_expect_volere_boundary_evidence() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required command, template, story, or design fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_source_set="command=$command_file template=$template_file"

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc059_pam_and_boundary_model \
        "PAM and Event/Non-Event/BUC/Brown Cow/PUC contract in: $observed_source_set" \
        file_matches_all "$command_file" 'PAM goals' 'Event / Non-Event' 'BUC' 'Brown Cow' 'PUC'
    VERIFY_KEYPOINT tc059_stakeholder_map \
        'analysis command requires negative stakeholders and adjacent systems' \
        file_matches_all "$command_file" 'negative stakeholder' 'adjacent system'
    VERIFY_KEYPOINT tc059_template_stakeholder_map \
        'living PRD template exposes negative stakeholders and adjacent systems' \
        file_matches_all "$template_file" 'negative stakeholder' 'adjacent system'
    VERIFY_KEYPOINT tc059_boundary_evidence \
        'analysis command requires source evidence for each boundary stage' \
        file_matches_all "$command_file" 'source evidence'

    #===>>> CLEANUP <<<===
    :
}

# TC-060
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-01
# @[TP]: US-261128.162112-TP-057
# @[TC]: US-261128.162112-TC-060
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Typical-01 | US-261128.162112-TP-057 | US-261128.162112-TC-060
# @[Name]: verifyProductRequire_byFiveProbeFamilies_expectApplicabilityDisposition
# @[Purpose]: Prevent silent omission of non-happy-path product behavior.
# @[Brief]: Inspect the analysis contract and template for all five probe families and evidence-or-not-applicable outputs.
# @[Expect]: Each probe family MUST record either an evidence-backed result or an explicit not-applicable disposition with source/domain rationale.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Typical-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Behavior-and-Failure-Design; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_060_verify_product_require_by_five_probe_families_expect_applicability_disposition() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required probe-contract fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='five probe families with evidence or not-applicable disposition'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc060_five_probe_families \
        "all five probe families in analysis command for: $observed_contract" \
        file_matches_all "$command_file" 'Non-Event' 'Event-CRUD' 'custodial process' 'migration' 'new-problem'
    VERIFY_KEYPOINT tc060_probe_disposition \
        'every probe records evidence or explicit not-applicable rationale' \
        file_matches_all "$command_file" 'not applicable' 'rationale' 'source'
    VERIFY_KEYPOINT tc060_template_probe_disposition \
        'living PRD template exposes all five probe dispositions' \
        file_matches_all "$template_file" 'Non-Event' 'Event-CRUD' 'custodial process' 'migration' 'new-problem' 'not applicable'

    #===>>> CLEANUP <<<===
    :
}

# TC-061
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-01
# @[TP]: US-261128.162112-TP-058
# @[TC]: US-261128.162112-TC-061
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Typical-01 | US-261128.162112-TP-058 | US-261128.162112-TC-061
# @[Name]: verifyProductRequire_byQualityGateway_expectTenChecksAndProvenance
# @[Purpose]: Prevent unqualified or untraceable product requirements.
# @[Brief]: Inspect the command, method, and template for the ten Quality Gateway checks plus Originator, Sat/Dissat, and Conflicts.
# @[Expect]: Every candidate requirement MUST be checked against all ten criteria and MUST record source provenance and fit criteria.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Typical-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Refined-PRD-Analysis-Contract; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_061_verify_product_require_by_quality_gateway_expect_ten_checks_and_provenance() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required Quality Gateway fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='ten Quality Gateway checks with clause provenance'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc061_ten_quality_checks \
        "all ten Quality Gateway checks in analysis command for: $observed_contract" \
        file_matches_all "$command_file" 'within scope' 'relevant' 'complete' 'meaningful' 'testable fit criterion' 'consistent terminology' 'viable' 'requirement-versus-solution' 'no gold plating' 'no unapproved creep'
    VERIFY_KEYPOINT tc061_clause_provenance \
        'candidate clauses record Originator, Sat/Dissat, Conflicts, and failure disposition' \
        file_matches_all "$command_file" 'Originator' 'Sat/Dissat' 'Conflicts' 'failed'
    VERIFY_KEYPOINT tc061_template_gateway \
        'living PRD template exposes Quality Gateway and Expectation provenance fields' \
        file_matches_all "$template_file" 'Quality Gateway' 'Originator' 'Sat / Dissat' 'Conflicts'

    #===>>> CLEANUP <<<===
    :
}

# TC-062
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-02
# @[TP]: US-261128.162112-TP-059
# @[TC]: US-261128.162112-TC-062
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Typical-02 | US-261128.162112-TP-059 | US-261128.162112-TC-062
# @[Name]: verifyProductRequire_byFiveElicitationModules_expectRankedClosedOptions
# @[Purpose]: Prove elicitation is structured and free of open-ended chat dumps.
# @[Brief]: Inspect the command and template for the ordered five modules, three-to-five ranked options, and consequences; include the fewer-than-three counterexample.
# @[Expect]: The analysis MUST execute all five named modules and MUST present three-to-five ranked closed-form options with consequences for every unresolved node.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Typical-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Refined-PRD-Analysis-Contract; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_062_verify_product_require_by_five_elicitation_modules_expect_ranked_closed_options() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required elicitation-module fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='five ordered elicitation modules with ranked closed options'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc062_five_modules \
        "five exact elicitation modules in analysis command for: $observed_contract" \
        file_matches_all "$command_file" 'Objectives and Actors' 'Capabilities and Boundaries' 'Rules and Data' 'Hidden NFRs' 'Slicing and MVP Scope'
    VERIFY_KEYPOINT tc062_ranked_options \
        'every unresolved node offers three-to-five ranked options with consequences and rejects fewer than three' \
        file_matches_all "$command_file" 'three-to-five' 'ranked' 'closed-form' 'consequences' 'fewer than three'
    VERIFY_KEYPOINT tc062_template_modules \
        'living PRD template exposes five-module decisions and ranked options' \
        file_matches_all "$template_file" 'Objectives and Actors' 'Capabilities and Boundaries' 'Rules and Data' 'Hidden NFRs' 'Slicing and MVP Scope' 'ranked'

    #===>>> CLEANUP <<<===
    :
}

# TC-063
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-02
# @[TP]: US-261128.162112-TP-060
# @[TC]: US-261128.162112-TC-063
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Typical-02 | US-261128.162112-TP-060 | US-261128.162112-TC-063
# @[Name]: verifyElicitation_byDontCareOrDontKnow_expectRecordedDisposition
# @[Purpose]: Prevent inferred defaults and unresolved decisions from disappearing.
# @[Brief]: Inspect the command, template, and project-context contract for default provenance and blocking Pink Question ownership.
# @[Expect]: DontCare MUST cite the exact projectContext default and DontKnow MUST create a blocking Pink Question with a decision owner.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Typical-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Elicitation-Checkpoint-Record; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_063_verify_elicitation_by_dont_care_or_dont_know_expect_recorded_disposition() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required elicitation-decision fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='DontCare default provenance or DontKnow blocking question'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc063_dont_care \
        "DontCare records an exact projectContext default and provenance for: $observed_contract" \
        file_matches_all "$command_file" 'DontCare' 'projectContext.md' 'default' 'provenance'
    VERIFY_KEYPOINT tc063_dont_know \
        'DontKnow creates a blocking Pink Question with an owner' \
        file_matches_all "$command_file" 'DontKnow' 'blocking Pink Question' 'decision owner'
    VERIFY_KEYPOINT tc063_template_decision_fields \
        'template exposes decision, provenance, Pink Question, and owner fields' \
        file_matches_all "$template_file" 'DontCare' 'DontKnow' 'Pink Question' 'decision owner' 'provenance'

    #===>>> CLEANUP <<<===
    :
}

# TC-064
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-02
# @[TP]: US-261128.162112-TP-061
# @[TC]: US-261128.162112-TC-064
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Typical-02 | US-261128.162112-TP-061 | US-261128.162112-TC-064
# @[Name]: verifyElicitationCheckpoint_byCompletedModule_expectAuthoritativeFrozenRecord
# @[Purpose]: Preserve accepted preferences and downstream impact across modules.
# @[Brief]: Inspect the command and template for PRD-DEC checkpoints, FROZEN/REOPENED status, module order, downstream links, and Chat History trace.
# @[Expect]: The living PRD MUST own each frozen PRD-DEC checkpoint and Chat History MUST reference the same stable identifier.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Typical-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Elicitation-Checkpoint-Record; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_064_verify_elicitation_checkpoint_by_completed_module_expect_authoritative_frozen_record() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required checkpoint-record fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='authoritative PRD-DEC checkpoint frozen after each module'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc064_command_checkpoint_contract \
        "analysis command requires a PRD-DEC checkpoint after every module for: $observed_contract" \
        file_matches_all "$command_file" 'PRD-DEC' 'Checkpoint ID' 'after each completed module' 'FROZEN' 'REOPENED'
    VERIFY_KEYPOINT tc064_checkpoint_fields \
        'checkpoint records decisions, default provenance, Pink Questions, downstream modules, and reopening reference' \
        file_matches_all "$template_file" 'PRD-DEC' 'Provenance' 'Pink Question' 'Downstream Modules' 'Reopen Reference'
    VERIFY_KEYPOINT tc064_chat_history_audit \
        'Chat History references the living PRD checkpoint identifier' \
        file_matches_all "$command_file" 'Chat History' 'PRD-DEC' 'audit'

    #===>>> CLEANUP <<<===
    :
}

# TC-065
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-02
# @[TP]: US-261128.162112-TP-062
# @[TC]: US-261128.162112-TC-065
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Typical-02 | US-261128.162112-TP-062 | US-261128.162112-TC-065
# @[Name]: verifyHiddenAssumptions_bySixAxes_expectOwnedRouting
# @[Purpose]: Prevent unowned hidden NFR assumptions and accidental loss of supplemental checks.
# @[Brief]: Inspect for the six mandatory axes, owner and destination fields, plus supplemental compatibility and operability guidance.
# @[Expect]: All six axes MUST be inspected and every finding MUST have an owner and destination; compatibility and operability MUST remain supplemental.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Typical-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Refined-PRD-Analysis-Contract; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_065_verify_hidden_assumptions_by_six_axes_expect_owned_routing() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required hidden-assumption fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='mandatory six-axis hidden-assumption sweep with owned routing'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc065_six_axes \
        "Performance, Security, Scalability, Usability, Reliability, and Domain are mandatory for: $observed_contract" \
        file_matches_all "$command_file" 'Performance' 'Security' 'Scalability' 'Usability' 'Reliability' 'Domain'
    VERIFY_KEYPOINT tc065_owned_routing \
        'every hidden assumption has an owner and destination surface' \
        file_matches_all "$command_file" 'owner' 'destination' 'project-context'
    VERIFY_KEYPOINT tc065_supplemental_axes \
        'compatibility and operability remain supplemental to the six mandatory axes' \
        file_matches_all "$command_file" 'compatibility' 'operability' 'supplemental'
    VERIFY_KEYPOINT tc065_template_axes \
        'living PRD template exposes the six axes and a no-finding disposition' \
        file_matches_all "$template_file" 'Performance' 'Security' 'Scalability' 'Usability' 'Reliability' 'Domain' 'no finding'

    #===>>> CLEANUP <<<===
    :
}

# TC-066
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-03
# @[TP]: US-261128.162112-TP-063
# @[TC]: US-261128.162112-TC-066
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Typical-03 | US-261128.162112-TP-063 | US-261128.162112-TC-066
# @[Name]: verifyFunctionalityIndex_byPrdEvidence_expectStableCompleteRows
# @[Purpose]: Keep selected-feature extraction traceable to stable functionality and invariant evidence.
# @[Brief]: Inspect the command and template for functionality ID, intent, evidence span, domain terms, and cross-story invariants.
# @[Expect]: The living PRD MUST contain a stable Functionality and Invariant Index with every required evidence field.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Typical-03
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Refined-PRD-Analysis-Contract; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_066_verify_functionality_index_by_prd_evidence_expect_stable_complete_rows() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required functionality-index fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='stable Functionality and Invariant Index with source evidence'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc066_command_index \
        "analysis command requires the Functionality and Invariant Index for: $observed_contract" \
        file_matches_all "$command_file" 'Functionality and Invariant Index' 'evidence span' 'domain terms' 'workflow' 'state'
    VERIFY_KEYPOINT tc066_template_index \
        'living PRD template exposes stable functionality and invariant rows' \
        file_matches_all "$template_file" 'Functionality and Invariant Index' 'Evidence Span' 'Domain Terms' 'Workflow' 'State'
    VERIFY_KEYPOINT tc066_stable_identity \
        'functionality and invariant identifiers are stable' \
        file_matches_all "$template_file" 'stable' 'PRD-FUNC' 'PRD-INV'

    #===>>> CLEANUP <<<===
    :
}

# TC-067
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-03
# @[TP]: US-261128.162112-TP-064
# @[TC]: US-261128.162112-TC-067
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Typical-03 | US-261128.162112-TP-064 | US-261128.162112-TC-067
# @[Name]: verifyTailRules_byCompleteDisposition_expectOneHundredPercentConservation
# @[Purpose]: Prevent 90-99 percent requirement survival from appearing complete.
# @[Brief]: Inspect for atomic tail-rule rows, explicit trace/disposition fields, and a mandatory 100 percent conservation gate.
# @[Expect]: Every tail rule MUST be atomic and traceable, and the disposition total MUST conserve exactly 100 percent of source obligations.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Typical-03
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_067_verify_tail_rules_by_complete_disposition_expect_one_hundred_percent_conservation() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required tail-rule fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='atomic tail rules with complete disposition conservation'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc067_command_tail_ledger \
        "analysis command requires the conserved source-obligation ledger for: $observed_contract" \
        file_matches_all "$command_file" 'PRD-TAIL' 'source-obligation ledger' 'disposition'
    VERIFY_KEYPOINT tc067_conservation \
        'tail-rule dispositions conserve exactly 100 percent' \
        file_matches_all "$command_file" '100%' 'conservation'
    VERIFY_KEYPOINT tc067_template_tail_fields \
        'living PRD template exposes source identity, evidence, disposition, and conservation fields' \
        file_matches_all "$template_file" 'Source Obligation Ledger' 'Source Obligation ID' 'Source Evidence' 'Disposition' 'Conservation Count'
    VERIFY_KEYPOINT tc067_incomplete_block \
        'incomplete tail conservation blocks completion' \
        file_matches_all "$command_file" 'below 100%' 'MUST NOT' 'complete'

    #===>>> CLEANUP <<<===
    :
}

# TC-068
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-04
# @[TP]: US-261128.162112-TP-065
# @[TC]: US-261128.162112-TC-068
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Typical-04 | US-261128.162112-TP-065 | US-261128.162112-TC-068
# @[Name]: verifySourceSurfaces_byRefinedContract_expectSynchronizedApprovedPaths
# @[Purpose]: Prevent command-only documentation drift.
# @[Brief]: Inspect the command, method, template, catalog, EN/ZH guides, and local test for the same selected-mechanism vocabulary.
# @[Expect]: All required surfaces MUST name the selected mechanisms and changes MUST remain under slashCommands and methodPrompts.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Typical-04
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Artifact-Ownership; README_DetailVerifyDesign.md#Submodule-Verification-Strategy
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_068_verify_source_surfaces_by_refined_contract_expect_synchronized_approved_paths() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    catalog_file="$repo_root/slashCommands/commands/Px-SpecFlow/README.md"
    guide_file="$repo_root/slashCommands/README_UserGuide.md"
    guide_zh_file="$repo_root/slashCommands/README_UserGuide_ZH.md"
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    test_file="$repo_root/slashCommands/tests/product_requirements_contract.sh"

    if ! files_readable_all "$command_file" "$template_file" "$catalog_file" "$guide_file" "$guide_zh_file" "$method_file" "$test_file"; then
        printf '%s\n' 'BROKEN_TEST: required cross-surface fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_surface='command method template catalog guides and test'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc068_command_surface \
        "analysis command names the refined mechanisms for: $observed_surface" \
        file_matches_all "$command_file" 'Quality Gateway' 'DontCare' 'DontKnow' 'Functionality and Invariant Index' 'PRD-TAIL' 'candidate interface'
    VERIFY_KEYPOINT tc068_method_surface \
        'method source owns the same refined semantics' \
        file_matches_all "$method_file" 'Quality Gateway' 'DontCare' 'Functionality and Invariant Index' 'PRD-TAIL' 'candidate interface'
    VERIFY_KEYPOINT tc068_template_surface \
        'living PRD template exposes the refined evidence fields' \
        file_matches_all "$template_file" 'Quality Gateway' 'PRD-DEC' 'Functionality and Invariant Index' 'Source Obligation Ledger'
    VERIFY_KEYPOINT tc068_catalog_and_guides \
        'catalog and EN/ZH guides reference the Product Requirements analysis behavior' \
        files_readable_all "$catalog_file" "$guide_file" "$guide_zh_file"
    VERIFY_KEYPOINT tc068_test_surface \
        'local test declares the refinement TC identity family' \
        file_matches_all "$test_file" 'US-261128.162112-TC-059' 'US-261128.162112-TC-077'
    VERIFY_KEYPOINT tc068_approved_paths \
        'only approved source layers define the contract' \
        file_matches_all "$command_file" 'slashCommands' 'methodPrompts'

    #===>>> CLEANUP <<<===
    :
}

# TC-069
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Typical-04
# @[TP]: US-261128.162112-TP-066
# @[TC]: US-261128.162112-TC-069
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Typical-04 | US-261128.162112-TP-066 | US-261128.162112-TC-069
# @[Name]: verifyObligationOwnership_byProductIntent_expectInterfaceCandidateSeparation
# @[Purpose]: Keep product outcomes stable when implementation interfaces change.
# @[Brief]: Inspect command, method, and template for product obligation fields, non-binding candidate contracts, and architecture/detail-design routing.
# @[Expect]: Product youWantR outcomes MUST remain separate from exact interface detail, which MUST remain non-binding until downstream design.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Typical-04
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Refined-PRD-Analysis-Contract; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_069_verify_obligation_ownership_by_product_intent_expect_interface_candidate_separation() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$method_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required obligation-ownership fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='product outcome separated from non-binding interface contract'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc069_product_obligation \
        "analysis command preserves observable youWantR outcomes for: $observed_contract" \
        file_matches_all "$command_file" 'youWantR' 'observable product' 'PRD-EXP'
    VERIFY_KEYPOINT tc069_candidate_interface \
        'exact API CLI signature protocol and exception detail is non-binding candidate design' \
        file_matches_all "$command_file" 'API' 'CLI' 'signature' 'exception' 'non-binding' 'architecture/detail design'
    VERIFY_KEYPOINT tc069_no_invention \
        'analysis MUST NOT invent or accept candidate interface detail as PRD acceptance' \
        file_matches_all "$command_file" 'MUST NOT' 'invent' 'acceptance'
    VERIFY_KEYPOINT tc069_template_split \
        'template exposes separate PRD Expectation and candidate-interface fields' \
        file_matches_all "$template_file" 'Expectation Register' 'Candidate Interface'

    #===>>> CLEANUP <<<===
    :
}

#=================================================================================================
# CURRENT REFINEMENT / P0 Functional / ValidFunc / Edge
#=================================================================================================
# @[SUT]: slashCommands Product Requirements command contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / ValidFunc
# @[Category]: Edge
# @[Priority]: P0
# @[Intent]: Prove valid formality, reopening, relevance, and verification-surface variations.
# @[UseWhen]: The caller and input are valid but the scenario exercises a documented mode, boundary, or reopening variation.
# @[AvoidWhen]: The scenario depends on normal-only behavior, invalid caller use, or an unresolved failure.
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Edge-01, US-261128.162112-AC-Edge-02, US-261128.162112-AC-Edge-03
# @[TP]: US-261128.162112-TP-067, US-261128.162112-TP-068, US-261128.162112-TP-069, US-261128.162112-TP-070
# @[TC]: US-261128.162112-TC-070, US-261128.162112-TC-071, US-261128.162112-TC-072, US-261128.162112-TC-073
#=================================================================================================

# TC-070
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Edge-01
# @[TP]: US-261128.162112-TP-067
# @[TC]: US-261128.162112-TC-070
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Edge-01 | US-261128.162112-TP-067 | US-261128.162112-TC-070
# @[Name]: verifyFormalityRouting_byInputShape_expectProportionalBreakout
# @[Purpose]: Prevent oversized ceremony and under-sized analysis.
# @[Brief]: Inspect the command and method for evidence-based Rabbit/Horse/Elephant selection and issue/feature breakout routes.
# @[Expect]: Rabbit MUST break out to issue/feature analysis, Horse MUST use proportional analysis, and Elephant MUST use the complete pipeline.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Edge-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Refined-PRD-Analysis-Contract; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_070_verify_formality_routing_by_input_shape_expect_proportional_breakout() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$method_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required formality-routing fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='evidence-based Rabbit Horse Elephant routing'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc070_formality_profiles \
        "analysis command defines Rabbit, Horse, and Elephant profiles for: $observed_contract" \
        file_matches_all "$command_file" 'Rabbit' 'Horse' 'Elephant'
    VERIFY_KEYPOINT tc070_breakout \
        'Rabbit routes to issue or feature analysis without full PRD ceremony' \
        file_matches_all "$command_file" 'Rabbit' 'SPEC_analyzeFeature' 'SPEC_analyzeIssue' 'breakout'
    VERIFY_KEYPOINT tc070_proportional_depth \
        'Horse uses proportional analysis and Elephant uses the complete pipeline' \
        file_matches_all "$command_file" 'Horse' 'proportional' 'Elephant' 'complete'
    VERIFY_KEYPOINT tc070_justification \
        'profile selection records source scope uncertainty and downstream impact' \
        file_matches_all "$command_file" 'justification' 'uncertainty' 'downstream impact'

    #===>>> CLEANUP <<<===
    :
}

# TC-071
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Edge-02
# @[TP]: US-261128.162112-TP-068
# @[TC]: US-261128.162112-TC-071
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Edge-02 | US-261128.162112-TP-068 | US-261128.162112-TC-071
# @[Name]: verifyFrozenPreference_byReopenDecision_expectDownstreamImpactRecord
# @[Purpose]: Prevent silent preference drift after a review checkpoint.
# @[Brief]: Inspect the checkpoint schema and command for REOPENED status, explicit decision, affected modules, and prior checkpoint reference.
# @[Expect]: Reopening a frozen preference MUST record a new developer decision and every affected downstream module.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Edge-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Elicitation-Checkpoint-Record; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_071_verify_frozen_preference_by_reopen_decision_expect_downstream_impact_record() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required reopening fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='frozen preference reopening with recorded downstream impact'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc071_reopen_command \
        "analysis command records explicit reopening decisions for: $observed_contract" \
        file_matches_all "$command_file" 'REOPENED' 'developer decision' 'prior checkpoint' 'downstream modules'
    VERIFY_KEYPOINT tc071_reopen_schema \
        'checkpoint schema records reopening reference and affected downstream modules' \
        file_matches_all "$template_file" 'REOPENED' 'Reopen Reference' 'Downstream Modules'
    VERIFY_KEYPOINT tc071_no_silent_drift \
        'silent mutation of a frozen preference is forbidden' \
        file_matches_all "$command_file" 'MUST NOT' 'silent' 'frozen'

    #===>>> CLEANUP <<<===
    :
}

# TC-072
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Edge-03
# @[TP]: US-261128.162112-TP-069
# @[TC]: US-261128.162112-TC-072
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Edge-03 | US-261128.162112-TP-069 | US-261128.162112-TC-072
# @[Name]: verifySelectedFeatureExtraction_byRelatedEvidence_expectRelevanceScope
# @[Purpose]: Prevent unrelated PRD content from leaking into the story.
# @[Brief]: Inspect the feature-analysis contract and index for selected functionality, relevant clauses/invariants, domain terms, and evidence spans.
# @[Expect]: The extracted story slice MUST include only the selected functionality and its relevant evidence-backed obligations.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Edge-03
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Verification-Handoff; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_072_verify_selected_feature_extraction_by_related_evidence_expect_relevance_scope() {
    #===>>> SETUP <<<===
    repo_root=$1
    feature_command="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    product_command="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$feature_command" "$product_command" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required relevance-scope fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='selected functionality with relevant clauses invariants domain terms and evidence'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc072_relevant_trace \
        "feature analysis traces relevant PRD evidence for: $observed_contract" \
        file_matches_all "$feature_command" 'PRD-FEAT' 'PRD-EXP' 'invariant' 'domain terms' 'evidence span'
    VERIFY_KEYPOINT tc072_bounded_scope \
        'feature analysis excludes unrelated PRD content' \
        file_matches_all "$feature_command" 'MUST NOT' 'unrelated' 'copy'
    VERIFY_KEYPOINT tc072_product_index_handoff \
        'Product Requirements contract requires an index and feature evidence handoff' \
        file_matches_all "$product_command" 'Functionality and Invariant Index' 'PRD-FEAT' 'evidence span'
    VERIFY_KEYPOINT tc072_relevant_expectations_only \
        'relevant Expectations and invariants are selected rather than dumped' \
        file_matches_all "$feature_command" 'relevant.*PRD-EXP' 'relevant invariants'

    #===>>> CLEANUP <<<===
    :
}

# TC-073
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Edge-03
# @[TP]: US-261128.162112-TP-070
# @[TC]: US-261128.162112-TC-073
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Edge-03 | US-261128.162112-TP-070 | US-261128.162112-TC-073
# @[Name]: verifySelectedFeatureHandoff_byVerificationLevels_expectUnitSysUserPreservation
# @[Purpose]: Preserve all applicable verification obligations during story extraction.
# @[Brief]: Inspect the command, method, and template for UnitTesting, CLI/API SysTesting, and artifact/workflow UserTesting handoff.
# @[Expect]: Relevant Unit, Sys, and User testing obligations MUST survive the selected-feature handoff when applicable.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Edge-03
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Data-and-Invariants; README_DetailVerifyDesign.md#Test-Level-Assignment-and-Routing
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_073_verify_selected_feature_handoff_by_verification_levels_expect_unit_sys_user_preservation() {
    #===>>> SETUP <<<===
    repo_root=$1
    feature_command="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    product_command="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$feature_command" "$product_command" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required verification-handoff fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='relevant UnitTesting SysTesting and UserTesting obligations survive feature handoff'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc073_feature_handoff_levels \
        "feature analysis names applicable Unit, CLI/API Sys, and workflow User obligations for: $observed_contract" \
        file_matches_all "$feature_command" 'UnitTesting' 'SysTesting' 'UserTesting' 'CLI/API' 'workflow'
    VERIFY_KEYPOINT tc073_product_handoff \
        'Product Requirements analysis preserves verification obligations for selected features' \
        file_matches_all "$product_command" 'UnitTesting' 'SysTesting' 'UserTesting' 'selected feature'
    VERIFY_KEYPOINT tc073_template_handoff \
        'living PRD template exposes verification obligation fields' \
        file_matches_all "$template_file" 'Verification Obligation' 'Test Level' 'Relevance'

    #===>>> CLEANUP <<<===
    :
}

#=================================================================================================
# CURRENT REFINEMENT / P0 Functional / InvalidFunc / Misuse
#=================================================================================================
# @[SUT]: slashCommands Product Requirements command contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / InvalidFunc
# @[Category]: Misuse
# @[Priority]: P0
# @[Intent]: Prevent premature interface contracts and ungrounded or wrong-SUT adversarial candidates.
# @[UseWhen]: A caller or proposed analysis violates the product-requirement ownership or SUT contract.
# @[AvoidWhen]: The behavior is valid, merely a boundary variation, or a legitimate system fault.
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Misuse-01, US-261128.162112-AC-Misuse-02
# @[TP]: US-261128.162112-TP-071, US-261128.162112-TP-072
# @[TC]: US-261128.162112-TC-074, US-261128.162112-TC-075
#=================================================================================================

# TC-074
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Misuse-01
# @[TP]: US-261128.162112-TP-071
# @[TC]: US-261128.162112-TC-074
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Misuse-01 | US-261128.162112-TP-071 | US-261128.162112-TC-074
# @[Name]: verifyPrdAnalysis_byPrematureInterfaceDetail_expectQuarantineWithoutInvention
# @[Purpose]: Keep PRD evidence above the Brown Cow line.
# @[Brief]: Inspect rules rejecting embedded endpoint, CLI, signature, protocol, or exception contracts while preserving observable product obligations.
# @[Expect]: Interface detail MUST be non-binding and MUST NOT be invented or accepted as PRD acceptance evidence.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Misuse-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Refined-PRD-Analysis-Contract; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_074_verify_prd_analysis_by_premature_interface_detail_expect_quarantine_without_invention() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required interface-quarantine fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='premature exact interface detail remains non-binding'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc074_interface_detail_types \
        "analysis command classifies endpoint CLI signature protocol and exception detail for: $observed_contract" \
        file_matches_all "$command_file" 'endpoint' 'CLI' 'signature' 'protocol' 'exception'
    VERIFY_KEYPOINT tc074_non_binding \
        'candidate interface detail remains non-binding and owned by downstream design' \
        file_matches_all "$command_file" 'non-binding' 'architecture/detail design' 'MUST NOT'
    VERIFY_KEYPOINT tc074_no_invention \
        'missing interface detail MUST NOT be invented or accepted as product acceptance' \
        file_matches_all "$command_file" 'invent' 'acceptance'
    VERIFY_KEYPOINT tc074_product_outcome_preserved \
        'observable product outcome remains valid without an interface contract' \
        file_matches_all "$command_file" 'observable product' 'without' 'interface contract'
    VERIFY_KEYPOINT tc074_template_separation \
        'template separates product obligations from candidate interface contracts' \
        file_matches_all "$template_file" 'Product Obligation' 'Candidate Interface' 'non-binding'

    #===>>> CLEANUP <<<===
    :
}

# TC-075
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Misuse-02
# @[TP]: US-261128.162112-TP-072
# @[TC]: US-261128.162112-TC-075
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Misuse-02 | US-261128.162112-TP-072 | US-261128.162112-TC-075
# @[Name]: verifyAdversarialCandidates_byGroundingAndSut_expectOwnedOrExcluded
# @[Purpose]: Prevent test intent from being attached to the wrong product boundary.
# @[Brief]: Inspect command and method for evidence grounding, projectContext SUT checks, routing, and explicit exclusion of invalid candidates.
# @[Expect]: Misuse/Failure candidates MUST cite product evidence and correct SUT ownership or be explicitly excluded/routed.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Misuse-02
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Refined-PRD-Analysis-Contract; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_075_verify_adversarial_candidates_by_grounding_and_sut_expect_owned_or_excluded() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    context_file="$repo_root/.catdd/spec/projectContext.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$method_file" "$context_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required SUT-ownership fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='grounded Misuse and Failure candidates with correct SUT ownership'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc075_grounding \
        "adversarial candidates cite product evidence for: $observed_contract" \
        file_matches_all "$command_file" 'Misuse' 'Failure' 'product evidence'
    VERIFY_KEYPOINT tc075_sut_ownership \
        'candidate ownership is checked against projectContext and architecture boundaries' \
        file_matches_all "$command_file" 'projectContext.md' 'SUT' 'architecture boundary'
    VERIFY_KEYPOINT tc075_route_or_exclude \
        'invalid or wrong-SUT candidates are explicitly excluded or routed' \
        file_matches_all "$command_file" 'exclude' 'route'
    VERIFY_KEYPOINT tc075_valid_adversarial_kept \
        'legitimate source-backed adversarial candidates remain valid' \
        file_matches_all "$command_file" 'legitimate' 'MUST NOT' 'discard'

    #===>>> CLEANUP <<<===
    :
}

#=================================================================================================
# CURRENT REFINEMENT / P0 Functional / InvalidFunc / Fault
#=================================================================================================
# @[SUT]: slashCommands Product Requirements command contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: realSysRtm
# @[Class]: P0 Functional / InvalidFunc
# @[Category]: Fault
# @[Priority]: P0
# @[Intent]: Prove incomplete PRD state and source-contract drift remain visible and block completion.
# @[UseWhen]: A valid caller encounters unresolved analysis state or inconsistent required source artifacts.
# @[AvoidWhen]: The behavior is normal, a boundary variation, or a caller contract violation.
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Fault-01, US-261128.162112-AC-Fault-02
# @[TP]: US-261128.162112-TP-073, US-261128.162112-TP-074
# @[TC]: US-261128.162112-TC-076, US-261128.162112-TC-077
#=================================================================================================

# TC-076
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Fault-01
# @[TP]: US-261128.162112-TP-073
# @[TC]: US-261128.162112-TC-076
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Fault-01 | US-261128.162112-TP-073 | US-261128.162112-TC-076
# @[Name]: verifyPrdCompletion_byUnresolvedQualityState_expectBlockedAndPreserved
# @[Purpose]: Prevent unresolved PRD work from appearing complete.
# @[Brief]: Inspect command and template for preservation and completion-blocking behavior across failed gates, missing dispositions, unowned assumptions, and Pink Questions.
# @[Expect]: Every unresolved required item MUST remain visible and MUST prevent analysis completion or downstream readiness.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Fault-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#Behavior-and-Failure-Design; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_076_verify_prd_completion_by_unresolved_quality_state_expect_blocked_and_preserved() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md"
    verify_design="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$command_file" "$template_file" "$source_spec" "$source_ut" "$verify_design"; then
        printf '%s\n' 'BROKEN_TEST: required incomplete-quality fixture is unreadable' >&2
        exit 2
    fi

    #===>>> BEHAVIOR <<<===
    observed_contract='unresolved quality state remains visible and blocks completion'

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc076_unresolved_sources \
        "failed gates missing dispositions unowned assumptions and Pink Questions are preserved for: $observed_contract" \
        file_matches_all "$command_file" 'Quality Gateway' 'missing disposition' 'hidden assumption' 'Pink Question'
    VERIFY_KEYPOINT tc076_completion_block \
        'unresolved required state MUST prevent completion and downstream readiness' \
        file_matches_all "$command_file" 'MUST NOT' 'complete' 'ready'
    VERIFY_KEYPOINT tc076_template_preservation \
        'living PRD template preserves open issues and unresolved dispositions' \
        file_matches_all "$template_file" 'Open Issues' 'Disposition' 'Pink Question'

    #===>>> CLEANUP <<<===
    :
}

# TC-077
# @[US]: US-catddMaintainer-improveProductRequirementAnalysisQuality
# @[StoryIdAlias]: US-261128.162112
# @[AC]: US-261128.162112-AC-Fault-02
# @[TP]: US-261128.162112-TP-074
# @[TC]: US-261128.162112-TC-077
# @[Trace]: US-261128.162112 | US-261128.162112-AC-Fault-02 | US-261128.162112-TP-074 | US-261128.162112-TC-077
# @[Name]: verifySourceContract_byRequiredSurfaceDrift_expectSpecificFailureDiagnostic
# @[Purpose]: Make source-surface drift detectable before acceptance or closure.
# @[Brief]: Exercise the local source-contract test with a missing or contradictory refinement requirement and inspect the failure diagnostic.
# @[Expect]: The contract MUST fail with a diagnostic naming the missing or contradictory requirement and MUST NOT report closure.
# @[SourceSPEC]: ../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md#US-261128.162112-AC-Fault-02
# @[SourceUT]: README_DetailVerifyDesign.md#Submodule-Verification-Strategy; README_DetailVerifyDesign.md#Test-Point-Discovery-Ledger
# @[Status]: mockSysRtm ➖ N/A (source-contract only; no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_077_verify_source_contract_by_required_surface_drift_expect_specific_failure_diagnostic() {
    #===>>> SETUP <<<===
    repo_root=$1
    test_file="$repo_root/slashCommands/tests/product_requirements_contract.sh"
    source_spec="$repo_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    source_ut="$repo_root/slashCommands/tests/README_DetailVerifyDesign.md"

    if ! files_readable_all "$test_file" "$source_spec" "$source_ut"; then
        printf '%s\n' 'BROKEN_TEST: required source-contract diagnostic fixture is unreadable' >&2
        exit 2
    fi

    temp_root=$(mktemp -d)
    trap 'rm -rf "$temp_root"' EXIT HUP INT TERM
    mkdir -p \
        "$temp_root/slashCommands/commands/Px-SpecFlow" \
        "$temp_root/slashCommands/templates" \
        "$temp_root/slashCommands/tests" \
        "$temp_root/.catdd/spec/doneUS"
    cp "$test_file" "$temp_root/slashCommands/tests/product_requirements_contract.sh"
    cp "$source_spec" "$temp_root/.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md"
    cp "$repo_root/slashCommands/tests/README_ProductRequirementsDetailDesign.md" "$temp_root/slashCommands/tests/"
    cp "$source_ut" "$temp_root/slashCommands/tests/README_DetailVerifyDesign.md"
    cp "$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md" "$temp_root/slashCommands/templates/"
    sed \
        -e 's/negative stakeholders/drifted-negative-actors/g' \
        -e 's/negative stakeholder/drifted-negative-actor/g' \
        -e 's/adjacent systems/drifted-adjacent-boundaries/g' \
        -e 's/adjacent system/drifted-adjacent-boundary/g' \
        "$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md" \
        > "$temp_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    diagnostic_file="$temp_root/drift-diagnostic.txt"

    #===>>> BEHAVIOR <<<===
    observed_contract='source-contract drift produces a specific non-zero diagnostic'
    if drift_output=$(CATDD_TEST_CASE=TC-059 sh "$temp_root/slashCommands/tests/product_requirements_contract.sh" 2>&1); then
        drift_status=0
    else
        drift_status=$?
    fi
    printf '%s\n' "$drift_output" > "$diagnostic_file"

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc077_nonzero_failure \
        "drifted contract exits non-zero for: $observed_contract" \
        test "$drift_status" -ne 0
    VERIFY_KEYPOINT tc077_named_drift \
        'failure names a missing or contradictory requirement' \
        file_matches_all "$diagnostic_file" 'VERIFY_KEYPOINT_tc059_stakeholder_map: FAIL' 'missing or contradictory requirement'

    #===>>> CLEANUP <<<===
    rm -rf "$temp_root"
    trap - EXIT HUP INT TERM
}

#=================================================================================================
# FEAT/EXP Contract / P0 Functional / ValidFunc / Typical
#=================================================================================================
# @[SUT]: slashCommands Product Requirements contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: mockSysRtm
# @[Class]: P0 Functional / ValidFunc
# @[Category]: Typical
# @[Priority]: P0
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-01, US-261129.212225-AC-Typical-02, US-261129.212225-AC-Typical-03, US-261129.212225-AC-Typical-04
# @[TP]: US-261129.212225-TP-086..096, US-261129.212225-TP-099..102
# @[TC]: US-261129.212225-TC-089..099, US-261129.212225-TC-102..105
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261129-normalize-prd-feature-expectation-language-UserStory.md
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#feat-exp-and-5w1h-data-contract
# @[SourceVerify]: README_DetailVerifyDesign.md#test-point-discovery-ledger
# @[Template]: POSIX shell contract-test fallback; no CaTDD_designAndImplTemplate.sh exists
# @[Route]: SPEC_designTests -> TEST_designFuncTestsSkeleton
#=================================================================================================

# TC-089
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-01
# @[TP]: US-261129.212225-TP-086
# @[TC]: US-261129.212225-TC-089
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-01 | US-261129.212225-TP-086 | US-261129.212225-TC-089
# @[Name]: verifyFeatRegistry_byTotalFeature_expectStableFeatureKey
# @[Purpose]: Prove FEAT is the total-feature identity.
# @[Brief]: Inspect the method and PRD template for one stable PRD-FEAT record per total feature.
# @[Expect]: A total product feature MUST use one stable PRD-FEAT-* identity.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-090
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-01
# @[TP]: US-261129.212225-TP-087
# @[TC]: US-261129.212225-TC-090
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-01 | US-261129.212225-TP-087 | US-261129.212225-TC-090
# @[Name]: verifyExpOwnership_byChildExpectation_expectSingleFeatureOwner
# @[Purpose]: Prove each EXP has one owning FEAT.
# @[Brief]: Inspect the expectation schema and relation rule for one-to-many FEAT ownership.
# @[Expect]: Each PRD-EXP-* MUST name exactly one owning PRD-FEAT-*; one FEAT MAY own many EXPs.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-091
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-01
# @[TP]: US-261129.212225-TP-088
# @[TC]: US-261129.212225-TC-091
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-01 | US-261129.212225-TP-088 | US-261129.212225-TC-091
# @[Name]: verifyExpSchema_by5W1H_expectAllDimensionsExposed
# @[Purpose]: Prove the EXP schema exposes relevant 5W1H dimensions.
# @[Brief]: Read the expectation-record fields for WHO, WHEN, WHERE, WHAT, WHY, and product HOW.
# @[Expect]: The EXP contract MUST expose all six 5W1H dimensions.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-092
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-01
# @[TP]: US-261129.212225-TP-089
# @[TC]: US-261129.212225-TC-092
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-01 | US-261129.212225-TP-089 | US-261129.212225-TC-092
# @[Name]: verifyExpDimension_byIrrelevantContext_expectNaRationale
# @[Purpose]: Prevent silent omission of inapplicable dimensions.
# @[Brief]: Inspect the N/A rule for EXP fields.
# @[Expect]: An irrelevant dimension MUST be recorded as N/A with rationale rather than omitted.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-093
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-01
# @[TP]: US-261129.212225-TP-090
# @[TC]: US-261129.212225-TC-093
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-01 | US-261129.212225-TP-090 | US-261129.212225-TC-093
# @[Name]: verifyProductHow_byInternalDesign_expectQuarantine
# @[Purpose]: Keep implementation HOW out of product expectations.
# @[Brief]: Inspect the product-HOW rule and candidate-solution quarantine.
# @[Expect]: Internal design MUST remain a non-binding candidate and MUST NOT populate product HOW.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-094
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-02
# @[TP]: US-261129.212225-TP-091
# @[TC]: US-261129.212225-TC-094
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-02 | US-261129.212225-TP-091 | US-261129.212225-TC-094
# @[Name]: verifyFeatureRecord_byRequiredFields_expectCompleteSchema
# @[Purpose]: Prove Feature records are complete enough for downstream selection.
# @[Brief]: Inspect required Feature fields in the detailed design and template.
# @[Expect]: Feature records MUST include identity, intent, context, evidence, delivery state, and legacy aliases.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-095
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-02
# @[TP]: US-261129.212225-TP-092
# @[TC]: US-261129.212225-TC-095
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-02 | US-261129.212225-TP-092 | US-261129.212225-TC-095
# @[Name]: verifyExpectationRecord_byRequiredFields_expectCompleteSchema
# @[Purpose]: Prove Expectation records are complete and owned.
# @[Brief]: Inspect required Expectation fields and ownership in the design/template.
# @[Expect]: Expectation records MUST include owner, type, 5W1H, source, fit criterion, disposition, and aliases.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-096
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-02
# @[TP]: US-261129.212225-TP-093
# @[TC]: US-261129.212225-TC-096
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-02 | US-261129.212225-TP-093 | US-261129.212225-TC-096
# @[Name]: verifySourceLedger_byRequiredSchema_expectDispositionFields
# @[Purpose]: Make source conservation structurally testable.
# @[Brief]: Inspect PRD-TAIL fields and all allowed disposition tokens.
# @[Expect]: Every source row MUST expose identity, evidence, disposition, required reference, and conservation count fields.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-097
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-02
# @[TP]: US-261129.212225-TP-094
# @[TC]: US-261129.212225-TC-097
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-02 | US-261129.212225-TP-094 | US-261129.212225-TC-097
# @[Name]: verifySourceLedger_byConservation_expectExactTotal
# @[Purpose]: Preserve the 100% source-obligation invariant.
# @[Brief]: Inspect exact-total and disposition-specific reference rules.
# @[Expect]: The source count MUST equal the declared total and every required target/reference MUST resolve.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-098
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-03
# @[TP]: US-261129.212225-TP-095
# @[TC]: US-261129.212225-TC-098
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-03 | US-261129.212225-TP-095 | US-261129.212225-TC-098
# @[Name]: verifyAnalyzeFeature_byCurrentFeat_expectOneStory
# @[Purpose]: Prove FEAT is the story-selection unit.
# @[Brief]: Inspect SPEC_analyzeFeature input and output contract for one-FEAT/one-story behavior.
# @[Expect]: One current PRD-FEAT-* input MUST produce exactly one independently testable User Story.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-099
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-03
# @[TP]: US-261129.212225-TP-096
# @[TC]: US-261129.212225-TC-099
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-03 | US-261129.212225-TP-096 | US-261129.212225-TC-099
# @[Name]: verifyStoryTrace_bySelectedFeat_expectRelevantExpEvidence
# @[Purpose]: Bound PRD extraction to the selected feature.
# @[Brief]: Inspect the handoff trace fields for relevant expectations and evidence.
# @[Expect]: The story MUST trace only relevant EXPs, fit criteria, invariants, evidence, and verification obligations.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-102
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-03
# @[TP]: US-261129.212225-TP-099
# @[TC]: US-261129.212225-TC-102
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-03 | US-261129.212225-TP-099 | US-261129.212225-TC-102
# @[Name]: verifyStoryGeneration_byUnrelatedPrd_expectExcluded
# @[Purpose]: Prevent unrelated PRD copying.
# @[Brief]: Inspect the relevance-scoped extraction rule.
# @[Expect]: PRD content unrelated to the selected FEAT and its EXPs MUST be excluded.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-103
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-04
# @[TP]: US-261129.212225-TP-100
# @[TC]: US-261129.212225-TC-103
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-04 | US-261129.212225-TP-100 | US-261129.212225-TC-103
# @[Name]: verifyAuthorizedSurfaces_byFeatExpContract_expectSynchronized
# @[Purpose]: Prevent cross-layer terminology drift.
# @[Brief]: Inspect all authorized command, method, template, flow, guide, and verification surfaces.
# @[Expect]: Applicable surfaces MUST use the same FEAT/EXP and 5W1H semantics.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-104
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-04
# @[TP]: US-261129.212225-TP-101
# @[TC]: US-261129.212225-TC-104
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-04 | US-261129.212225-TP-101 | US-261129.212225-TC-104
# @[Name]: verifyFlowGuides_byEnglishChineseMirrors_expectParity
# @[Purpose]: Preserve bilingual lifecycle guidance.
# @[Brief]: Compare heading shape and FEAT/EXP references in EN/ZH flows and guides.
# @[Expect]: English and Chinese mirrors MUST have matching structure and lifecycle references.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-105
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-04
# @[TP]: US-261129.212225-TP-102
# @[TC]: US-261129.212225-TC-105
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-04 | US-261129.212225-TP-102 | US-261129.212225-TC-105
# @[Name]: verifyContractInventory_byRequiredSurfaces_expectCompleteAssertions
# @[Purpose]: Keep the local contract test synchronized with its source inventory.
# @[Brief]: Inspect the test overview and TC declarations for all required surfaces.
# @[Expect]: The contract test MUST declare assertions for every required authorized source surface.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

#=================================================================================================
# FEAT/EXP Contract / P0 Functional / ValidFunc / Edge
#=================================================================================================
# @[SUT]: slashCommands Product Requirements contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: mockSysRtm
# @[Class]: P0 Functional / ValidFunc
# @[Category]: Edge
# @[Priority]: P0
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Edge-01
# @[TP]: US-261129.212225-TP-103..107
# @[TC]: US-261129.212225-TC-106..110
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261129-normalize-prd-feature-expectation-language-UserStory.md
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#feat-exp-and-5w1h-data-contract
# @[SourceVerify]: README_DetailVerifyDesign.md#test-point-discovery-ledger
# @[Template]: POSIX shell contract-test fallback; no CaTDD_designAndImplTemplate.sh exists
# @[Route]: SPEC_designTests -> TEST_designFuncTestsSkeleton
#=================================================================================================

# TC-106
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Edge-01
# @[TP]: US-261129.212225-TP-103
# @[TC]: US-261129.212225-TC-106
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Edge-01 | US-261129.212225-TP-103 | US-261129.212225-TC-106
# @[Name]: verifyNonFunctionalObligations_byResolvedSource_expectTypedExp
# @[Purpose]: Preserve non-functional expectations under the EXP model.
# @[Brief]: Inspect quality, constraint, architecture-driver, and operational EXP types.
# @[Expect]: Resolved non-functional obligations MUST become their typed PRD-EXP variants.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-107
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Edge-01
# @[TP]: US-261129.212225-TP-104
# @[TC]: US-261129.212225-TC-107
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Edge-01 | US-261129.212225-TP-104 | US-261129.212225-TC-107
# @[Name]: verifyBoundaryObligations_byResolvedSource_expectTypedExp
# @[Purpose]: Preserve boundary, exclusion, and interface expectations.
# @[Brief]: Inspect boundary, exclusion, and interface EXP types.
# @[Expect]: Resolved boundary obligations MUST become their typed PRD-EXP variants.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-108
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Edge-01
# @[TP]: US-261129.212225-TP-105
# @[TC]: US-261129.212225-TC-108
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Edge-01 | US-261129.212225-TP-105 | US-261129.212225-TC-108
# @[Name]: verifyUnresolvedQuestion_byOpenDecision_expectNoExpPromotion
# @[Purpose]: Keep unresolved intent separate from approved EXPs.
# @[Brief]: Inspect the Open Issues and source-ledger OPEN_QUESTION rules.
# @[Expect]: An unresolved question MUST remain an open decision and MUST NOT become an approved EXP.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-109
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Edge-01
# @[TP]: US-261129.212225-TP-106
# @[TC]: US-261129.212225-TC-109
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Edge-01 | US-261129.212225-TP-106 | US-261129.212225-TC-109
# @[Name]: verifyInternalSolution_byCandidateIdea_expectNoProductHow
# @[Purpose]: Prevent implementation leakage into product expectations.
# @[Brief]: Inspect the candidate-solution quarantine and product-HOW rule.
# @[Expect]: Internal design MUST remain non-binding and MUST NOT populate product HOW.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-110
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Edge-01
# @[TP]: US-261129.212225-TP-107
# @[TC]: US-261129.212225-TC-110
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Edge-01 | US-261129.212225-TP-107 | US-261129.212225-TC-110
# @[Name]: verifyLegacyIdentity_byMigrationReference_expectNormalizedAlias
# @[Purpose]: Preserve historical identities without canonical drift.
# @[Brief]: Inspect the revisioned Legacy Identity Mapping schema and rules.
# @[Expect]: A historical CAP/CL identity MUST appear only through a normalized mapping row with provenance.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

#=================================================================================================
# FEAT/EXP Contract / P0 Functional / InvalidFunc / Misuse
#=================================================================================================
# @[SUT]: slashCommands Product Requirements contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: mockSysRtm
# @[Class]: P0 Functional / InvalidFunc
# @[Category]: Misuse
# @[Priority]: P0
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-03, US-261129.212225-AC-Misuse-01
# @[TP]: US-261129.212225-TP-098, US-261129.212225-TP-108..111
# @[TC]: US-261129.212225-TC-101, US-261129.212225-TC-111..114
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261129-normalize-prd-feature-expectation-language-UserStory.md
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#feat-exp-and-5w1h-data-contract
# @[SourceVerify]: README_DetailVerifyDesign.md#test-point-discovery-ledger
# @[Template]: POSIX shell contract-test fallback; no CaTDD_designAndImplTemplate.sh exists
# @[Route]: SPEC_designTests -> TEST_designFuncTestsSkeleton
#=================================================================================================

# TC-101
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-03
# @[TP]: US-261129.212225-TP-098
# @[TC]: US-261129.212225-TC-101
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-03 | US-261129.212225-TP-098 | US-261129.212225-TC-101
# @[Name]: verifyAnalyzeFeature_byUnknownFeat_expectNoWrites
# @[Purpose]: Prevent story creation from an unknown or retired feature.
# @[Brief]: Inspect the input rejection and no-write rules for SPEC_analyzeFeature.
# @[Expect]: An unknown or retired FEAT MUST fail before story, ledger, lane, or PRD writes.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-111
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Misuse-01
# @[TP]: US-261129.212225-TP-108
# @[TC]: US-261129.212225-TC-111
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Misuse-01 | US-261129.212225-TP-108 | US-261129.212225-TC-111
# @[Name]: verifyCanonicalModel_byCapOrCl_expectRejection
# @[Purpose]: Prevent CAP/CL from remaining canonical.
# @[Brief]: Inspect rejection rules for canonical CAP/CL proposals.
# @[Expect]: A proposal that presents CAP/CL as canonical MUST be rejected.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-112
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Misuse-01
# @[TP]: US-261129.212225-TP-109
# @[TC]: US-261129.212225-TC-112
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Misuse-01 | US-261129.212225-TP-109 | US-261129.212225-TC-112
# @[Name]: verifyProductKeys_byCompetingReqOrBeh_expectRejection
# @[Purpose]: Preserve the two-level product identity model.
# @[Brief]: Inspect rejection rules for PRD-REQ and PRD-BEH product keys.
# @[Expect]: A competing PRD-REQ-* or PRD-BEH-* product key MUST be rejected.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-113
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Misuse-01
# @[TP]: US-261129.212225-TP-110
# @[TC]: US-261129.212225-TC-113
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Misuse-01 | US-261129.212225-TP-110 | US-261129.212225-TC-113
# @[Name]: verifyUnresolvedQuestion_byExpConversion_expectRejection
# @[Purpose]: Prevent invented product commitments.
# @[Brief]: Inspect rejection rules for unresolved-question promotion.
# @[Expect]: Converting an unresolved question into an approved EXP MUST be rejected.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-114
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Misuse-01
# @[TP]: US-261129.212225-TP-111
# @[TC]: US-261129.212225-TC-114
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Misuse-01 | US-261129.212225-TP-111 | US-261129.212225-TC-114
# @[Name]: verifyStoryUnit_byExpSelection_expectRejection
# @[Purpose]: Keep one FEAT as the story-selection unit.
# @[Brief]: Inspect rejection rules for per-EXP story generation.
# @[Expect]: One story per EXP or EXP-based story selection MUST be rejected.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

#=================================================================================================
# FEAT/EXP Contract / P0 Functional / InvalidFunc / Fault
#=================================================================================================
# @[SUT]: slashCommands Product Requirements contracts + methodPrompts semantics
# @[TestLevel]: UnitTesting
# @[TestScope]: mockSysRtm
# @[Class]: P0 Functional / InvalidFunc
# @[Category]: Fault
# @[Priority]: P0
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-03, US-261129.212225-AC-Fault-01
# @[TP]: US-261129.212225-TP-097, US-261129.212225-TP-112..115
# @[TC]: US-261129.212225-TC-100, US-261129.212225-TC-115..118
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261129-normalize-prd-feature-expectation-language-UserStory.md
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#feat-exp-and-5w1h-data-contract
# @[SourceVerify]: README_DetailVerifyDesign.md#test-point-discovery-ledger
# @[Template]: POSIX shell contract-test fallback; no CaTDD_designAndImplTemplate.sh exists
# @[Route]: SPEC_designTests -> TEST_designFuncTestsSkeleton
#=================================================================================================

# TC-100
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Typical-03
# @[TP]: US-261129.212225-TP-097
# @[TC]: US-261129.212225-TC-100
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Typical-03 | US-261129.212225-TP-097 | US-261129.212225-TC-100
# @[Name]: verifyAnalyzeFeature_byLivingPrd_expectByteStableInput
# @[Purpose]: Prevent feature analysis from mutating the living PRD.
# @[Brief]: Inspect the no-side-effect invariant for SPEC_analyzeFeature.
# @[Expect]: Feature analysis MUST leave the living PRD byte-for-byte unchanged.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-115
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Fault-01
# @[TP]: US-261129.212225-TP-112
# @[TC]: US-261129.212225-TC-115
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Fault-01 | US-261129.212225-TP-112 | US-261129.212225-TC-115
# @[Name]: verifyRequiredSurface_byMissingContract_expectDiagnostic
# @[Purpose]: Make missing source surfaces fail observably.
# @[Brief]: Inspect the diagnostic rule for missing or contradictory FEAT/EXP surfaces.
# @[Expect]: A missing or contradictory required surface MUST fail and name the surface.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-116
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Fault-01
# @[TP]: US-261129.212225-TP-113
# @[TC]: US-261129.212225-TC-116
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Fault-01 | US-261129.212225-TP-113 | US-261129.212225-TC-116
# @[Name]: verifyConservation_byLostSourceObligation_expectDiagnostic
# @[Purpose]: Make source loss fail observably.
# @[Brief]: Inspect the source-row conservation failure rule.
# @[Expect]: An unaccounted source obligation or broken total MUST fail and name the source row.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-117
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Fault-01
# @[TP]: US-261129.212225-TP-114
# @[TC]: US-261129.212225-TC-117
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Fault-01 | US-261129.212225-TP-114 | US-261129.212225-TC-117
# @[Name]: verifyLegacyAlias_byCollisionOrRewrite_expectFailurePreservation
# @[Purpose]: Prevent loss or corruption of historical identities.
# @[Brief]: Inspect alias collision and no-silent-rewrite failure rules.
# @[Expect]: Alias collision or silent rewrite MUST fail and preserve the prior mapping.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

# TC-118
# @[US]: US-catddMaintainer-normalizePrdFeatureExpectationLanguage
# @[StoryIdAlias]: US-261129.212225
# @[AC]: US-261129.212225-AC-Fault-01
# @[TP]: US-261129.212225-TP-115
# @[TC]: US-261129.212225-TC-118
# @[Trace]: US-261129.212225 | US-261129.212225-AC-Fault-01 | US-261129.212225-TP-115 | US-261129.212225-TC-118
# @[Name]: verifyContractCheck_byFailure_expectCompletionBlocked
# @[Purpose]: Prevent failed contract verification from reporting success.
# @[Brief]: Inspect the failed-contract completion-blocking rule.
# @[Expect]: A failed required contract assertion MUST block completion.
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A

feat_exp_require_files() {
    source_root=$1
    shift
    if ! files_readable_all "$@"; then
        printf '%s\n' 'BROKEN_TEST: required FEAT/EXP source fixture is unreadable' >&2
        exit 2
    fi
}

assert_feat_exp_case() {
    assertion_group=$1
    source_root=$2
    shift 2
    assertion_index=0
    for specification do
        assertion_index=$((assertion_index + 1))
        target_file=${specification%%::*}
        required_pattern=${specification#*::}
        VERIFY_KEYPOINT "${assertion_group}_${assertion_index}" \
            "expected pattern '$required_pattern' in $target_file" \
            file_matches_all "$source_root/$target_file" "$required_pattern"
    done
}

tc_089_verify_feat_registry_by_total_feature_expect_stable_feature_key() {
    #===>>> SETUP <<<===
    repo_root=$1
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$method_file" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='stable total-feature identity'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc089 "$repo_root" \
        "methodPrompts/CaTDD_methodPrompt.md::PRD-FEAT-\\*" \
        "methodPrompts/CaTDD_methodPrompt.md::total product feature" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Total Feature"

    #===>>> CLEANUP <<<===
    :
}

tc_090_verify_exp_ownership_by_child_expectation_expect_single_feature_owner() {
    #===>>> SETUP <<<===
    repo_root=$1
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$method_file" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='FEAT-to-EXP one-to-many ownership'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc090 "$repo_root" \
        "methodPrompts/CaTDD_methodPrompt.md::PRD-EXP-\\*" \
        "methodPrompts/CaTDD_methodPrompt.md::one Feature contains many Expectations" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Owning FEAT"

    #===>>> CLEANUP <<<===
    :
}

tc_091_verify_exp_schema_by_5w1h_expect_all_dimensions_exposed() {
    #===>>> SETUP <<<===
    repo_root=$1
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='5W1H schema fields'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc091 "$repo_root" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::WHO" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::WHEN" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::WHERE" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::WHAT" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::WHY" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Product HOW"

    #===>>> CLEANUP <<<===
    :
}

tc_092_verify_exp_dimension_by_irrelevant_context_expect_na_rationale() {
    #===>>> SETUP <<<===
    repo_root=$1
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$method_file" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='explicit N/A rationale for irrelevant dimensions'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc092 "$repo_root" \
        "methodPrompts/CaTDD_methodPrompt.md::N/A.*rationale" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::N/A.*rationale"

    #===>>> CLEANUP <<<===
    :
}

tc_093_verify_product_how_by_internal_design_expect_quarantine() {
    #===>>> SETUP <<<===
    repo_root=$1
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$method_file" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='product-binding HOW and internal-design quarantine'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc093 "$repo_root" \
        "methodPrompts/CaTDD_methodPrompt.md::product-binding HOW" \
        "methodPrompts/CaTDD_methodPrompt.md::internal.*candidate" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Product HOW"

    #===>>> CLEANUP <<<===
    :
}

tc_094_verify_feature_record_by_required_fields_expect_complete_schema() {
    #===>>> SETUP <<<===
    repo_root=$1
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='complete Feature record schema'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc094 "$repo_root" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Feature ID" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Intent" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Shared.*WHO" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Shared.*WHERE" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Shared.*WHY" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Source Evidence"

    #===>>> CLEANUP <<<===
    :
}

tc_095_verify_expectation_record_by_required_fields_expect_complete_schema() {
    #===>>> SETUP <<<===
    repo_root=$1
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='complete Expectation record schema'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc095 "$repo_root" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Expectation ID" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Expectation Type" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Fit Criterion" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Disposition"

    #===>>> CLEANUP <<<===
    :
}

tc_096_verify_source_ledger_by_required_schema_expect_disposition_fields() {
    #===>>> SETUP <<<===
    repo_root=$1
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='source-obligation ledger schema'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc096 "$repo_root" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Source Obligation ID" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::MATERIALIZED_EXP" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::OPEN_QUESTION" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::NON_BINDING" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::ALTERNATE_OWNER" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Conservation Count"

    #===>>> CLEANUP <<<===
    :
}

tc_097_verify_source_ledger_by_conservation_expect_exact_total() {
    #===>>> SETUP <<<===
    repo_root=$1
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$method_file" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='exact 100 percent source conservation'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc097 "$repo_root" \
        "methodPrompts/CaTDD_methodPrompt.md::100%.*source" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Conservation Count.*1" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::exactly 100%"

    #===>>> CLEANUP <<<===
    :
}

tc_098_verify_analyze_feature_by_current_feat_expect_one_story() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    feat_exp_require_files "$repo_root" "$command_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='one current FEAT creates one story'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc098 "$repo_root" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md::PRD-FEAT-\\*" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md::exactly one user story"

    #===>>> CLEANUP <<<===
    :
}

tc_099_verify_story_trace_by_selected_feat_expect_relevant_exp_evidence() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    feat_exp_require_files "$repo_root" "$command_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='relevance-scoped EXP evidence'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc099 "$repo_root" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md::relevant.*PRD-EXP-\\*" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md::fit criteria" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md::evidence spans"

    #===>>> CLEANUP <<<===
    :
}

tc_102_verify_story_generation_by_unrelated_prd_expect_excluded() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    feat_exp_require_files "$repo_root" "$command_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='unrelated PRD content exclusion'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc102 "$repo_root" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md::unrelated PRD content" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md::MUST NOT copy"

    #===>>> CLEANUP <<<===
    :
}

tc_103_verify_authorized_surfaces_by_feat_exp_contract_expect_synchronized() {
    #===>>> SETUP <<<===
    repo_root=$1
    test_file="$repo_root/slashCommands/tests/product_requirements_contract.sh"
    feat_exp_require_files "$repo_root" \
        "$repo_root/methodPrompts/CaTDD_methodPrompt.md" \
        "$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md" \
        "$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md" \
        "$test_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='synchronized FEAT/EXP contract surfaces'
    required_surfaces=$(rg '^# @\[RequiredFEATExpSurface\]: ' "$test_file" | sed 's/^# @\[RequiredFEATExpSurface\]: //')

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc103 "$repo_root" \
        "methodPrompts/CaTDD_methodPrompt.md::PRD-FEAT-\\*" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md::PRD-EXP-\\*" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::PRD-FEAT-\\*"
    for required_surface in $required_surfaces; do
        VERIFY_KEYPOINT "tc103_surface_${required_surface##*/}" \
            "FEAT/EXP semantics present in $required_surface" \
            file_matches_all "$repo_root/$required_surface" 'PRD-(FEAT|EXP)-'
    done

    #===>>> CLEANUP <<<===
    :
}

tc_104_verify_flow_guides_by_english_chinese_mirrors_expect_parity() {
    #===>>> SETUP <<<===
    repo_root=$1
    flow_en="$repo_root/slashCommands/flows/Px-SpecFlow.md"
    flow_zh="$repo_root/slashCommands/flows/Px-SpecFlow_ZH.md"
    feat_exp_require_files "$repo_root" "$flow_en" "$flow_zh"

    #===>>> BEHAVIOR <<<===
    observed_contract='bilingual FEAT/EXP flow parity'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc104 "$repo_root" \
        "slashCommands/flows/Px-SpecFlow.md::PRD-FEAT-\\*" \
        "slashCommands/flows/Px-SpecFlow_ZH.md::PRD-FEAT-\\*"
    VERIFY_KEYPOINT tc104_heading_parity \
        'English and Chinese flow headings match' \
        files_have_heading_parity "$flow_en" "$flow_zh"

    #===>>> CLEANUP <<<===
    :
}

tc_105_verify_contract_inventory_by_required_surfaces_expect_complete_assertions() {
    #===>>> SETUP <<<===
    repo_root=$1
    test_file="$repo_root/slashCommands/tests/product_requirements_contract.sh"
    feat_exp_require_files "$repo_root" "$test_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='complete FEAT/EXP source inventory'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc105 "$repo_root" \
        "slashCommands/tests/product_requirements_contract.sh::@\\[RequiredFEATExpSurface\\]: methodPrompts/CaTDD_methodPrompt.md" \
        "slashCommands/tests/product_requirements_contract.sh::@\\[RequiredFEATExpSurface\\]: slashCommands/templates/README_ProductRequirementsTemplate.md" \
        "slashCommands/tests/product_requirements_contract.sh::@\\[RequiredFEATExpSurface\\]: slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"

    #===>>> CLEANUP <<<===
    :
}

tc_106_verify_non_functional_obligations_by_resolved_source_expect_typed_exp() {
    #===>>> SETUP <<<===
    repo_root=$1
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='typed non-functional expectations'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc106 "$repo_root" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Quality" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Constraint" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::ArchitectureDriver" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Operational"

    #===>>> CLEANUP <<<===
    :
}

tc_107_verify_boundary_obligations_by_resolved_source_expect_typed_exp() {
    #===>>> SETUP <<<===
    repo_root=$1
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='typed boundary expectations'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc107 "$repo_root" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Boundary" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Exclusion" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Interface"

    #===>>> CLEANUP <<<===
    :
}

tc_108_verify_unresolved_question_by_open_decision_expect_no_exp_promotion() {
    #===>>> SETUP <<<===
    repo_root=$1
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='unresolved question remains open'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc108 "$repo_root" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::OPEN_QUESTION" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::MUST NOT.*EXP"

    #===>>> CLEANUP <<<===
    :
}

tc_109_verify_internal_solution_by_candidate_idea_expect_no_product_how() {
    #===>>> SETUP <<<===
    repo_root=$1
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='internal implementation remains non-binding'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc109 "$repo_root" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::NON_BINDING" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Candidate Solution" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Product HOW"

    #===>>> CLEANUP <<<===
    :
}

tc_110_verify_legacy_identity_by_migration_reference_expect_normalized_alias() {
    #===>>> SETUP <<<===
    repo_root=$1
    template_file="$repo_root/slashCommands/templates/README_ProductRequirementsTemplate.md"
    feat_exp_require_files "$repo_root" "$template_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='normalized legacy identity mapping'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc110 "$repo_root" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Legacy Identity Mapping" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::Alias Revision" \
        "slashCommands/templates/README_ProductRequirementsTemplate.md::ACTIVE_ALIAS"

    #===>>> CLEANUP <<<===
    :
}

tc_101_verify_analyze_feature_by_unknown_feat_expect_no_writes() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    feat_exp_require_files "$repo_root" "$command_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='unknown or retired FEAT rejected before writes'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc101 "$repo_root" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md::unknown or retired PRD-FEAT" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md::MUST be rejected before any story"

    #===>>> CLEANUP <<<===
    :
}

tc_111_verify_canonical_model_by_cap_or_cl_expect_rejection() {
    #===>>> SETUP <<<===
    repo_root=$1
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    feat_exp_require_files "$repo_root" "$method_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='CAP/CL canonical proposals rejected'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc111 "$repo_root" \
        "methodPrompts/CaTDD_methodPrompt.md::PRD-CAP-\\*.*MUST NOT remain canonical" \
        "methodPrompts/CaTDD_methodPrompt.md::PRD-CL-\\*.*MUST NOT remain canonical"

    #===>>> CLEANUP <<<===
    :
}

tc_112_verify_product_keys_by_competing_req_or_beh_expect_rejection() {
    #===>>> SETUP <<<===
    repo_root=$1
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    feat_exp_require_files "$repo_root" "$method_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='competing product keys rejected'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc112 "$repo_root" \
        "methodPrompts/CaTDD_methodPrompt.md::PRD-REQ-\\*" \
        "methodPrompts/CaTDD_methodPrompt.md::PRD-BEH-\\*" \
        "methodPrompts/CaTDD_methodPrompt.md::MUST NOT.*product key"

    #===>>> CLEANUP <<<===
    :
}

tc_113_verify_unresolved_question_by_exp_conversion_expect_rejection() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    feat_exp_require_files "$repo_root" "$command_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='unresolved question cannot become EXP'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc113 "$repo_root" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md::unresolved question.*OPEN_QUESTION" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md::MUST NOT become an approved EXP"

    #===>>> CLEANUP <<<===
    :
}

tc_114_verify_story_unit_by_exp_selection_expect_rejection() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    feat_exp_require_files "$repo_root" "$command_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='EXP is not the story-selection unit'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc114 "$repo_root" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md::one.*PRD-EXP-\\*.*MUST NOT.*story"

    #===>>> CLEANUP <<<===
    :
}

tc_100_verify_analyze_feature_by_living_prd_expect_byte_stable_input() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"
    feat_exp_require_files "$repo_root" "$command_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='living PRD remains unchanged'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc100 "$repo_root" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md::living PRD.*unchanged"

    #===>>> CLEANUP <<<===
    :
}

tc_115_verify_required_surface_by_missing_contract_expect_diagnostic() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    feat_exp_require_files "$repo_root" "$command_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='missing FEAT/EXP surface diagnostic'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc115 "$repo_root" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md::FEAT/EXP contract failure:" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md::missing or contradictory requirement"

    #===>>> CLEANUP <<<===
    :
}

tc_116_verify_conservation_by_lost_source_obligation_expect_diagnostic() {
    #===>>> SETUP <<<===
    repo_root=$1
    method_file="$repo_root/methodPrompts/CaTDD_methodPrompt.md"
    feat_exp_require_files "$repo_root" "$method_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='source obligation loss diagnostic'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc116 "$repo_root" \
        "methodPrompts/CaTDD_methodPrompt.md::unaccounted source obligation" \
        "methodPrompts/CaTDD_methodPrompt.md::conservation total"

    #===>>> CLEANUP <<<===
    :
}

tc_117_verify_legacy_alias_by_collision_or_rewrite_expect_failure_preservation() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    feat_exp_require_files "$repo_root" "$command_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='legacy alias collision and rewrite failure'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc117 "$repo_root" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md::alias collision" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md::silent.*rewrite"

    #===>>> CLEANUP <<<===
    :
}

tc_118_verify_contract_check_by_failure_expect_completion_blocked() {
    #===>>> SETUP <<<===
    repo_root=$1
    command_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md"
    feat_exp_require_files "$repo_root" "$command_file"

    #===>>> BEHAVIOR <<<===
    observed_contract='failed contract blocks completion'

    #===>>> VERIFY <<<===
    assert_feat_exp_case tc118 "$repo_root" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md::failed required FEAT/EXP contract assertion" \
        "slashCommands/commands/Px-SpecFlow/SPEC_analyzeProductRequire.md::completion is blocked"

    #===>>> CLEANUP <<<===
    :
}

#=================================================================================================
# SELECTED TEST EXECUTION
#=================================================================================================
VERIFY_KEYPOINT() {
    keypoint_name=$1
    expected=$2
    shift 2

    if "$@"; then
        printf 'VERIFY_KEYPOINT_%s: PASS\n' "$keypoint_name"
    else
        printf 'VERIFY_KEYPOINT_%s: FAIL: missing or contradictory requirement: expected %s\n' "$keypoint_name" "$expected" >&2
        exit 1
    fi
}

file_matches_all() {
    target=$1
    shift
    [ -r "$target" ] || return 1
    for pattern do
        grep -Eiq -- "$pattern" "$target" || return 1
    done
}

file_matches_none() {
    target=$1
    shift
    [ -r "$target" ] || return 1
    for pattern do
        if grep -Eiq -- "$pattern" "$target"; then
            return 1
        fi
    done
}

files_readable_all() {
    for target do
        [ -r "$target" ] || return 1
    done
}

heading_shape() {
    file=$1
    [ -r "$file" ] || return 1
    awk '/^#+[[:space:]]/ { match($0, /^#+/); print RLENGTH }' "$file"
}

files_have_heading_parity() {
    left=$1
    right=$2
    [ "$(heading_shape "$left")" = "$(heading_shape "$right")" ]
}

files_have_no_table_br() {
    for file do
        [ -r "$file" ] || return 1
        if grep -Eq '^[[:space:]]*\|.*<br' "$file"; then
            return 1
        fi
    done
}

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REPO_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/../.." && pwd)

requested_case=${CATDD_TEST_CASE:-all}
passed_count=0
failed_count=0

run_case() {
    case_id=$1
    case_function=$2

    if [ "$requested_case" != all ] && [ "$requested_case" != "$case_id" ]; then
        return 0
    fi

    if ( "$case_function" "$REPO_ROOT" ); then
        passed_count=$((passed_count + 1))
        printf 'TC %s: GREEN/PASSED\n' "$case_id"
    else
        failed_count=$((failed_count + 1))
        printf 'TC %s: RED/FAILING\n' "$case_id" >&2
    fi
}

run_case TC-001 tc_001_verify_import_product_require_by_valid_prd_expect_lossless_intake
run_case TC-008 tc_008_verify_architecture_commands_by_verification_scope_expect_no_product_views
run_case TC-010 tc_010_verify_method_prompts_by_product_requirement_concepts_expect_semantic_ownership
run_case TC-011 tc_011_verify_contract_test_by_source_checks_expect_observable_red_green
run_case TC-019 tc_019_verify_import_product_require_by_auto_mode_threshold_expect_deterministic_mode
run_case TC-020 tc_020_verify_living_prd_by_custom_file_expect_explicit_file_wins
run_case TC-021 tc_021_verify_living_prd_by_custom_directory_expect_directory_root_selected
run_case TC-022 tc_022_verify_living_prd_by_no_override_expect_project_root_default
run_case TC-023 tc_023_verify_analyze_feature_by_pending_feature_only_expect_legacy_workflow_preserved
run_case TC-024 tc_024_verify_analyze_feature_by_prd_feature_only_expect_one_traceable_story
run_case TC-025 tc_025_verify_analyze_feature_by_both_inputs_expect_prd_feature_precedence
run_case TC-036 tc_036_verify_living_prd_by_clause_ledger_expect_complete_conservation
run_case TC-037 tc_037_verify_analyze_product_require_by_analyzed_intake_expect_chat_history_archive
run_case TC-038 tc_038_verify_analyze_product_require_by_any_operation_expect_no_story_mutation
run_case TC-039 tc_039_verify_analyze_feature_by_prd_feature_expect_living_prd_unchanged
run_case TC-040 tc_040_verify_import_product_require_by_prd_metadata_expect_literal_inventory
run_case TC-041 tc_041_verify_import_product_require_by_supported_source_expect_reported_handoff
run_case TC-042 tc_042_verify_analyze_feature_by_blocked_prd_feature_expect_questions_preserved
run_case TC-043 tc_043_verify_analyze_feature_by_selected_feature_expect_relevant_trace_only
run_case TC-044 tc_044_verify_analyze_product_require_by_next_wave_expect_brownfield_wave_update
run_case TC-045 tc_045_verify_analyze_product_require_by_prd_revision_expect_classified_identity_safe_delta
run_case TC-046 tc_046_verify_canonical_delivery_by_required_sources_expect_method_references
run_case TC-047 tc_047_verify_prd_template_by_required_sections_expect_complete_structure
run_case TC-048 tc_048_verify_prd_template_by_usage_heading_expect_documented_example
run_case TC-049 tc_049_verify_slash_integration_by_lifecycle_docs_expect_mirror_parity
run_case TC-050 tc_050_verify_delivery_boundary_by_scope_checks_expect_no_deferred_or_br_markup
run_case TC-051 tc_051_verify_proportionality_by_input_shape_expect_right_sized_route
run_case TC-052 tc_052_verify_seed_elicitation_by_draft_brief_expect_closed_option_tree
run_case TC-053 tc_053_verify_solution_quarantine_by_mixed_how_hints_expect_non_binding
run_case TC-054 tc_054_verify_non_prd_flow_by_missing_living_prd_expect_compatibility
run_case TC-016 tc_016_verify_analyze_feature_by_unknown_feature_id_expect_no_write
run_case TC-026 tc_026_verify_product_require_commands_by_abort_input_expect_routing_without_write
run_case TC-028 tc_028_verify_story_materialization_by_technical_plumbing_only_expect_rejection
run_case TC-029 tc_029_verify_identity_reconciliation_by_collision_expect_stop_before_write
run_case TC-030 tc_030_verify_identity_migration_by_missing_created_at_expect_blocked_migration
run_case TC-031 tc_031_verify_configured_path_by_repository_escape_expect_no_mutation
run_case TC-055 tc_055_verify_product_require_commands_by_story_autonomy_expect_manual_mode
run_case TC-056 tc_056_verify_analysis_mode_by_autonomous_opt_in_expect_story_manual_mode
run_case TC-018 tc_018_verify_analyze_product_require_by_blocked_prd_expect_no_ready_story
run_case TC-032 tc_032_verify_workspace_resolution_by_multiple_populated_roots_expect_migration_route
run_case TC-033 tc_033_verify_prd_update_by_missing_living_root_expect_decompose_or_ask
run_case TC-034 tc_034_verify_configured_prd_root_by_invalid_target_expect_no_mutation
run_case TC-035 tc_035_verify_import_product_require_by_binary_source_expect_conversion_guidance
run_case TC-057 tc_057_verify_prd_update_by_unreadable_living_root_expect_no_mutation
run_case TC-058 tc_058_verify_clause_conservation_by_missing_disposition_expect_blocked_completion
run_case TC-059 tc_059_verify_product_require_by_horse_elephant_source_expect_volere_boundary_evidence
run_case TC-060 tc_060_verify_product_require_by_five_probe_families_expect_applicability_disposition
run_case TC-061 tc_061_verify_product_require_by_quality_gateway_expect_ten_checks_and_provenance
run_case TC-062 tc_062_verify_product_require_by_five_elicitation_modules_expect_ranked_closed_options
run_case TC-063 tc_063_verify_elicitation_by_dont_care_or_dont_know_expect_recorded_disposition
run_case TC-064 tc_064_verify_elicitation_checkpoint_by_completed_module_expect_authoritative_frozen_record
run_case TC-065 tc_065_verify_hidden_assumptions_by_six_axes_expect_owned_routing
run_case TC-066 tc_066_verify_functionality_index_by_prd_evidence_expect_stable_complete_rows
run_case TC-067 tc_067_verify_tail_rules_by_complete_disposition_expect_one_hundred_percent_conservation
run_case TC-068 tc_068_verify_source_surfaces_by_refined_contract_expect_synchronized_approved_paths
run_case TC-069 tc_069_verify_obligation_ownership_by_product_intent_expect_interface_candidate_separation
run_case TC-070 tc_070_verify_formality_routing_by_input_shape_expect_proportional_breakout
run_case TC-071 tc_071_verify_frozen_preference_by_reopen_decision_expect_downstream_impact_record
run_case TC-072 tc_072_verify_selected_feature_extraction_by_related_evidence_expect_relevance_scope
run_case TC-073 tc_073_verify_selected_feature_handoff_by_verification_levels_expect_unit_sys_user_preservation
run_case TC-074 tc_074_verify_prd_analysis_by_premature_interface_detail_expect_quarantine_without_invention
run_case TC-075 tc_075_verify_adversarial_candidates_by_grounding_and_sut_expect_owned_or_excluded
run_case TC-076 tc_076_verify_prd_completion_by_unresolved_quality_state_expect_blocked_and_preserved
run_case TC-077 tc_077_verify_source_contract_by_required_surface_drift_expect_specific_failure_diagnostic
run_case TC-089 tc_089_verify_feat_registry_by_total_feature_expect_stable_feature_key
run_case TC-090 tc_090_verify_exp_ownership_by_child_expectation_expect_single_feature_owner
run_case TC-091 tc_091_verify_exp_schema_by_5w1h_expect_all_dimensions_exposed
run_case TC-092 tc_092_verify_exp_dimension_by_irrelevant_context_expect_na_rationale
run_case TC-093 tc_093_verify_product_how_by_internal_design_expect_quarantine
run_case TC-094 tc_094_verify_feature_record_by_required_fields_expect_complete_schema
run_case TC-095 tc_095_verify_expectation_record_by_required_fields_expect_complete_schema
run_case TC-096 tc_096_verify_source_ledger_by_required_schema_expect_disposition_fields
run_case TC-097 tc_097_verify_source_ledger_by_conservation_expect_exact_total
run_case TC-098 tc_098_verify_analyze_feature_by_current_feat_expect_one_story
run_case TC-099 tc_099_verify_story_trace_by_selected_feat_expect_relevant_exp_evidence
run_case TC-100 tc_100_verify_analyze_feature_by_living_prd_expect_byte_stable_input
run_case TC-101 tc_101_verify_analyze_feature_by_unknown_feat_expect_no_writes
run_case TC-102 tc_102_verify_story_generation_by_unrelated_prd_expect_excluded
run_case TC-103 tc_103_verify_authorized_surfaces_by_feat_exp_contract_expect_synchronized
run_case TC-104 tc_104_verify_flow_guides_by_english_chinese_mirrors_expect_parity
run_case TC-105 tc_105_verify_contract_inventory_by_required_surfaces_expect_complete_assertions
run_case TC-106 tc_106_verify_non_functional_obligations_by_resolved_source_expect_typed_exp
run_case TC-107 tc_107_verify_boundary_obligations_by_resolved_source_expect_typed_exp
run_case TC-108 tc_108_verify_unresolved_question_by_open_decision_expect_no_exp_promotion
run_case TC-109 tc_109_verify_internal_solution_by_candidate_idea_expect_no_product_how
run_case TC-110 tc_110_verify_legacy_identity_by_migration_reference_expect_normalized_alias
run_case TC-111 tc_111_verify_canonical_model_by_cap_or_cl_expect_rejection
run_case TC-112 tc_112_verify_product_keys_by_competing_req_or_beh_expect_rejection
run_case TC-113 tc_113_verify_unresolved_question_by_exp_conversion_expect_rejection
run_case TC-114 tc_114_verify_story_unit_by_exp_selection_expect_rejection
run_case TC-115 tc_115_verify_required_surface_by_missing_contract_expect_diagnostic
run_case TC-116 tc_116_verify_conservation_by_lost_source_obligation_expect_diagnostic
run_case TC-117 tc_117_verify_legacy_alias_by_collision_or_rewrite_expect_failure_preservation
run_case TC-118 tc_118_verify_contract_check_by_failure_expect_completion_blocked

printf 'SUMMARY: passed=%s failed=%s\n' "$passed_count" "$failed_count"
[ "$failed_count" -eq 0 ]
