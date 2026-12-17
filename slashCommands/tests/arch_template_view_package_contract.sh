#!/usr/bin/env sh
set -eu

#=================================================================================================
# Architecture Template & View-Package Source-Contract Test (CaTDD P0 Skeleton)
#=================================================================================================
# @[SUT]: slashCommands architecture templates (README_ArchDesignTemplate.md, README_Template.md) + SPEC_{take,update,review}ArchDesign.md commands + scripts/test_readme_templates.sh
# @[TestLevel]: UnitTesting
# @[TestScope]: mockSysRtm
# @[Story]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[CreatedAt]: 2026-12-06T21:44:02+08:00
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED (28/28 P0 TCs passing after SPEC_implProductCodes) | realSysRtm ➖ N/A (source-only contract; no external runtime)
#
# OVERVIEW:
#   Comment-alive P0 Functional test skeleton proving that the refined architecture
#   template (README_ArchDesignTemplate.md), overview template (README_Template.md),
#   synchronized SPEC_{take,update,review}ArchDesign.md commands, and additive
#   scripts/test_readme_templates.sh assertions satisfy all 9 CaTDD-ACs of
#   US-catddMaintainer-refineArchTemplateViewPackage (US-261206.214402).
#   Inspects local repository files read-only and uses isolated mktemp -d copies
#   for negative drift/mutation checks. Zero network calls, zero source mutations.
#
# DISCOVERY SCOPE:
#   SUT=slashCommands architecture templates + SPEC_*ArchDesign commands + test_readme_templates.sh
#   feature=arch_template_view_package
#   in_scope_classes=P0 Functional (Typical, Edge, Misuse, Fault)
#   level=UnitTesting
#   scope=mockSysRtm (realSysRtm N/A)
#   discovery_ledger=slashCommands/tests/README_ArchTemplateViewPackageDetailVerifyDesign.md
#
# FLOW COUPLING DECISION:
#   orchestrator=SPEC_designTests
#   priority=P0 Functional (ValidFunc: Typical + Edge; InvalidFunc: Misuse + Fault)
#   route=TEST_designFuncTestsSkeleton
#   inspected=SPEC_designTests.md, TEST_designFuncTestsSkeleton.md,
#             TEST_reviewFuncTestsSkeleton.md, P0-FuncTestsFlow.md,
#             CaTDD_methodPrompt.md, CaTDD_methodPrompt-testPointDiscovery.md,
#             CaTDD_methodPrompt-testStructure.md, and all four P0 category prompts
#             (Typical, Edge, Misuse, Fault)
#   promotion=P1/P2/P3 not promoted (N/A per Story Completion Conditions EPIC E3.4:
#             no runtime state machine, concurrency model, or separate P2/P3 skeleton
#             required; backward compatibility and offline safety live in P0 TP-14,
#             TP-17, TP-24, TP-25, TP-28)
#   review=TEST_reviewFuncTestsSkeleton (REQUIRED blocking gate before SPEC_implTests)
#
# DESIGN GATE SUMMARY:
#   active_tcs=28 (Typical 16 | Edge 4 | Misuse 4 | Fault 4)
#   cardinality=PASS: 1 US -> 9 ACs -> 28 TPs -> 28 TCs (1:1 TP-to-TC, 0 unassigned)
#   discovery_status=PASS (28 DESIGNED / 0 QUESTION / 0 EXCLUDED / 0 REFERRED / 0 GAP)
#   skeleton_review=PASS (TEST_reviewFuncTestsSkeleton, advisory SKEL-ADV-01..03)
#   ready_for_implementation=yes
#   executable_bodies=28 implemented (strict 4-phase SETUP/BEHAVIOR/VERIFY/CLEANUP + VERIFY_KEYPOINT)
#
# IMPLEMENTATION RED EVIDENCE:
#   validation=sh slashCommands/tests/arch_template_view_package_contract.sh
#   result=SUMMARY: passed=4 failed=24 (exit_code=1; broken_count=0)
#   new_contract_RED=TC-01..16, TC-18..23, TC-26..27 (24 TCs failing strictly on domain VERIFY assertions)
#   pre_existing_GREEN=TC-17, TC-24, TC-25, TC-28 (4 baseline regression TCs per DD-ADV-02)
#   advisories_applied=SKEL-ADV-01 (comment-stripped net scan on TC-25), SKEL-ADV-02 (section-scoped C4 absence on TC-01), SKEL-ADV-03 (clean-pass + mutated-fail on TC-23)
#
# IMPLEMENTATION GREEN EVIDENCE:
#   validation=sh slashCommands/tests/arch_template_view_package_contract.sh
#   result=SUMMARY: passed=28 failed=0 (exit_code=0; verified prior to updating @[Status] comments; zero executable test lines modified)
#   repo_validators=test_readme_templates.sh PASS | test_documentation_contract.sh PASS | test_slashcommands_complete.sh PASS | check_readme_mirror.sh PASS | test_specflow_take_plan.sh PASS | product_requirements_contract.sh 94/94 PASS
#
# IMPLEMENTATION HANDOFF (tc_slices — ordered P0-first; file-level writes serialized,
# independent product-source slices marked [P]):
#
#   tc_slice P0-TYP-01 (View-Set Selection):
#     US=US-catddMaintainer-refineArchTemplateViewPackage
#     AC=US-261206.214402-AC-Typical-01
#     TP=US-261206.214402-TP-01, US-261206.214402-TP-02, US-261206.214402-TP-03
#     TC=US-261206.214402-TC-01, US-261206.214402-TC-02, US-261206.214402-TC-03
#     Category=Typical; Target=slashCommands/tests/arch_template_view_package_contract.sh
#     Dependencies=README_ArchDesignTemplate.md (View-Set Selection & Architecture Views)
#     Validation=TEST_reviewFuncTestsSkeleton PASS -> SPEC_implTests RED -> SPEC_reviewImplTests
#
#   tc_slice P0-TYP-02 [P] (View Packet & Packaging):
#     US=US-catddMaintainer-refineArchTemplateViewPackage
#     AC=US-261206.214402-AC-Typical-02
#     TP=US-261206.214402-TP-04, US-261206.214402-TP-05, US-261206.214402-TP-06
#     TC=US-261206.214402-TC-04, US-261206.214402-TC-05, US-261206.214402-TC-06
#     Category=Typical; Target=slashCommands/tests/arch_template_view_package_contract.sh
#     Dependencies=README_ArchDesignTemplate.md (8-element packet, inline/split invariants, Detail/Verify links)
#     Validation=TEST_reviewFuncTestsSkeleton PASS -> SPEC_implTests RED -> SPEC_reviewImplTests
#
#   tc_slice P0-TYP-03 [P] (Placeholders & Unified Correspondence):
#     US=US-catddMaintainer-refineArchTemplateViewPackage
#     AC=US-261206.214402-AC-Typical-03
#     TP=US-261206.214402-TP-07, US-261206.214402-TP-08
#     TC=US-261206.214402-TC-07, US-261206.214402-TC-08
#     Category=Typical; Target=slashCommands/tests/arch_template_view_package_contract.sh
#     Dependencies=README_ArchDesignTemplate.md (N/A because, TBD by, Unified Cross-View Correspondence)
#     Validation=TEST_reviewFuncTestsSkeleton PASS -> SPEC_implTests RED -> SPEC_reviewImplTests
#
#   tc_slice P0-TYP-04 [P] (When/Where/Why & Two-Tier Documentation Roadmap):
#     US=US-catddMaintainer-refineArchTemplateViewPackage
#     AC=US-261206.214402-AC-Typical-04
#     TP=US-261206.214402-TP-09, US-261206.214402-TP-10, US-261206.214402-TP-26, US-261206.214402-TP-27
#     TC=US-261206.214402-TC-09, US-261206.214402-TC-10, US-261206.214402-TC-26, US-261206.214402-TC-27
#     Category=Typical; Target=slashCommands/tests/arch_template_view_package_contract.sh
#     Dependencies=README_Template.md + README_ArchDesignTemplate.md (Option A When/Where/Why + 3b two-tier roadmap)
#     Validation=TEST_reviewFuncTestsSkeleton PASS -> SPEC_implTests RED -> SPEC_reviewImplTests
#
#   tc_slice P0-TYP-05 [P] (Command Synchronization & Legacy Preservation):
#     US=US-catddMaintainer-refineArchTemplateViewPackage
#     AC=US-261206.214402-AC-Typical-05
#     TP=US-261206.214402-TP-11, US-261206.214402-TP-12, US-261206.214402-TP-13, US-261206.214402-TP-14
#     TC=US-261206.214402-TC-11, US-261206.214402-TC-12, US-261206.214402-TC-13, US-261206.214402-TC-14
#     Category=Typical; Target=slashCommands/tests/arch_template_view_package_contract.sh
#     Dependencies=SPEC_{take,update,review}ArchDesign.md + scripts/test_readme_templates.sh
#     Validation=TEST_reviewFuncTestsSkeleton PASS -> SPEC_implTests RED -> SPEC_reviewImplTests
#
#   tc_slice P0-EDGE-01 (Non-C4 View Sets & Linked-File Split Packets):
#     US=US-catddMaintainer-refineArchTemplateViewPackage
#     AC=US-261206.214402-AC-Edge-01
#     TP=US-261206.214402-TP-15, US-261206.214402-TP-16
#     TC=US-261206.214402-TC-15, US-261206.214402-TC-16
#     Category=Edge; Target=slashCommands/tests/arch_template_view_package_contract.sh
#     Dependencies=SPEC_{take,update,review}ArchDesign.md
#     Validation=TEST_reviewFuncTestsSkeleton PASS -> SPEC_implTests RED -> SPEC_reviewImplTests
#
#   tc_slice P0-EDGE-02 [P] (verification_only Scope & Optional Pairwise Tables):
#     US=US-catddMaintainer-refineArchTemplateViewPackage
#     AC=US-261206.214402-AC-Edge-02
#     TP=US-261206.214402-TP-17, US-261206.214402-TP-18
#     TC=US-261206.214402-TC-17, US-261206.214402-TC-18
#     Category=Edge; Target=slashCommands/tests/arch_template_view_package_contract.sh
#     Dependencies=SPEC_{take,review}ArchDesign.md + README_ArchDesignTemplate.md (note DD-ADV-02: TC-17 pre-existing regression)
#     Validation=TEST_reviewFuncTestsSkeleton PASS -> SPEC_implTests RED -> SPEC_reviewImplTests
#
#   tc_slice P0-MISUSE-01 (SPEC_reviewArchDesign Rejection Gates):
#     US=US-catddMaintainer-refineArchTemplateViewPackage
#     AC=US-261206.214402-AC-Misuse-01
#     TP=US-261206.214402-TP-19, US-261206.214402-TP-20, US-261206.214402-TP-21, US-261206.214402-TP-22
#     TC=US-261206.214402-TC-19, US-261206.214402-TC-20, US-261206.214402-TC-21, US-261206.214402-TC-22
#     Category=Misuse; Target=slashCommands/tests/arch_template_view_package_contract.sh
#     Dependencies=SPEC_reviewArchDesign.md (4 REVISE -> SPEC_updateArchDesign gates)
#     Validation=TEST_reviewFuncTestsSkeleton PASS -> SPEC_implTests RED -> SPEC_reviewImplTests
#
#   tc_slice P0-FAULT-01 (Drift Detection, Legacy Regression, Scope Isolation & Live Validators):
#     US=US-catddMaintainer-refineArchTemplateViewPackage
#     AC=US-261206.214402-AC-Fault-01
#     TP=US-261206.214402-TP-23, US-261206.214402-TP-24, US-261206.214402-TP-25, US-261206.214402-TP-28
#     TC=US-261206.214402-TC-23, US-261206.214402-TC-24, US-261206.214402-TC-25, US-261206.214402-TC-28
#     Category=Fault; Target=slashCommands/tests/arch_template_view_package_contract.sh
#     Dependencies=Isolated mktemp -d fixtures + 5 repo validation scripts (note DD-ADV-02: TC-24, TC-25, TC-28 pre-existing regression)
#     Validation=TEST_reviewFuncTestsSkeleton PASS -> SPEC_implTests RED -> SPEC_reviewImplTests
#=================================================================================================

