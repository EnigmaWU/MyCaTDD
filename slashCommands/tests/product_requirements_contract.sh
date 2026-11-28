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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md
# @[SourceUT]: README_ProductRequirementsDetailDesign.md
# @[VerifyDesign]: README_DetailVerifyDesign.md
# @[Template]: P0 functional comment skeleton; the POSIX shell target has no language-specific CaTDD implementation template
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED (all 45 active TCs)
#
# OVERVIEW:
#   This skeleton proves that the implemented slash-command and method-prompt
#   sources expose the Product Requirements contracts accepted by the story.
#   It inspects repository files only. It does not execute product behavior,
#   access the network, or mutate the source tree.
#
# DISCOVERY SCOPE:
#   SUT=slashCommands+methodPrompts source contracts
#   feature=product_requirements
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
#   review=TEST_reviewFuncTestsSkeleton
#
# DESIGN GATE SUMMARY:
#   active_tcs=45
#   historical_superseded_tcs=10
#   active_routing=Typical 26 | Edge 4 | Misuse 8 | Fault 7
#   cardinality=PASS: each active TC covers one TP and one owning AC
#   discovery_status=PASS for the reviewed source scope
#   ready_for_implementation=yes for test implementation
#
# IMPLEMENTATION STATE:
#   All 45 active TCs have executable four-phase bodies and pass against the
#   implemented Product Requirements source contracts.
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
#   Required validation before product-code work:
#     TEST_reviewFuncTestsSkeleton -> SPEC_implTests (valid RED) ->
#     SPEC_reviewImplTests -> SPEC_implProductCodes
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-01
# @[SourceUT]: README_ProductRequirementsDetailDesign.md#SPEC_importProductRequire
# @[Status]: mockSysRtm ➖ N/A (no injected runtime) | realSysRtm 🟢 GREEN/PASSED

tc_001_verify_import_product_require_by_valid_prd_expect_lossless_intake() {
    #===>>> SETUP <<<===
    repo_root=$1
    sut_file="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_importProductRequire.md"
    source_spec="$repo_root/.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md"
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-08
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-10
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-11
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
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
# @[Brief]: Given a current PRD-CAP-* ID, inspect story creation, registration, and feature/clause trace.
# @[Expect]: The command MUST create and register one story with PRD feature, clause, and fit-criterion trace.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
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
# @[Expect]: The story MUST trace the selected PRD-CAP and relevant PRD-CL/fit IDs and MUST NOT copy unrelated PRD content.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-07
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-07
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
# @[SourceScope]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#scope
# @[SourcePlan]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory-Tasks.md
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
# @[SourceScope]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#scope
# @[SourcePlan]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory-Tasks.md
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
# @[SourceCompletion]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#story-completion-conditions-epic-e34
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
# @[SourceScope]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#scope
# @[SourcePlan]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory-Tasks.md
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
# @[SourceCompletion]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#story-completion-conditions-epic-e34
# @[SourcePlan]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory-Tasks.md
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-03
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-03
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-03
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-05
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-06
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-07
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Typical-09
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Edge-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-01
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Misuse-02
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
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261118-prd-specflow-support-UserStory.md#US-261118.221254-AC-Fault-02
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
        file_matches_all "$method" 'Product Requirements' 'youWantR' 'PRD-CAP' 'PRD-CL' 'wave' 'quarantin' 'handoff'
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
        'one story with PRD feature, clause, and fit trace' \
        file_matches_all "$target" 'prd_feature_id' 'PRD-CAP' 'PRD-CL' 'fit' 'one.*story'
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
        '100 percent clause conservation with four dispositions' \
        file_matches_all "$target" '100%' 'MATERIALIZED' 'WAITING_ROOM' 'ARCH_DRIVER' 'EXCLUDED'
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
        file_matches_all "$target" 'PRD-CAP' 'PRD-CL' 'fit' 'unrelated'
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
        file_matches_all "$target" 'PAM Goals' 'Work and Product Boundary' 'BUC' 'PUC' 'Brown Cow' 'Domain Glossary' 'Event-CRUD' 'Non-Event' 'Fit-Criterion Ledger' 'Workflow Invariants' 'Hidden NFR Sweep' 'Dependency DAG' 'Waiting Room' 'Open Issues' 'Candidate Solution Ideas' 'Brownfield Touchpoints'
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
# SELECTED TEST EXECUTION
#=================================================================================================
VERIFY_KEYPOINT() {
    keypoint_name=$1
    expected=$2
    shift 2

    if "$@"; then
        printf 'VERIFY_KEYPOINT_%s: PASS\n' "$keypoint_name"
    else
        printf 'VERIFY_KEYPOINT_%s: FAIL: expected %s\n' "$keypoint_name" "$expected" >&2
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

printf 'SUMMARY: passed=%s failed=%s\n' "$passed_count" "$failed_count"
[ "$failed_count" -eq 0 ]