#=================================================================================================
# P0 Functional / ValidFunc / Typical Design Skeleton
#=================================================================================================
# @[SUT]: slashCommands architecture templates + SPEC_{take,update,review}ArchDesign.md + scripts/test_readme_templates.sh
# @[TestLevel]: UnitTesting
# @[TestScope]: mockSysRtm
# @[Class]: P0 Functional / ValidFunc
# @[Category]: Typical
# @[Priority]: P0
# @[Intent]: Prove core refined architecture template, overview template, When/Where/Why applicability, two-tier documentation roadmap, synchronized SPEC_*ArchDesign commands, and preserved legacy headings.
# @[UseWhen]: Standard software-centric or domain-selected architecture authoring follows the documented templates and commands.
# @[AvoidWhen]: The scenario focuses on non-C4/split/verification_only/pairwise edge variations, invalid draft rejection (Misuse), or drift/validator faults (Fault).
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-01, US-261206.214402-AC-Typical-02, US-261206.214402-AC-Typical-03, US-261206.214402-AC-Typical-04, US-261206.214402-AC-Typical-05
# @[TP]: US-261206.214402-TP-01, US-261206.214402-TP-02, US-261206.214402-TP-03, US-261206.214402-TP-04, US-261206.214402-TP-05, US-261206.214402-TP-06, US-261206.214402-TP-07, US-261206.214402-TP-08, US-261206.214402-TP-09, US-261206.214402-TP-10, US-261206.214402-TP-11, US-261206.214402-TP-12, US-261206.214402-TP-13, US-261206.214402-TP-14, US-261206.214402-TP-26, US-261206.214402-TP-27
# @[TC]: US-261206.214402-TC-01, US-261206.214402-TC-02, US-261206.214402-TC-03, US-261206.214402-TC-04, US-261206.214402-TC-05, US-261206.214402-TC-06, US-261206.214402-TC-07, US-261206.214402-TC-08, US-261206.214402-TC-09, US-261206.214402-TC-10, US-261206.214402-TC-11, US-261206.214402-TC-12, US-261206.214402-TC-13, US-261206.214402-TC-14, US-261206.214402-TC-26, US-261206.214402-TC-27
#=================================================================================================

# TC-01
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-01
# @[TP]: US-261206.214402-TP-01
# @[TC]: US-261206.214402-TC-01
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-01 | US-261206.214402-TP-01 | US-261206.214402-TC-01
# @[Name]: verifyArchTemplate_byOuterViewHeadings_expectNeutralViewPackets
# @[Purpose]: Prove README_ArchDesignTemplate.md removes hardcoded C4 Level 1/2/3 headings in favor of view-set-neutral View Packet slots.
# @[Brief]: Inspect ## Architecture Views in slashCommands/templates/README_ArchDesignTemplate.md for neutral View Packet headings and absence of hardcoded C4 Level headings.
# @[Expect]: ## Architecture Views MUST define neutral ### View Packet slots and MUST NOT hardcode ### C4 Level 1, ### C4 Level 2, or ### C4 Level 3 headings.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_01_verify_arch_template_by_outer_view_headings_expect_neutral_view_packets() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    require_readable_fixtures "$arch_tpl"

    #===>>> BEHAVIOR <<<===
    views_section=$(extract_h2_section "$arch_tpl" 'Architecture Views')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc01_neutral_view_packet_slots \
        '## Architecture Views defines neutral ### View Packet slots' \
        text_matches_all "$views_section" '^### View Packet '
    VERIFY_KEYPOINT tc01_no_hardcoded_c4_headings \
        '## Architecture Views does NOT hardcode ### C4 Level 1/2/3 headings (SKEL-ADV-02)' \
        text_matches_none "$views_section" '^### C4 Level 1' '^### C4 Level 2' '^### C4 Level 3'
    VERIFY_KEYPOINT tc01_view_set_neutral_intro \
        '## Architecture Views declares view-set-neutral authoring' \
        text_matches_all "$views_section" 'view-set-neutral|selected view set'

    #===>>> CLEANUP <<<===
    :
}

# TC-02
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-01
# @[TP]: US-261206.214402-TP-02
# @[TC]: US-261206.214402-TC-02
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-01 | US-261206.214402-TP-02 | US-261206.214402-TC-02
# @[Name]: verifyArchTemplate_byCandidateMatrix_expectDepthAndExclusionRationale
# @[Purpose]: Prove README_ArchDesignTemplate.md captures stakeholder-driven view selection with depth and excluded-view rationale before diagramming.
# @[Brief]: Inspect ### Stakeholder-Concern-View Candidate Matrix under ## View-Set Selection and Packaging in README_ArchDesignTemplate.md.
# @[Expect]: The matrix MUST record target stakeholders, concerns, depth enum (none, overview, moderate, detailed), packaging mode (inline / linked-file), and excluded-view rationale (N/A because ...).
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_02_verify_arch_template_by_candidate_matrix_expect_depth_and_exclusion_rationale() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    require_readable_fixtures "$arch_tpl"

    #===>>> BEHAVIOR <<<===
    selection_section=$(extract_h2_section "$arch_tpl" 'View-Set Selection and Packaging')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc02_candidate_matrix_heading \
        '## View-Set Selection and Packaging contains ### Stakeholder-Concern-View Candidate Matrix' \
        text_matches_all "$selection_section" '^### Stakeholder-Concern-View Candidate Matrix'
    VERIFY_KEYPOINT tc02_matrix_columns_and_depth_enum \
        'Stakeholder-Concern-View Candidate Matrix records stakeholders, concerns, depth enum, and packaging mode' \
        text_matches_all "$selection_section" 'Target Stakeholders' 'Concerns' 'none' 'overview' 'moderate' 'detailed' 'inline' 'linked-file'
    VERIFY_KEYPOINT tc02_excluded_view_rationale \
        'Stakeholder-Concern-View Candidate Matrix requires Excluded-View Rationale using N/A because' \
        text_matches_all "$selection_section" 'Excluded-View Rationale' 'N/A because'

    #===>>> CLEANUP <<<===
    :
}

# TC-03
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-01
# @[TP]: US-261206.214402-TP-03
# @[TC]: US-261206.214402-TC-03
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-01 | US-261206.214402-TP-03 | US-261206.214402-TC-03
# @[Name]: verifyArchTemplate_byViewSetComparison_expectFiveViewSetsWithC4Starter
# @[Purpose]: Prove README_ArchDesignTemplate.md compares all five candidate view sets by pros, cons, and applicable scope with C4 as recommended starter.
# @[Brief]: Inspect ### Candidate View-Set Comparison in README_ArchDesignTemplate.md for columns and all five view sets.
# @[Expect]: The table MUST include Pros, Cons, and Applicable Scope for C4 (recommended starter for ordinary software-centric systems), Views & Beyond (Module / C&C / Allocation), Rozanski & Woods Viewpoints, Kruchten 4+1, and Embedded / Digital-Media Pipeline-Hardware-RTOS.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_03_verify_arch_template_by_view_set_comparison_expect_five_view_sets_with_c4_starter() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    require_readable_fixtures "$arch_tpl"

    #===>>> BEHAVIOR <<<===
    selection_section=$(extract_h2_section "$arch_tpl" 'View-Set Selection and Packaging')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc03_comparison_columns \
        '### Candidate View-Set Comparison defines Pros, Cons, and Applicable Scope columns' \
        text_matches_all "$selection_section" '^### Candidate View-Set Comparison' 'Pros' 'Cons' 'Applicable Scope'
    VERIFY_KEYPOINT tc03_c4_recommended_starter \
        'C4 is explicitly positioned as Recommended starter for ordinary software-centric systems' \
        text_matches_all "$selection_section" 'C4' 'Recommended starter' 'software-centric'
    VERIFY_KEYPOINT tc03_other_four_view_sets \
        'All four non-C4 candidate view sets are compared (Views & Beyond, Rozanski & Woods, Kruchten 4+1, Embedded/Digital-Media)' \
        text_matches_all "$selection_section" 'Views & Beyond' 'Module' 'C&C' 'Allocation' 'Rozanski & Woods' 'Kruchten 4\+1' 'Embedded' 'Digital-Media' 'RTOS'

    #===>>> CLEANUP <<<===
    :
}

# TC-04
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-02
# @[TP]: US-261206.214402-TP-04
# @[TC]: US-261206.214402-TC-04
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-02 | US-261206.214402-TP-04 | US-261206.214402-TC-04
# @[Name]: verifyArchTemplate_byViewPacketSchema_expectEightMandatoryElements
# @[Purpose]: Prove every selected view packet in README_ArchDesignTemplate.md carries the 8 mandatory Views-and-Beyond elements.
# @[Brief]: Inspect the View Packet template under ## Architecture Views in README_ArchDesignTemplate.md.
# @[Expect]: Each View Packet MUST define Purpose & Intended Readers, Primary Presentation, Notation Key, Element and Relationship Catalog, Context, Interface and Behavior Links, Variability Guide, and Rationale.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-02
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_04_verify_arch_template_by_view_packet_schema_expect_eight_mandatory_elements() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    require_readable_fixtures "$arch_tpl"

    #===>>> BEHAVIOR <<<===
    views_section=$(extract_h2_section "$arch_tpl" 'Architecture Views')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc04_packet_first_four \
        'View Packet defines Purpose & Intended Readers, Primary Presentation, Notation Key, and Element and Relationship Catalog' \
        text_matches_all "$views_section" 'Purpose & Intended Readers' 'Primary Presentation' 'Notation Key' 'Element and Relationship Catalog'
    VERIFY_KEYPOINT tc04_packet_last_four \
        'View Packet defines Context, Interface and Behavior Links, Variability Guide, and Rationale' \
        text_matches_all "$views_section" 'Context' 'Interface and Behavior Links' 'Variability Guide' 'Rationale'
    VERIFY_KEYPOINT tc04_catalog_columns \
        'Element and Relationship Catalog table captures element/relation, type, responsibility/semantics, and owner/quantum' \
        text_matches_all "$views_section" 'Element / Relation' 'Type' 'Responsibility' 'Owner / Quantum'

    #===>>> CLEANUP <<<===
    :
}

# TC-05
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-02
# @[TP]: US-261206.214402-TP-05
# @[TC]: US-261206.214402-TC-05
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-02 | US-261206.214402-TP-05 | US-261206.214402-TC-05
# @[Name]: verifyArchTemplate_byPackagingDiscipline_expectInlineDefaultAndSplitInvariants
# @[Purpose]: Prove README_ArchDesignTemplate.md defaults to inline view packets and cleanly separates advisory MAY split heuristics from mandatory MUST post-split invariants.
# @[Brief]: Inspect ### Packaging and Placeholder Discipline in README_ArchDesignTemplate.md.
# @[Expect]: Packaging MUST default to inline, state advisory MAY complexity split heuristics (>4 moderate/detailed views, roughly 500 lines, or multi-team ownership), and mandate MUST post-split invariants (README_ArchDesign.md master index + 8-element linked view packets).
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-02
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_05_verify_arch_template_by_packaging_discipline_expect_inline_default_and_split_invariants() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    require_readable_fixtures "$arch_tpl"

    #===>>> BEHAVIOR <<<===
    selection_section=$(extract_h2_section "$arch_tpl" 'View-Set Selection and Packaging')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc05_inline_default \
        '### Packaging and Placeholder Discipline defaults to inline packaging inside README_ArchDesign.md' \
        text_matches_all "$selection_section" '^### Packaging and Placeholder Discipline' 'Default Packaging' 'inline' 'README_ArchDesign\.md'
    VERIFY_KEYPOINT tc05_advisory_split_heuristics \
        'Advisory MAY complexity split heuristics cover >4 moderate/detailed views, ~500 lines, or multi-team ownership' \
        text_matches_all "$selection_section" 'MAY' 'linked-file' '(>4|more than 4)' '500 lines' 'multi-team'
    VERIFY_KEYPOINT tc05_mandatory_post_split_invariants \
        'Mandatory MUST post-split invariants keep README_ArchDesign.md as master index and enforce 8-element linked files' \
        text_matches_all "$selection_section" 'MUST' 'master index' '8-element'

    #===>>> CLEANUP <<<===
    :
}

# TC-06
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-02
# @[TP]: US-261206.214402-TP-06
# @[TC]: US-261206.214402-TC-06
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-02 | US-261206.214402-TP-06 | US-261206.214402-TC-06
# @[Name]: verifyArchTemplate_byInterfaceBehaviorLinks_expectAuthoritativeDocLinks
# @[Purpose]: Prove architecture view packets link to authoritative DetailDesign/StateDesign/VerifyDesign docs rather than duplicating interface or behavior detail.
# @[Brief]: Inspect Interface and Behavior Links and Authoritative Linking Rule in README_ArchDesignTemplate.md.
# @[Expect]: The template MUST require linking interface and behavior detail to authoritative README_DetailDesign.md, README_StateDesign.md, README_ErrorDesign.md, README_DetailVerifyDesign.md, or README_ArchVerifyDesign.md surfaces instead of duplicating them.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-02
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_06_verify_arch_template_by_interface_behavior_links_expect_authoritative_doc_links() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    require_readable_fixtures "$arch_tpl"

    #===>>> BEHAVIOR <<<===
    selection_section=$(extract_h2_section "$arch_tpl" 'View-Set Selection and Packaging')
    views_section=$(extract_h2_section "$arch_tpl" 'Architecture Views')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc06_authoritative_linking_rule \
        'Packaging discipline states Authoritative Linking Rule prohibiting DetailDesign duplication' \
        text_matches_all "$selection_section" 'Authoritative Linking Rule' 'MUST' 'duplicat'
    VERIFY_KEYPOINT tc06_authoritative_targets_named \
        'Linking rule names README_DetailDesign.md, README_StateDesign.md, README_ErrorDesign.md, README_DetailVerifyDesign.md, and README_ArchVerifyDesign.md' \
        text_matches_all "$selection_section" 'README_DetailDesign\.md' 'README_StateDesign\.md' 'README_ErrorDesign\.md' 'README_DetailVerifyDesign\.md' 'README_ArchVerifyDesign\.md'
    VERIFY_KEYPOINT tc06_packet_interface_behavior_slot \
        'View Packet exposes Interface and Behavior Links pointing to authoritative docs rather than duplicating' \
        text_matches_all "$views_section" 'Interface and Behavior Links' 'README_DetailDesign\.md'

    #===>>> CLEANUP <<<===
    :
}

# TC-07
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-03
# @[TP]: US-261206.214402-TP-07
# @[TC]: US-261206.214402-TC-07
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-03 | US-261206.214402-TP-07 | US-261206.214402-TC-07
# @[Name]: verifyArchTemplate_byPlaceholderDiscipline_expectExplicitNaAndTbdSyntax
# @[Purpose]: Prove README_ArchDesignTemplate.md forbids silent blank cells and bare TBD markers.
# @[Brief]: Inspect Placeholder Discipline and View Packet guidance in README_ArchDesignTemplate.md.
# @[Expect]: Omitted sections MUST use N/A because <reason> and unknown architecture facts MUST use TBD by <owner/date or milestone>; blank cells and bare TBD MUST be forbidden.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-03
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_07_verify_arch_template_by_placeholder_discipline_expect_explicit_na_and_tbd_syntax() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    require_readable_fixtures "$arch_tpl"

    #===>>> BEHAVIOR <<<===
    selection_section=$(extract_h2_section "$arch_tpl" 'View-Set Selection and Packaging')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc07_na_because_syntax \
        'Omitted sections MUST use N/A because <reason>' \
        text_matches_all "$selection_section" 'Placeholder Discipline' 'N/A because'
    VERIFY_KEYPOINT tc07_tbd_by_syntax \
        'Unknown facts MUST use TBD by <owner/date or milestone>' \
        text_matches_all "$selection_section" 'TBD by <owner/date or milestone>'
    VERIFY_KEYPOINT tc07_forbid_blank_and_bare_tbd \
        'Silent blank cells and bare TBD markers are explicitly forbidden' \
        text_matches_all "$selection_section" 'never blank' 'bare `TBD`|bare TBD'

    #===>>> CLEANUP <<<===
    :
}

# TC-08
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-03
# @[TP]: US-261206.214402-TP-08
# @[TC]: US-261206.214402-TC-08
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-03 | US-261206.214402-TP-08 | US-261206.214402-TC-08
# @[Name]: verifyArchTemplate_byCrossViewCorrespondence_expectUnifiedElementTable
# @[Purpose]: Prove README_ArchDesignTemplate.md maps canonical elements explicitly across module, runtime, deployment, and other selected views.
# @[Brief]: Inspect ## Cross-View Element Correspondence in README_ArchDesignTemplate.md.
# @[Expect]: The template MUST define ### Unified Cross-View Correspondence Table mapping Canonical Concept / Module, Quantum (Q-ID), Module / Static View Element, Runtime / C&C Element, Deployment / Install Unit, and Other Selected View Element.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-03
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_08_verify_arch_template_by_cross_view_correspondence_expect_unified_element_table() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    require_readable_fixtures "$arch_tpl"

    #===>>> BEHAVIOR <<<===
    corr_section=$(extract_h2_section "$arch_tpl" 'Cross-View Element Correspondence')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc08_unified_heading \
        '## Cross-View Element Correspondence defines ### Unified Cross-View Correspondence Table' \
        text_matches_all "$corr_section" '^### Unified Cross-View Correspondence Table'
    VERIFY_KEYPOINT tc08_unified_columns \
        'Unified table maps Canonical Concept / Module, Q-ID, Module / Static, Runtime / C&C, Deployment / Install, and Other Selected View' \
        text_matches_all "$corr_section" 'Canonical Concept / Module' 'Q-ID' 'Module / Static View Element' 'Runtime / C&C Element' 'Deployment / Install Unit' 'Other Selected View Element'

    #===>>> CLEANUP <<<===
    :
}

# TC-09
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-04
# @[TP]: US-261206.214402-TP-09
# @[TC]: US-261206.214402-TC-09
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-04 | US-261206.214402-TP-09 | US-261206.214402-TC-09
# @[Name]: verifyOverviewTemplate_bySpecDocsIndex_expectFileLevelReadersAndQuestions
# @[Purpose]: Prove README_Template.md provides the compact Tier-1 file-level SPEC reader/question index without duplicating view-packet internals.
# @[Brief]: Inspect ## SPEC Docs and ## Maintenance Rule in slashCommands/templates/README_Template.md.
# @[Expect]: ## SPEC Docs MUST include Primary Readers & Questions Answered, ## Maintenance Rule MUST preserve WHAT/WHY focus, and README_Template.md MUST NOT duplicate Notation Key or Element and Relationship Catalog view-packet details.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-04
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#2-readme_templatemd-tier-1-index-contract
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_09_verify_overview_template_by_spec_docs_index_expect_file_level_readers_and_questions() {
    #===>>> SETUP <<<===
    repo_root=$1
    readme_tpl="$repo_root/slashCommands/templates/README_Template.md"
    require_readable_fixtures "$readme_tpl"

    #===>>> BEHAVIOR <<<===
    spec_docs_section=$(extract_h2_section "$readme_tpl" 'SPEC Docs')
    maintenance_section=$(extract_h2_section "$readme_tpl" 'Maintenance Rule')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc09_spec_docs_readers_column \
        '## SPEC Docs adds compact file-level Primary Readers & Questions Answered column' \
        text_matches_all "$spec_docs_section" 'Primary Readers & Questions Answered' 'README_ArchDesign'
    VERIFY_KEYPOINT tc09_maintenance_rule_what_why \
        '## Maintenance Rule preserves WHAT and WHY focus' \
        text_matches_all "$maintenance_section" 'WHAT' 'WHY'
    VERIFY_KEYPOINT tc09_no_view_packet_internals \
        'README_Template.md does NOT duplicate Notation Key or Element and Relationship Catalog view-packet internals' \
        file_matches_none "$readme_tpl" 'Notation Key' 'Element and Relationship Catalog'

    #===>>> CLEANUP <<<===
    :
}

# TC-10
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-04
# @[TP]: US-261206.214402-TP-10
# @[TC]: US-261206.214402-TC-10
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-04 | US-261206.214402-TP-10 | US-261206.214402-TC-10
# @[Name]: verifyArchTemplate_byDocumentationRoadmap_expectRoleQuestionViewRouting
# @[Purpose]: Prove README_ArchDesignTemplate.md owns the detailed Tier-2 Architecture Documentation Roadmap.
# @[Brief]: Inspect ## Architecture Documentation Roadmap in README_ArchDesignTemplate.md.
# @[Expect]: The roadmap table MUST map Reader / Role, Questions Answered, Primary View Packet(s), and Related SPEC Docs with starter stakeholder rows.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-04
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_10_verify_arch_template_by_documentation_roadmap_expect_role_question_view_routing() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    require_readable_fixtures "$arch_tpl"

    #===>>> BEHAVIOR <<<===
    roadmap_section=$(extract_h2_section "$arch_tpl" 'Architecture Documentation Roadmap')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc10_roadmap_columns \
        '## Architecture Documentation Roadmap maps Reader / Role, Questions Answered, Primary View Packet(s), and Related SPEC Docs' \
        text_matches_all "$roadmap_section" 'Reader / Role' 'Questions Answered' 'Primary View Packet\(s\)' 'Related SPEC Docs'
    VERIFY_KEYPOINT tc10_starter_stakeholder_rows \
        'Roadmap includes starter stakeholder rows (Developers, Integrators/QA, Operators/SRE, Architects/Reviewers)' \
        text_matches_all "$roadmap_section" 'Developer' 'QA|Integrator' 'Operator|SRE' 'Architect|Reviewer'

    #===>>> CLEANUP <<<===
    :
}

# TC-11
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-05
# @[TP]: US-261206.214402-TP-11
# @[TC]: US-261206.214402-TC-11
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-05 | US-261206.214402-TP-11 | US-261206.214402-TC-11
# @[Name]: verifyTakeArchDesign_byTemplateAlignment_expectViewSelectionAndPacketContract
# @[Purpose]: Prove SPEC_takeArchDesign.md aligns authoring steps and outputs with the refined view-set, view-packet, placeholder, correspondence, and roadmap contracts.
# @[Brief]: Inspect slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md for view-set selection, 8-element view packets, placeholders, correspondence, roadmap, and preserved skill wiring.
# @[Expect]: SPEC_takeArchDesign.md MUST enforce stakeholder-driven view selection, view packets, N/A because / TBD by discipline, DetailDesign linking, unified correspondence, and roadmap while preserving define-bounded-contexts and define-ubiquitous-language.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-05
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#3-synchronized-spec_archdesign-command-contracts
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_11_verify_take_arch_design_by_template_alignment_expect_view_selection_and_packet_contract() {
    #===>>> SETUP <<<===
    repo_root=$1
    take_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md"
    require_readable_fixtures "$take_cmd"

    #===>>> BEHAVIOR <<<===
    observed_target="$take_cmd"

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc11_view_selection_and_starter \
        'SPEC_takeArchDesign.md drives stakeholder view-set selection, C4 starter, depth enum, and excluded-view rationale' \
        file_matches_all "$observed_target" 'Candidate View-Set Comparison' 'C4' 'Recommended starter' 'overview' 'moderate' 'detailed' 'N/A because'
    VERIFY_KEYPOINT tc11_view_packets_placeholders_links \
        'SPEC_takeArchDesign.md enforces 8-element View Packets, TBD by discipline, and linking authoritative README_DetailDesign.md' \
        file_matches_all "$observed_target" '8-element|eight-element' 'View Packet' 'TBD by' 'README_DetailDesign\.md' 'duplicat'
    VERIFY_KEYPOINT tc11_correspondence_roadmap_skills \
        'SPEC_takeArchDesign.md enforces Cross-View Element Correspondence, Architecture Documentation Roadmap, and preserved skills' \
        file_matches_all "$observed_target" 'Cross-View Element Correspondence' 'Architecture Documentation Roadmap' 'define-bounded-contexts' 'define-ubiquitous-language'

    #===>>> CLEANUP <<<===
    :
}

# TC-12
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-05
# @[TP]: US-261206.214402-TP-12
# @[TC]: US-261206.214402-TC-12
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-05 | US-261206.214402-TP-12 | US-261206.214402-TC-12
# @[Name]: verifyUpdateArchDesign_byTemplateAlignment_expectPacketCorrespondenceRoadmapSync
# @[Purpose]: Prove SPEC_updateArchDesign.md keeps view-set rationale, inline/linked view packets, placeholders, correspondence, DetailDesign links, and roadmap synchronized during revisions.
# @[Brief]: Inspect slashCommands/commands/Px-SpecFlow/SPEC_updateArchDesign.md ReACT steps, Output Contract, and Conflict Guard.
# @[Expect]: SPEC_updateArchDesign.md MUST update affected view-set selection rationale, inline/linked view packets, N/A because / TBD by markers, unified/pairwise correspondence, non-duplicated DetailDesign links, and roadmap sync while preserving mandatory SPEC_reviewArchDesign re-gating.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-05
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#3-synchronized-spec_archdesign-command-contracts
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_12_verify_update_arch_design_by_template_alignment_expect_packet_correspondence_roadmap_sync() {
    #===>>> SETUP <<<===
    repo_root=$1
    update_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_updateArchDesign.md"
    require_readable_fixtures "$update_cmd"

    #===>>> BEHAVIOR <<<===
    observed_target="$update_cmd"

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc12_update_selection_and_packets \
        'SPEC_updateArchDesign.md updates view-set selection rationale and inline or linked-file view packets' \
        file_matches_all "$observed_target" 'view-set' 'View Packet' 'inline' 'linked-file'
    VERIFY_KEYPOINT tc12_update_placeholders_correspondence_links \
        'SPEC_updateArchDesign.md maintains N/A because / TBD by markers, unified/pairwise correspondence, and non-duplicated DetailDesign links' \
        file_matches_all "$observed_target" 'N/A because' 'TBD by' 'correspondence' 'README_DetailDesign\.md' 'duplicat'
    VERIFY_KEYPOINT tc12_update_roadmap_and_regate \
        'SPEC_updateArchDesign.md syncs Architecture Documentation Roadmap and preserves mandatory SPEC_reviewArchDesign re-gating' \
        file_matches_all "$observed_target" 'Architecture Documentation Roadmap' 'SPEC_reviewArchDesign' 'max_rework_attempts'

    #===>>> CLEANUP <<<===
    :
}

# TC-13
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-05
# @[TP]: US-261206.214402-TP-13
# @[TC]: US-261206.214402-TC-13
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-05 | US-261206.214402-TP-13 | US-261206.214402-TC-13
# @[Name]: verifyReviewArchDesign_byTemplateAlignment_expectGatesAndSemanticDeltaPreserved
# @[Purpose]: Prove SPEC_reviewArchDesign.md enforces the new view-package gates while preserving existing CaTDD architecture review invariants.
# @[Brief]: Inspect slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md Builtin Skill Gates, Output Contract, and Review Checklist.
# @[Expect]: SPEC_reviewArchDesign.md MUST enforce View-Set Selection, View-Packet & Packaging, Placeholder Discipline, Cross-View Correspondence, and Roadmap gates while preserving define-ubiquitous-language, Cross-Artifact Semantic-Delta Matrix (VIOLATED), and SPEC_updateMadePlan Trajectory handoff.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-05
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#3-synchronized-spec_archdesign-command-contracts
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_13_verify_review_arch_design_by_template_alignment_expect_gates_and_semantic_delta_preserved() {
    #===>>> SETUP <<<===
    repo_root=$1
    review_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    require_readable_fixtures "$review_cmd"

    #===>>> BEHAVIOR <<<===
    observed_target="$review_cmd"

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc13_new_view_package_gates \
        'SPEC_reviewArchDesign.md enforces View-Set Selection, View-Packet & Packaging, Placeholder Discipline, Cross-View Correspondence, and Roadmap gates' \
        file_matches_all "$observed_target" 'View-Set Selection' 'View-Packet' 'Placeholder Discipline' 'Cross-View.*Correspondence' 'Architecture Documentation Roadmap'
    VERIFY_KEYPOINT tc13_preserved_catdd_invariants \
        'SPEC_reviewArchDesign.md preserves define-ubiquitous-language, Cross-Artifact Semantic-Delta Matrix (VIOLATED), and SPEC_updateMadePlan Trajectory handoff' \
        file_matches_all "$observed_target" 'define-ubiquitous-language' 'Cross-Artifact Semantic-Delta Matrix' 'VIOLATED' 'SPEC_updateMadePlan' '## Trajectory'

    #===>>> CLEANUP <<<===
    :
}

# TC-14
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-05
# @[TP]: US-261206.214402-TP-14
# @[TC]: US-261206.214402-TC-14
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-05 | US-261206.214402-TP-14 | US-261206.214402-TC-14
# @[Name]: verifyTemplateTests_byLegacyAndAdditiveChecks_expectZeroHeadingRegression
# @[Purpose]: Prove all legacy CaTDD headings remain in README_ArchDesignTemplate.md and scripts/test_readme_templates.sh adds checks for the new sections without removing prior assertions.
# @[Brief]: Inspect README_ArchDesignTemplate.md and scripts/test_readme_templates.sh for preserved legacy headings/tokens and new additive assertions.
# @[Expect]: Legacy sections (Core System Concepts & Bounded Contexts, Architecture Characteristic Derivation, Architecture Quanta, Gated CaTDD Lenses / Categories, Architecture Fitness Functions, Verification Route, Embedded software, digital video/audio, Key Decisions, Usage Example) MUST remain intact and scripts/test_readme_templates.sh MUST also assert the new roadmap, When/Where/Why, view-selection, and correspondence headings.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-05
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#artifact-ownership-and-lightweight-implementation-plan
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_14_verify_template_tests_by_legacy_and_additive_checks_expect_zero_heading_regression() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    tpl_test="$repo_root/scripts/test_readme_templates.sh"
    require_readable_fixtures "$arch_tpl" "$tpl_test"

    #===>>> BEHAVIOR <<<===
    observed_arch="$arch_tpl"
    observed_test="$tpl_test"

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc14_legacy_headings_preserved \
        'README_ArchDesignTemplate.md preserves all legacy CaTDD headings and domain tokens' \
        file_matches_fixed_all "$observed_arch" \
            '## Core System Concepts & Bounded Contexts' \
            '## Architecture Characteristic Derivation' \
            '## Architecture Quanta' \
            'Gated CaTDD Lenses / Categories (`Source-of-Truth Gate`)' \
            '## Architecture Fitness Functions' \
            'Verification Route (`CaTDD P0/P1/P2/P3 TP` vs. `Non-TC Arch-Fitness: Static / Monitor / Chaos / Manual`)' \
            'Embedded software' \
            'digital video/audio' \
            '## Key Decisions' \
            '## Usage Example'
    VERIFY_KEYPOINT tc14_additive_template_test_checks \
        'scripts/test_readme_templates.sh preserves legacy checks and adds assertions for new architecture and overview template sections' \
        file_matches_fixed_all "$observed_test" \
            '## Architecture Quanta' \
            '## When, Where, and Why' \
            '## Architecture Documentation Roadmap' \
            '## View-Set Selection and Packaging' \
            '### Candidate View-Set Comparison' \
            '## Cross-View Element Correspondence' \
            'Primary Readers & Questions Answered'

    #===>>> CLEANUP <<<===
    :
}

# TC-26
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-04
# @[TP]: US-261206.214402-TP-26
# @[TC]: US-261206.214402-TC-26
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-04 | US-261206.214402-TP-26 | US-261206.214402-TC-26
# @[Name]: verifyArchTemplate_byWhenWhereWhyTable_expectVisibleApplicabilityContract
# @[Purpose]: Prove README_ArchDesignTemplate.md includes the developer-confirmed Option A visible ## When, Where, and Why applicability table.
# @[Brief]: Inspect ## When, Where, and Why in slashCommands/templates/README_ArchDesignTemplate.md.
# @[Expect]: ## When, Where, and Why MUST state When (boundary-changing stories, excluding local detail fixes and verification_only), Where (project/module root README_ArchDesign.md + linked split files as SPEC, never .catdd/metaspec/), and Why (iWhyD architecture rationale distinct from README.md, README_UbiLang.md, README_DetailDesign.md, and README_*VerifyDesign.md).
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-04
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_26_verify_arch_template_by_when_where_why_table_expect_visible_applicability_contract() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    require_readable_fixtures "$arch_tpl"

    #===>>> BEHAVIOR <<<===
    www_section=$(extract_h2_section "$arch_tpl" 'When, Where, and Why')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc26_when_where_why_table_headers \
        '## When, Where, and Why provides an applicability table covering Lens, Use This Template, and Do NOT Use' \
        text_matches_all "$www_section" 'Lens' 'Use This Template' 'Do NOT Use' 'When' 'Where' 'Why'
    VERIFY_KEYPOINT tc26_when_and_where_boundaries \
        'When excludes verification_only / local detail fixes; Where specifies project/module root README_ArchDesign.md + linked-file SPEC (never .catdd/metaspec/)' \
        text_matches_all "$www_section" 'SPEC_takeArchDesign' 'SPEC_updateArchDesign' 'verification_only' 'README_ArchDesign\.md' 'linked-file' '\.catdd/metaspec/'
    VERIFY_KEYPOINT tc26_why_ownership_boundary \
        'Why specifies iWhyD ownership distinct from README.md, README_UbiLang.md, README_DetailDesign.md, and README_ArchVerifyDesign.md' \
        text_matches_all "$www_section" 'iWhyD' 'README\.md' 'README_UbiLang\.md' 'README_DetailDesign\.md' 'README_ArchVerifyDesign\.md' 'README_DetailVerifyDesign\.md'

    #===>>> CLEANUP <<<===
    :
}

# TC-27
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Typical-04
# @[TP]: US-261206.214402-TP-27
# @[TC]: US-261206.214402-TC-27
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Typical-04 | US-261206.214402-TP-27 | US-261206.214402-TC-27
# @[Name]: verifyOverviewTemplate_byWhenWhereWhyHeader_expectVisibleApplicabilityBullets
# @[Purpose]: Prove README_Template.md includes the developer-confirmed Option A visible 3-bullet When / Where / Why applicability header.
# @[Brief]: Inspect the top applicability bullets in slashCommands/templates/README_Template.md.
# @[Expect]: README_Template.md MUST state When (SPEC_takeDetailDesign when overview/ownership/SPEC index changes), Where (project/module root README.md as committed SPEC, never .catdd/metaspec/), and Why (WHAT/WHY positioning + compact file-level SPEC router distinct from README_UserGuide.md and README_ArchDesign.md).
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Typical-04
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#2-readme_templatemd-tier-1-index-contract
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_27_verify_overview_template_by_when_where_why_header_expect_visible_applicability_bullets() {
    #===>>> SETUP <<<===
    repo_root=$1
    readme_tpl="$repo_root/slashCommands/templates/README_Template.md"
    require_readable_fixtures "$readme_tpl"

    #===>>> BEHAVIOR <<<===
    preamble=$(extract_preamble "$readme_tpl")

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc27_three_applicability_bullets \
        'README_Template.md preamble contains visible When / Where / Why bullets' \
        text_matches_all "$preamble" '^- \*\*When\*\*:' '^- \*\*Where\*\*:' '^- \*\*Why\*\*:'
    VERIFY_KEYPOINT tc27_applicability_boundaries \
        'When/Where/Why bullets name SPEC_takeDetailDesign, committed SPEC README.md (never .catdd/metaspec/), WHAT/WHY, README_UserGuide.md, and README_ArchDesign.md' \
        text_matches_all "$preamble" 'SPEC_takeDetailDesign' 'README\.md' '\.catdd/metaspec/' 'WHAT' 'WHY' 'README_UserGuide\.md' 'README_ArchDesign\.md'

    #===>>> CLEANUP <<<===
    :
}

#=================================================================================================
# P0 Functional / ValidFunc / Edge Design Skeleton
#=================================================================================================
# @[SUT]: slashCommands architecture templates + SPEC_{take,update,review}ArchDesign.md
# @[TestLevel]: UnitTesting
# @[TestScope]: mockSysRtm
# @[Class]: P0 Functional / ValidFunc
# @[Category]: Edge
# @[Priority]: P0
# @[Intent]: Prove valid architectural variations: justified non-C4 view sets, linked-file split view packets, verification_only scope bypass, and optional supplementary pairwise correspondence tables.
# @[UseWhen]: Caller/author validly uses a non-default view set, split packaging, verification_only scope, or complex many-to-many correspondence.
# @[AvoidWhen]: The scenario is standard inline C4 starter flow (Typical), invalid draft omission/duplication (Misuse), or drift/validator failure (Fault).
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Edge-01, US-261206.214402-AC-Edge-02
# @[TP]: US-261206.214402-TP-15, US-261206.214402-TP-16, US-261206.214402-TP-17, US-261206.214402-TP-18
# @[TC]: US-261206.214402-TC-15, US-261206.214402-TC-16, US-261206.214402-TC-17, US-261206.214402-TC-18
#=================================================================================================

# TC-15
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Edge-01
# @[TP]: US-261206.214402-TP-15
# @[TC]: US-261206.214402-TC-15
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Edge-01 | US-261206.214402-TP-15 | US-261206.214402-TC-15
# @[Name]: verifyArchCommands_byJustifiedNonC4ViewSet_expectAcceptance
# @[Purpose]: Prove SPEC_takeArchDesign and SPEC_reviewArchDesign explicitly accept justified non-C4 view sets.
# @[Brief]: Inspect SPEC_takeArchDesign.md and SPEC_reviewArchDesign.md for non-C4 acceptance rules.
# @[Expect]: Both commands MUST accept justified non-C4 view sets (Views & Beyond, Rozanski & Woods, Kruchten 4+1, Embedded/Digital-Media) when stakeholder/concern mapping, depth, and excluded-view rationale hold.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Edge-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#3-synchronized-spec_archdesign-command-contracts
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_15_verify_arch_commands_by_justified_non_c4_view_set_expect_acceptance() {
    #===>>> SETUP <<<===
    repo_root=$1
    take_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md"
    review_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    require_readable_fixtures "$take_cmd" "$review_cmd"

    #===>>> BEHAVIOR <<<===
    observed_take="$take_cmd"
    observed_review="$review_cmd"

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc15_take_accepts_non_c4 \
        'SPEC_takeArchDesign.md accepts justified non-C4 view sets (Views & Beyond, Rozanski & Woods, Kruchten 4+1, Embedded/Digital-Media)' \
        file_matches_all "$observed_take" 'non-C4' 'Views & Beyond' 'Rozanski & Woods' 'Kruchten 4\+1' 'Embedded'
    VERIFY_KEYPOINT tc15_review_accepts_non_c4 \
        'SPEC_reviewArchDesign.md accepts justified non-C4 view sets when stakeholder/concern selection, depth, and excluded-view rationale hold' \
        file_matches_all "$observed_review" 'non-C4' 'stakeholder' 'depth' 'N/A because'

    #===>>> CLEANUP <<<===
    :
}

# TC-16
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Edge-01
# @[TP]: US-261206.214402-TP-16
# @[TC]: US-261206.214402-TC-16
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Edge-01 | US-261206.214402-TP-16 | US-261206.214402-TC-16
# @[Name]: verifyArchCommands_byLinkedFileViewPackets_expectMasterIndexAcceptance
# @[Purpose]: Prove all three SPEC_*ArchDesign commands support split linked-file view packets when README_ArchDesign.md remains the master index.
# @[Brief]: Inspect SPEC_takeArchDesign.md, SPEC_updateArchDesign.md, and SPEC_reviewArchDesign.md for linked-file split support.
# @[Expect]: All three commands MUST support linked-file split view packets when README_ArchDesign.md retains master-index links, correspondence, and roadmap and each linked file satisfies the 8-element packet schema.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Edge-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#3-synchronized-spec_archdesign-command-contracts
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_16_verify_arch_commands_by_linked_file_view_packets_expect_master_index_acceptance() {
    #===>>> SETUP <<<===
    repo_root=$1
    take_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md"
    update_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_updateArchDesign.md"
    review_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    require_readable_fixtures "$take_cmd" "$update_cmd" "$review_cmd"

    #===>>> BEHAVIOR <<<===
    observed_take="$take_cmd"
    observed_update="$update_cmd"
    observed_review="$review_cmd"

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc16_take_supports_linked_file \
        'SPEC_takeArchDesign.md supports linked-file split view packets with README_ArchDesign.md master index' \
        file_matches_all "$observed_take" 'linked-file' 'master index' '8-element|eight-element'
    VERIFY_KEYPOINT tc16_update_supports_linked_file \
        'SPEC_updateArchDesign.md updates linked-file split view packets and README_ArchDesign.md master-index links' \
        file_matches_all "$observed_update" 'linked-file' 'master index'
    VERIFY_KEYPOINT tc16_review_supports_linked_file \
        'SPEC_reviewArchDesign.md accepts linked-file split view packets when master index, correspondence, roadmap, and 8-element schema hold' \
        file_matches_all "$observed_review" 'linked-file' 'master index' '8-element|eight-element'

    #===>>> CLEANUP <<<===
    :
}

# TC-17
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Edge-02
# @[TP]: US-261206.214402-TP-17
# @[TC]: US-261206.214402-TC-17
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Edge-02 | US-261206.214402-TP-17 | US-261206.214402-TC-17
# @[Name]: verifyArchCommands_byVerificationOnlyScope_expectNoProductViewsAndC4Compat
# @[Purpose]: Prove architecture_scope: verification_only remains strictly scoped to README_ArchVerifyDesign.md and preserves product_requirements_contract.sh TC-008 compatibility.
# @[Brief]: Inspect Conflict Guard in SPEC_takeArchDesign.md and SPEC_reviewArchDesign.md for verification_only, product, and C4 compatibility wording.
# @[Expect]: Both commands MUST retain architecture_scope, verification_only, product, and C4, scoping verification_only strictly to README_ArchVerifyDesign.md without requiring product C4 or view packets.
# @[Notes]: Per DD-ADV-02, base verification_only tokens already exist prior to edits and will remain GREEN after edits.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Edge-02
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#3-synchronized-spec_archdesign-command-contracts
# @[Status]: mockSysRtm 🟢 GREEN/PASSED (pre-existing regression per DD-ADV-02) | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_17_verify_arch_commands_by_verification_only_scope_expect_no_product_views_and_c4_compat() {
    #===>>> SETUP <<<===
    repo_root=$1
    take_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md"
    review_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    require_readable_fixtures "$take_cmd" "$review_cmd"

    #===>>> BEHAVIOR <<<===
    take_guard=$(extract_h2_section "$take_cmd" 'Conflict Guard')
    review_guard=$(extract_h2_section "$review_cmd" 'Conflict Guard')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc17_take_verification_only_guard \
        'SPEC_takeArchDesign.md Conflict Guard preserves architecture_scope, verification_only, product, C4, and README_ArchVerifyDesign.md scoping' \
        text_matches_all "$take_guard" 'architecture_scope' 'verification_only' 'product' 'C4' 'README_ArchVerifyDesign\.md' 'README_ArchDesign\.md'
    VERIFY_KEYPOINT tc17_review_verification_only_guard \
        'SPEC_reviewArchDesign.md Conflict Guard preserves architecture_scope, verification_only, product, C4, and README_ArchVerifyDesign.md scoping' \
        text_matches_all "$review_guard" 'architecture_scope' 'verification_only' 'product' 'C4' 'README_ArchVerifyDesign\.md'

    #===>>> CLEANUP <<<===
    :
}

# TC-18
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Edge-02
# @[TP]: US-261206.214402-TP-18
# @[TC]: US-261206.214402-TC-18
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Edge-02 | US-261206.214402-TP-18 | US-261206.214402-TC-18
# @[Name]: verifyArchContracts_byComplexManyToManyMapping_expectOptionalPairwiseTables
# @[Purpose]: Prove complex architectures MAY supplement the unified correspondence table with explicit pairwise correspondence tables.
# @[Brief]: Inspect README_ArchDesignTemplate.md and SPEC_reviewArchDesign.md for optional pairwise correspondence table guidance.
# @[Expect]: Both artifacts MUST explicitly allow optional supplementary pairwise correspondence tables beneath the unified cross-view correspondence table for complex many-to-many mappings.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Edge-02
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#1-readme_archdesigntemplatemd-section-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_18_verify_arch_contracts_by_complex_many_to_many_mapping_expect_optional_pairwise_tables() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    review_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    require_readable_fixtures "$arch_tpl" "$review_cmd"

    #===>>> BEHAVIOR <<<===
    corr_section=$(extract_h2_section "$arch_tpl" 'Cross-View Element Correspondence')

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc18_template_allows_pairwise \
        'README_ArchDesignTemplate.md defines ### Supplementary Pairwise Correspondence Tables (Optional) for complex many-to-many mappings' \
        text_matches_all "$corr_section" '^### Supplementary Pairwise Correspondence Tables \(Optional\)' 'pairwise' 'many-to-many'
    VERIFY_KEYPOINT tc18_review_allows_pairwise \
        'SPEC_reviewArchDesign.md explicitly permits optional supplementary pairwise correspondence tables' \
        file_matches_all "$review_cmd" 'pairwise' 'correspondence'

    #===>>> CLEANUP <<<===
    :
}

#=================================================================================================
# P0 Functional / InvalidFunc / Misuse Design Skeleton
#=================================================================================================
# @[SUT]: slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md
# @[TestLevel]: UnitTesting
# @[TestScope]: mockSysRtm
# @[Class]: P0 Functional / InvalidFunc
# @[Category]: Misuse
# @[Priority]: P0
# @[Intent]: Prove SPEC_reviewArchDesign.md explicitly rejects invalid architecture drafts (unjustified C4 defaulting, missing notation key/catalog, blank/bare TBD placeholders, duplicated DetailDesign specs) with REVISE -> SPEC_updateArchDesign.
# @[UseWhen]: An author submits an architecture draft violating view-selection, view-packet, placeholder, or non-duplication contracts.
# @[AvoidWhen]: The draft is valid (Typical/Edge) or the failure is repository contract drift / broken validation script (Fault).
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Misuse-01
# @[TP]: US-261206.214402-TP-19, US-261206.214402-TP-20, US-261206.214402-TP-21, US-261206.214402-TP-22
# @[TC]: US-261206.214402-TC-19, US-261206.214402-TC-20, US-261206.214402-TC-21, US-261206.214402-TC-22
#=================================================================================================

# TC-19
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Misuse-01
# @[TP]: US-261206.214402-TP-19
# @[TC]: US-261206.214402-TC-19
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Misuse-01 | US-261206.214402-TP-19 | US-261206.214402-TC-19
# @[Name]: verifyReviewArchDesign_byUnjustifiedC4OrMissingDepth_expectReviseRoute
# @[Purpose]: Prove SPEC_reviewArchDesign.md rejects C4 defaulting without stakeholder/concern selection or missing depth/exclusion rationale.
# @[Brief]: Inspect the View-Set Selection & Neutrality Gate in SPEC_reviewArchDesign.md.
# @[Expect]: SPEC_reviewArchDesign.md MUST return REVISE (rework_route = SPEC_updateArchDesign) when C4 is mandated without stakeholder/concern selection or when depth/excluded-view rationale is omitted.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Misuse-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#3-synchronized-spec_archdesign-command-contracts
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_19_verify_review_arch_design_by_unjustified_c4_or_missing_depth_expect_revise_route() {
    #===>>> SETUP <<<===
    repo_root=$1
    review_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    require_readable_fixtures "$review_cmd"

    #===>>> BEHAVIOR <<<===
    gates_section=$(extract_h3_section "$review_cmd" 'Builtin Skill Gates')
    gate_line=$(printf '%s\n' "$gates_section" | grep -Ei 'View-Set Selection' || true)

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc19_revise_unjustified_c4 \
        'View-Set Selection & Neutrality Gate returns REVISE (SPEC_updateArchDesign) on unjustified C4 defaulting or missing depth/exclusion rationale' \
        text_matches_all "$gate_line" 'REVISE' 'SPEC_updateArchDesign' 'C4' 'depth' 'N/A because'

    #===>>> CLEANUP <<<===
    :
}

# TC-20
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Misuse-01
# @[TP]: US-261206.214402-TP-20
# @[TC]: US-261206.214402-TC-20
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Misuse-01 | US-261206.214402-TP-20 | US-261206.214402-TC-20
# @[Name]: verifyReviewArchDesign_byMissingNotationKeyOrCatalog_expectReviseRoute
# @[Purpose]: Prove SPEC_reviewArchDesign.md rejects view packets missing a Notation Key or Element and Relationship Catalog.
# @[Brief]: Inspect the View-Packet & Packaging Gate in SPEC_reviewArchDesign.md.
# @[Expect]: SPEC_reviewArchDesign.md MUST return REVISE (rework_route = SPEC_updateArchDesign) when any selected view packet omits its Notation Key or Element and Relationship Catalog.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Misuse-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#3-synchronized-spec_archdesign-command-contracts
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_20_verify_review_arch_design_by_missing_notation_key_or_catalog_expect_revise_route() {
    #===>>> SETUP <<<===
    repo_root=$1
    review_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    require_readable_fixtures "$review_cmd"

    #===>>> BEHAVIOR <<<===
    gates_section=$(extract_h3_section "$review_cmd" 'Builtin Skill Gates')
    gate_line=$(printf '%s\n' "$gates_section" | grep -Ei 'View-Packet' || true)

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc20_revise_missing_notation_or_catalog \
        'View-Packet & Packaging Gate returns REVISE (SPEC_updateArchDesign) when Notation Key or Element and Relationship Catalog is omitted' \
        text_matches_all "$gate_line" 'REVISE' 'SPEC_updateArchDesign' 'Notation Key' 'Element and Relationship Catalog'

    #===>>> CLEANUP <<<===
    :
}

# TC-21
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Misuse-01
# @[TP]: US-261206.214402-TP-21
# @[TC]: US-261206.214402-TC-21
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Misuse-01 | US-261206.214402-TP-21 | US-261206.214402-TC-21
# @[Name]: verifyReviewArchDesign_bySilentBlankOrBareTbd_expectReviseRoute
# @[Purpose]: Prove SPEC_reviewArchDesign.md rejects silent blank cells and unowned bare TBD placeholders.
# @[Brief]: Inspect the Placeholder Discipline Gate in SPEC_reviewArchDesign.md.
# @[Expect]: SPEC_reviewArchDesign.md MUST return REVISE (rework_route = SPEC_updateArchDesign) when omitted sections are left blank instead of N/A because ... or unknown facts lack TBD by <owner/date or milestone>.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Misuse-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#3-synchronized-spec_archdesign-command-contracts
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_21_verify_review_arch_design_by_silent_blank_or_bare_tbd_expect_revise_route() {
    #===>>> SETUP <<<===
    repo_root=$1
    review_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    require_readable_fixtures "$review_cmd"

    #===>>> BEHAVIOR <<<===
    gates_section=$(extract_h3_section "$review_cmd" 'Builtin Skill Gates')
    gate_line=$(printf '%s\n' "$gates_section" | grep -Ei 'Placeholder Discipline' || true)

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc21_revise_placeholder_violation \
        'Placeholder Discipline Gate returns REVISE (SPEC_updateArchDesign) on blank cells or bare TBD lacking N/A because / TBD by' \
        text_matches_all "$gate_line" 'REVISE' 'SPEC_updateArchDesign' 'blank' 'N/A because' 'TBD by'

    #===>>> CLEANUP <<<===
    :
}

# TC-22
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Misuse-01
# @[TP]: US-261206.214402-TP-22
# @[TC]: US-261206.214402-TC-22
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Misuse-01 | US-261206.214402-TP-22 | US-261206.214402-TC-22
# @[Name]: verifyReviewArchDesign_byDuplicatedDetailDesignSpecs_expectReviseRoute
# @[Purpose]: Prove SPEC_reviewArchDesign.md rejects architecture view packets that duplicate DetailDesign/StateDesign/VerifyDesign interface or behavior contracts instead of linking.
# @[Brief]: Inspect the Non-Duplication Gate in SPEC_reviewArchDesign.md.
# @[Expect]: SPEC_reviewArchDesign.md MUST return REVISE (rework_route = SPEC_updateArchDesign) when view packets duplicate authoritative README_DetailDesign.md / README_StateDesign.md / README_DetailVerifyDesign.md specs instead of linking.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Misuse-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#3-synchronized-spec_archdesign-command-contracts
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_22_verify_review_arch_design_by_duplicated_detail_design_specs_expect_revise_route() {
    #===>>> SETUP <<<===
    repo_root=$1
    review_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    require_readable_fixtures "$review_cmd"

    #===>>> BEHAVIOR <<<===
    gates_section=$(extract_h3_section "$review_cmd" 'Builtin Skill Gates')
    gate_line=$(printf '%s\n' "$gates_section" | grep -Ei 'Non-Duplication|duplicat' || true)

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc22_revise_duplicated_detail_design \
        'Non-Duplication Gate returns REVISE (SPEC_updateArchDesign) when view packets duplicate README_DetailDesign.md / README_StateDesign.md / README_DetailVerifyDesign.md instead of linking' \
        text_matches_all "$gate_line" 'REVISE' 'SPEC_updateArchDesign' 'README_DetailDesign\.md' 'README_StateDesign\.md' 'README_DetailVerifyDesign\.md'

    #===>>> CLEANUP <<<===
    :
}

#=================================================================================================
# P0 Functional / InvalidFunc / Fault Design Skeleton
#=================================================================================================
# @[SUT]: slashCommands/tests/arch_template_view_package_contract.sh + repository validation scripts
# @[TestLevel]: UnitTesting
# @[TestScope]: mockSysRtm
# @[Class]: P0 Functional / InvalidFunc
# @[Category]: Fault
# @[Priority]: P0
# @[Intent]: Prove template/command drift, deleted preserved headings, broken repo validators, and out-of-scope or unsafe test behavior fail observably and block closure.
# @[UseWhen]: Injected drift in isolated temp fixtures or repository validation failures occur under valid test invocation.
# @[AvoidWhen]: The failure is an author-side draft omission evaluated inside SPEC_reviewArchDesign (Misuse) or a valid path (Typical/Edge).
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Fault-01
# @[TP]: US-261206.214402-TP-23, US-261206.214402-TP-24, US-261206.214402-TP-25, US-261206.214402-TP-28
# @[TC]: US-261206.214402-TC-23, US-261206.214402-TC-24, US-261206.214402-TC-25, US-261206.214402-TC-28
#=================================================================================================

# TC-23
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Fault-01
# @[TP]: US-261206.214402-TP-23
# @[TC]: US-261206.214402-TC-23
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Fault-01 | US-261206.214402-TP-23 | US-261206.214402-TC-23
# @[Name]: verifyContractChecker_byMutatedTemplateOrCommandDrift_expectNonZeroDiagnostic
# @[Purpose]: Prove injecting template/command drift into an isolated mktemp -d fixture causes observable non-zero failure naming the drifted surface.
# @[Brief]: Copy templates and commands into mktemp -d, inject hardcoded ### C4 Level 1 or drop a mandatory heading, run contract check against temp copy, and clean up.
# @[Expect]: Contract checker MUST exit non-zero and print an observable diagnostic naming the drifted file and missing/conflicting contract, leaving the live repo untouched.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Fault-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#state-and-data
# @[Status]: mockSysRtm 🟢 GREEN/PASSED | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_23_verify_contract_checker_by_mutated_template_or_command_drift_expect_non_zero_diagnostic() {
    #===>>> SETUP <<<===
    repo_root=$1
    arch_tpl="$repo_root/slashCommands/templates/README_ArchDesignTemplate.md"
    readme_tpl="$repo_root/slashCommands/templates/README_Template.md"
    take_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md"
    update_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_updateArchDesign.md"
    review_cmd="$repo_root/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    require_readable_fixtures "$arch_tpl" "$readme_tpl" "$take_cmd" "$update_cmd" "$review_cmd"

    tmp_dir=$(mktemp -d)
    trap 'rm -rf "$tmp_dir"' EXIT INT TERM

    for variant in clean drifted; do
        mkdir -p "$tmp_dir/$variant/slashCommands/templates" \
                 "$tmp_dir/$variant/slashCommands/commands/Px-SpecFlow"
        cp "$arch_tpl" "$readme_tpl" "$tmp_dir/$variant/slashCommands/templates/"
        cp "$take_cmd" "$update_cmd" "$review_cmd" "$tmp_dir/$variant/slashCommands/commands/Px-SpecFlow/"
    done

    #===>>> BEHAVIOR <<<===
    clean_rc=0
    clean_out=$(check_arch_view_package_contract "$tmp_dir/clean" 2>&1) || clean_rc=$?

    drifted_arch="$tmp_dir/drifted/slashCommands/templates/README_ArchDesignTemplate.md"
    awk '
        /^## Architecture Documentation Roadmap$/ { next }
        /^## Architecture Views$/ {
            print
            print ""
            print "### C4 Level 1: System Context View"
            next
        }
        { print }
    ' "$drifted_arch" > "$tmp_dir/drifted_arch.md"
    mv "$tmp_dir/drifted_arch.md" "$drifted_arch"

    drift_rc=0
    drift_out=$(check_arch_view_package_contract "$tmp_dir/drifted" 2>&1) || drift_rc=$?

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc23_clean_copy_passes_contract \
        "clean copy of live templates and commands passes check_arch_view_package_contract (SKEL-ADV-03; diagnostic: $clean_out)" \
        test "$clean_rc" -eq 0
    VERIFY_KEYPOINT tc23_mutated_copy_exits_nonzero \
        'drifted copy with injected ### C4 Level 1 / dropped roadmap heading exits non-zero' \
        test "$drift_rc" -ne 0
    VERIFY_KEYPOINT tc23_diagnostic_names_drifted_surface \
        'drift diagnostic names README_ArchDesignTemplate.md and conflicting/missing contract' \
        text_matches_all "$drift_out" 'README_ArchDesignTemplate\.md' 'C4 Level' 'Architecture Documentation Roadmap'

    #===>>> CLEANUP <<<===
    rm -rf "$tmp_dir"
    trap - EXIT INT TERM
}

# TC-24
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Fault-01
# @[TP]: US-261206.214402-TP-24
# @[TC]: US-261206.214402-TC-24
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Fault-01 | US-261206.214402-TP-24 | US-261206.214402-TC-24
# @[Name]: verifyReadmeTemplateTest_byDeletedPreservedHeading_expectNonZeroDiagnostic
# @[Purpose]: Prove deleting a preserved heading in an isolated mktemp -d mirror causes scripts/test_readme_templates.sh to exit non-zero with an actionable diagnostic.
# @[Brief]: Copy scripts/test_readme_templates.sh and required slashCommands files into mktemp -d, remove ## Architecture Quanta from copied README_ArchDesignTemplate.md, execute copied test script, and clean up.
# @[Expect]: Copied scripts/test_readme_templates.sh MUST exit non-zero and emit a diagnostic naming README_ArchDesignTemplate.md and Architecture Quanta.
# @[Notes]: Per DD-ADV-02, existing scripts/test_readme_templates.sh already catches this mutation before product edits.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Fault-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailVerifyDesign.md#test-point-discovery-ledger
# @[Status]: mockSysRtm 🟢 GREEN/PASSED (pre-existing regression per DD-ADV-02) | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_24_verify_readme_template_test_by_deleted_preserved_heading_expect_non_zero_diagnostic() {
    #===>>> SETUP <<<===
    repo_root=$1
    tpl_test="$repo_root/scripts/test_readme_templates.sh"
    flow_doc="$repo_root/slashCommands/flows/Px-SpecFlow.md"
    require_readable_fixtures "$tpl_test" "$flow_doc"

    tmp_dir=$(mktemp -d)
    trap 'rm -rf "$tmp_dir"' EXIT INT TERM

    mkdir -p "$tmp_dir/scripts" \
             "$tmp_dir/slashCommands/templates" \
             "$tmp_dir/slashCommands/flows" \
             "$tmp_dir/slashCommands/commands/Px-SpecFlow"
    cp "$tpl_test" "$tmp_dir/scripts/"
    cp "$repo_root/slashCommands/templates/"*.md "$tmp_dir/slashCommands/templates/"
    cp "$flow_doc" "$tmp_dir/slashCommands/flows/"
    cp "$repo_root/slashCommands/commands/Px-SpecFlow/"*.md "$tmp_dir/slashCommands/commands/Px-SpecFlow/"

    #===>>> BEHAVIOR <<<===
    copied_arch="$tmp_dir/slashCommands/templates/README_ArchDesignTemplate.md"
    awk '!/^## Architecture Quanta$/' "$copied_arch" > "$tmp_dir/mutated_arch.md"
    mv "$tmp_dir/mutated_arch.md" "$copied_arch"

    mut_rc=0
    mut_out=$(bash "$tmp_dir/scripts/test_readme_templates.sh" 2>&1) || mut_rc=$?

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc24_mutated_validator_exits_nonzero \
        'copied scripts/test_readme_templates.sh exits non-zero when ## Architecture Quanta is deleted' \
        test "$mut_rc" -ne 0
    VERIFY_KEYPOINT tc24_diagnostic_names_template_and_heading \
        'diagnostic names README_ArchDesignTemplate.md and Architecture Quanta' \
        text_matches_all "$mut_out" 'README_ArchDesignTemplate\.md' 'Architecture Quanta'

    #===>>> CLEANUP <<<===
    rm -rf "$tmp_dir"
    trap - EXIT INT TERM
}

# TC-25
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Fault-01
# @[TP]: US-261206.214402-TP-25
# @[TC]: US-261206.214402-TC-25
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Fault-01 | US-261206.214402-TP-25 | US-261206.214402-TC-25
# @[Name]: verifyContractTest_bySelfContractAndScopeCheck_expectOfflineReadOnlyIsolation
# @[Purpose]: Prove the local test obeys K-SEC-01/K-SEC-03 offline/read-only safety and confirms methodPrompts/** stays free of C4 hardcoding and out-of-scope edits.
# @[Brief]: Inspect arch_template_view_package_contract.sh for set -eu, mockSysRtm, @[SUT], zero network commands, and confirm methodPrompts/** has zero C4 hardcoding.
# @[Expect]: Test MUST declare set -eu, mockSysRtm, @[SUT], invoke zero network commands (curl/wget), avoid modifying tracked repo files, and confirm methodPrompts/** remains untouched with zero C4 hardcoding.
# @[Notes]: Per DD-ADV-02, this self-contract & methodPrompts isolation check may report pre-existing GREEN before product edits.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Fault-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailDesign.md#constraints-carried-from-architecture
# @[Status]: mockSysRtm 🟢 GREEN/PASSED (pre-existing regression per DD-ADV-02) | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_25_verify_contract_test_by_self_contract_and_scope_check_expect_offline_read_only_isolation() {
    #===>>> SETUP <<<===
    repo_root=$1
    self_file="$repo_root/slashCommands/tests/arch_template_view_package_contract.sh"
    method_dir="$repo_root/methodPrompts"
    require_readable_fixtures "$self_file" "$method_dir/README.md"

    #===>>> BEHAVIOR <<<===
    net_pattern='(^|[^[:alnum:]_])(cu'"rl"'|wg'"et"')([^[:alnum:]_]|$)'
    net_hits=0
    if grep -v '^[[:space:]]*#' "$self_file" | grep -Eq "$net_pattern"; then
        net_hits=1
    fi

    c4_method_hits=0
    if grep -rn '^### C4 Level' "$method_dir" >/dev/null 2>&1; then
        c4_method_hits=1
    fi

    method_git_dirty=0
    if command -v git >/dev/null 2>&1 && git -C "$repo_root" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        if [ -n "$(git -C "$repo_root" status --porcelain -- methodPrompts)" ]; then
            method_git_dirty=1
        fi
    fi

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc25_self_contract_markers \
        'test declares set -eu, @[TestScope]: mockSysRtm, and @[SUT]:' \
        file_matches_fixed_all "$self_file" 'set -eu' '# @[TestScope]: mockSysRtm' '# @[SUT]:'
    VERIFY_KEYPOINT tc25_zero_executable_network_commands \
        'non-comment code invokes zero network commands (SKEL-ADV-01)' \
        test "$net_hits" -eq 0
    VERIFY_KEYPOINT tc25_method_prompts_untouched_and_neutral \
        'methodPrompts/** has zero hardcoded ### C4 Level headings and zero uncommitted edits' \
        test "$c4_method_hits" -eq 0 -a "$method_git_dirty" -eq 0

    #===>>> CLEANUP <<<===
    :
}

# TC-28
# @[US]: US-catddMaintainer-refineArchTemplateViewPackage
# @[StoryIdAlias]: US-261206.214402
# @[AC]: US-261206.214402-AC-Fault-01
# @[TP]: US-261206.214402-TP-28
# @[TC]: US-261206.214402-TC-28
# @[Trace]: US-261206.214402 | US-261206.214402-AC-Fault-01 | US-261206.214402-TP-28 | US-261206.214402-TC-28
# @[Name]: verifyRepoValidators_byFiveRequiredScripts_expectAllExitZero
# @[Purpose]: Prove all five repository validation scripts exit 0 on the synchronized in-scope source set and block completion if any single script fails.
# @[Brief]: Execute scripts/test_readme_templates.sh, scripts/test_documentation_contract.sh, scripts/test_slashcommands_complete.sh, scripts/check_readme_mirror.sh, and slashCommands/tests/product_requirements_contract.sh against the live repo root.
# @[Expect]: All five repository validation scripts MUST exit 0; any non-zero exit MUST fail TC-28 observably and block completion.
# @[Notes]: Per DD-ADV-02, the unmodified baseline repo already passes these 5 scripts prior to edits and MUST continue passing after product implementation.
# @[SourceSPEC]: ../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md#US-261206.214402-AC-Fault-01
# @[SourceUT]: README_ArchTemplateViewPackageDetailVerifyDesign.md#test-point-discovery-ledger
# @[Status]: mockSysRtm 🟢 GREEN/PASSED (pre-existing regression per DD-ADV-02) | realSysRtm ➖ N/A (source-only contract; no external runtime)

tc_28_verify_repo_validators_by_five_required_scripts_expect_all_exit_zero() {
    #===>>> SETUP <<<===
    repo_root=$1
    s1="$repo_root/scripts/test_readme_templates.sh"
    s2="$repo_root/scripts/test_documentation_contract.sh"
    s3="$repo_root/scripts/test_slashcommands_complete.sh"
    s4="$repo_root/scripts/check_readme_mirror.sh"
    s5="$repo_root/slashCommands/tests/product_requirements_contract.sh"
    require_readable_fixtures "$s1" "$s2" "$s3" "$s4" "$s5"

    #===>>> BEHAVIOR <<<===
    rc1=0; bash "$s1" >/dev/null 2>&1 || rc1=$?
    rc2=0; bash "$s2" >/dev/null 2>&1 || rc2=$?
    rc3=0; bash "$s3" >/dev/null 2>&1 || rc3=$?
    rc4=0; bash "$s4" >/dev/null 2>&1 || rc4=$?
    rc5=0; sh "$s5" >/dev/null 2>&1 || rc5=$?

    #===>>> VERIFY <<<===
    VERIFY_KEYPOINT tc28_readme_templates_validator \
        'scripts/test_readme_templates.sh exits 0' \
        test "$rc1" -eq 0
    VERIFY_KEYPOINT tc28_documentation_contract_validator \
        'scripts/test_documentation_contract.sh exits 0' \
        test "$rc2" -eq 0
    VERIFY_KEYPOINT tc28_slashcommands_complete_validator \
        'scripts/test_slashcommands_complete.sh exits 0' \
        test "$rc3" -eq 0
    VERIFY_KEYPOINT tc28_readme_mirror_validator \
        'scripts/check_readme_mirror.sh exits 0' \
        test "$rc4" -eq 0
    VERIFY_KEYPOINT tc28_product_requirements_validator \
        'slashCommands/tests/product_requirements_contract.sh exits 0' \
        test "$rc5" -eq 0

    #===>>> CLEANUP <<<===
    :
}

#=================================================================================================
# SELECTED TEST EXECUTION HARNESS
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

require_readable_fixtures() {
    for fixture_path do
        if [ ! -r "$fixture_path" ]; then
            printf 'BROKEN_TEST: required fixture is unreadable: %s\n' "$fixture_path" >&2
            exit 2
        fi
    done
}

extract_preamble() {
    file=$1
    awk '/^## / { exit } { print }' "$file"
}

extract_h2_section() {
    file=$1
    title=$2
    awk -v t="## $title" '
        BEGIN { inside = 0 }
        $0 == t || index($0, t " ") == 1 { inside = 1; print; next }
        inside && /^## / { exit }
        inside { print }
    ' "$file"
}

extract_h3_section() {
    file=$1
    title=$2
    awk -v t="### $title" '
        BEGIN { inside = 0 }
        $0 == t || index($0, t " ") == 1 { inside = 1; print; next }
        inside && (/^## / || /^### /) { exit }
        inside { print }
    ' "$file"
}

text_matches_all() {
    text=$1
    shift
    [ -n "$text" ] || return 1
    for pattern do
        printf '%s\n' "$text" | grep -Eiq -- "$pattern" || return 1
    done
}

text_matches_none() {
    text=$1
    shift
    [ -n "$text" ] || return 1
    for pattern do
        if printf '%s\n' "$text" | grep -Eiq -- "$pattern"; then
            return 1
        fi
    done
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

file_matches_fixed_all() {
    target=$1
    shift
    [ -r "$target" ] || return 1
    for literal do
        grep -Fq -- "$literal" "$target" || return 1
    done
}

check_arch_view_package_contract() {
    target_root=$1
    arch_tpl="$target_root/slashCommands/templates/README_ArchDesignTemplate.md"
    readme_tpl="$target_root/slashCommands/templates/README_Template.md"
    take_cmd="$target_root/slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md"
    update_cmd="$target_root/slashCommands/commands/Px-SpecFlow/SPEC_updateArchDesign.md"
    review_cmd="$target_root/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md"
    drift_found=0

    views_sec=$(extract_h2_section "$arch_tpl" 'Architecture Views')
    if ! text_matches_none "$views_sec" '^### C4 Level 1' '^### C4 Level 2' '^### C4 Level 3'; then
        printf 'DRIFT: README_ArchDesignTemplate.md hardcodes C4 Level headings inside ## Architecture Views\n'
        drift_found=1
    fi

    for req_heading in \
        '## When, Where, and Why' \
        '## Architecture Documentation Roadmap' \
        '## View-Set Selection and Packaging' \
        '## Cross-View Element Correspondence'
    do
        if ! grep -Fq -- "$req_heading" "$arch_tpl"; then
            printf 'DRIFT: README_ArchDesignTemplate.md missing required heading: %s\n' "$req_heading"
            drift_found=1
        fi
    done

    if ! grep -Fq -- 'Primary Readers & Questions Answered' "$readme_tpl"; then
        printf 'DRIFT: README_Template.md missing required SPEC Docs column: Primary Readers & Questions Answered\n'
        drift_found=1
    fi

    for cmd_file in "$take_cmd" "$update_cmd" "$review_cmd"; do
        if ! file_matches_all "$cmd_file" 'View Packet' 'N/A because'; then
            printf 'DRIFT: %s missing synchronized View Packet / N/A because contract\n' "$(basename -- "$cmd_file")"
            drift_found=1
        fi
    done

    return "$drift_found"
}

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REPO_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/../.." && pwd)

requested_case=${CATDD_TEST_CASE:-all}
passed_count=0
failed_count=0
broken_count=0
matched_count=0

run_case() {
    case_id=$1
    case_function=$2

    if [ "$requested_case" != all ] && [ "$requested_case" != "$case_id" ]; then
        return 0
    fi

    matched_count=$((matched_count + 1))
    case_rc=0
    ( "$case_function" "$REPO_ROOT" ) || case_rc=$?

    if [ "$case_rc" -eq 0 ]; then
        passed_count=$((passed_count + 1))
        printf 'TC %s: GREEN/PASSED\n' "$case_id"
    elif [ "$case_rc" -eq 2 ]; then
        broken_count=$((broken_count + 1))
        failed_count=$((failed_count + 1))
        printf 'TC %s: BROKEN_TEST\n' "$case_id" >&2
    else
        failed_count=$((failed_count + 1))
        printf 'TC %s: RED/FAILING\n' "$case_id" >&2
    fi
}

# P0 Functional / Typical (16 TCs)
run_case TC-01 tc_01_verify_arch_template_by_outer_view_headings_expect_neutral_view_packets
run_case TC-02 tc_02_verify_arch_template_by_candidate_matrix_expect_depth_and_exclusion_rationale
run_case TC-03 tc_03_verify_arch_template_by_view_set_comparison_expect_five_view_sets_with_c4_starter
run_case TC-04 tc_04_verify_arch_template_by_view_packet_schema_expect_eight_mandatory_elements
run_case TC-05 tc_05_verify_arch_template_by_packaging_discipline_expect_inline_default_and_split_invariants
run_case TC-06 tc_06_verify_arch_template_by_interface_behavior_links_expect_authoritative_doc_links
run_case TC-07 tc_07_verify_arch_template_by_placeholder_discipline_expect_explicit_na_and_tbd_syntax
run_case TC-08 tc_08_verify_arch_template_by_cross_view_correspondence_expect_unified_element_table
run_case TC-09 tc_09_verify_overview_template_by_spec_docs_index_expect_file_level_readers_and_questions
run_case TC-10 tc_10_verify_arch_template_by_documentation_roadmap_expect_role_question_view_routing
run_case TC-11 tc_11_verify_take_arch_design_by_template_alignment_expect_view_selection_and_packet_contract
run_case TC-12 tc_12_verify_update_arch_design_by_template_alignment_expect_packet_correspondence_roadmap_sync
run_case TC-13 tc_13_verify_review_arch_design_by_template_alignment_expect_gates_and_semantic_delta_preserved
run_case TC-14 tc_14_verify_template_tests_by_legacy_and_additive_checks_expect_zero_heading_regression
run_case TC-26 tc_26_verify_arch_template_by_when_where_why_table_expect_visible_applicability_contract
run_case TC-27 tc_27_verify_overview_template_by_when_where_why_header_expect_visible_applicability_bullets

# P0 Functional / Edge (4 TCs)
run_case TC-15 tc_15_verify_arch_commands_by_justified_non_c4_view_set_expect_acceptance
run_case TC-16 tc_16_verify_arch_commands_by_linked_file_view_packets_expect_master_index_acceptance
run_case TC-17 tc_17_verify_arch_commands_by_verification_only_scope_expect_no_product_views_and_c4_compat
run_case TC-18 tc_18_verify_arch_contracts_by_complex_many_to_many_mapping_expect_optional_pairwise_tables

# P0 Functional / Misuse (4 TCs)
run_case TC-19 tc_19_verify_review_arch_design_by_unjustified_c4_or_missing_depth_expect_revise_route
run_case TC-20 tc_20_verify_review_arch_design_by_missing_notation_key_or_catalog_expect_revise_route
run_case TC-21 tc_21_verify_review_arch_design_by_silent_blank_or_bare_tbd_expect_revise_route
run_case TC-22 tc_22_verify_review_arch_design_by_duplicated_detail_design_specs_expect_revise_route

# P0 Functional / Fault (4 TCs)
run_case TC-23 tc_23_verify_contract_checker_by_mutated_template_or_command_drift_expect_non_zero_diagnostic
run_case TC-24 tc_24_verify_readme_template_test_by_deleted_preserved_heading_expect_non_zero_diagnostic
run_case TC-25 tc_25_verify_contract_test_by_self_contract_and_scope_check_expect_offline_read_only_isolation
run_case TC-28 tc_28_verify_repo_validators_by_five_required_scripts_expect_all_exit_zero

if [ "$matched_count" -eq 0 ]; then
    printf 'BROKEN_TEST: CATDD_TEST_CASE=%s matched no test case\n' "$requested_case" >&2
    exit 2
fi

printf 'SUMMARY: passed=%s failed=%s\n' "$passed_count" "$failed_count"
[ "$broken_count" -eq 0 ] && [ "$failed_count" -eq 0 ]
