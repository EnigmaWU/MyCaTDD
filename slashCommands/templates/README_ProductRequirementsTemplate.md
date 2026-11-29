# Product Requirements

> Living `youWantR` root. Replace placeholders while preserving source IDs,
> clause provenance, and explicit non-binding solution hints.

## PAM Goals

| Goal ID | Persona / Actor | Goal | Success Measure |
| --- | --- | --- | --- |
| `PRD-PAM-001` | `<actor>` | `<goal>` | `<observable metric>` |

## Stakeholder Map

Include positive, negative, and adjacent-system stakeholders so excluded or
affected interests remain visible.

The stakeholder map MUST explicitly identify negative stakeholders and adjacent
systems when they affect product scope.

| Stakeholder ID | Stakeholder / Adjacent System | Interest | Impact on Product Scope | Conflict |
| --- | --- | --- | --- | --- |
| `PRD-STK-001` | `<stakeholder or adjacent system>` | `<interest>` | `<positive, negative, or boundary impact>` | `<none or ref>` |

## Work and Product Boundary

Record the business events, absent or refused Non-Events, Brown Cow essence,
Business Use Cases (BUC), and Product Use Cases (PUC).

| Boundary ID | Event / Non-Event | BUC | Brown Cow Essence | PUC | Source Evidence |
| --- | --- | --- | --- | --- | --- |
| `PRD-BND-001` | `<event>` | `<BUC>` | `<what must remain true>` | `<PUC>` | `<source span>` |

## Probe Dispositions

Every probe family MUST record an evidence-backed result or an explicit
`not applicable` disposition with source/domain rationale.

| Probe ID | Probe Family | Result | Source Evidence | Disposition | Rationale |
| --- | --- | --- | --- | --- | --- |
| `PRD-PROBE-001` | `<Non-Event, Event-CRUD, custodial process, migration, or new-problem>` | `<result>` | `<source span>` | `<applicable or not applicable>` | `<rationale>` |

## Five-Module Elicitation Decisions

Execute these modules in order and present `three-to-five` ranked `closed-form`
options with consequences for each unresolved node.

| Module | Selected / Proposed Options | Consequences | Decision |
| --- | --- | --- | --- |
| `Objectives and Actors` | `<ranked options>` | `<consequences>` | `<decision>` |
| `Capabilities and Boundaries` | `<ranked options>` | `<consequences>` | `<decision>` |
| `Rules and Data` | `<ranked options>` | `<consequences>` | `<decision>` |
| `Hidden NFRs` | `<ranked options>` | `<consequences>` | `<decision>` |
| `Slicing and MVP Scope` | `<ranked options>` | `<consequences>` | `<decision>` |

`DontCare` records the exact `projectContext.md` default and its provenance.
`DontKnow` creates a blocking Pink Question with a decision owner.

## Elicitation Checkpoints (`PRD-DEC-*`)

The living PRD is the authoritative checkpoint record. After each completed
module, freeze the decision before a later module consumes it.

| Checkpoint ID | Module | Decision / Option | Provenance | Pink Question | Decision Owner | Downstream Modules | Status | Reopen Reference |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `PRD-DEC-001` | `<module>` | `<decision>` | `<source evidence or exact projectContext default>` | `<none or question>` | `<owner>` | `<modules>` | `<FROZEN or REOPENED>` | `<prior checkpoint and developer decision>` |

Analyzed `Chat History` cites the same `PRD-DEC` identifier and is an audit
record, not a competing checkpoint authority.

## Ten-Test Quality Gateway

Every candidate requirement MUST be evaluated by all ten checks. Record a
failed check and its approved disposition rather than hiding it.

| Clause ID | within scope | relevant | complete | meaningful | testable fit criterion | consistent terminology | viable | requirement-versus-solution | no gold plating | no unapproved creep |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `PRD-CL-001` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` |

## Domain Glossary and Data Dictionary

| Term / Data ID | Meaning | Type / Unit | Owner |
| --- | --- | --- | --- |
| `PRD-DATA-001` | `<term>` | `<type>` | `<owner>` |

## Event-CRUD and Non-Event Checks

| Domain Data | Create | Read | Update | Delete | Required Non-Event |
| --- | --- | --- | --- | --- | --- |
| `<entity>` | `<check>` | `<check>` | `<check>` | `<check>` | `<refusal or absence>` |

## Atomic PRD Clause and Fit-Criterion Ledger

Every source clause and fit criterion MUST have exactly one disposition:
`MATERIALIZED`, `WAITING_ROOM`, `ARCH_DRIVER`, or approved `EXCLUDED`.

| Source ID | Clause / Fit Criterion | Originator | Sat / Dissat | Conflicts | Disposition | Target |
| --- | --- | --- | --- | --- | --- | --- |
| `PRD-CL-001` | `<verbatim obligation>` | `<source>` | `<fit criterion>` | `<none or ref>` | `<disposition>` | `PRD-CAP-001` |

## Functionality and Invariant Index

Use stable functionality and invariant identifiers. Keep the `Evidence Span`
and `Domain Terms` necessary to extract a selected feature without copying
unrelated requirements.

| Functionality ID | Intent | Evidence Span | Domain Terms | Workflow Invariant | State Invariant |
| --- | --- | --- | --- | --- | --- |
| `PRD-FUNC-001` | `<intent>` | `<source evidence>` | `<terms>` | `<PRD-INV-001>` | `<state invariant>` |

## Tail Rule Ledger

Every extracted Tail Rule MUST be atomic and traceable. The total disposition
MUST conserve exactly 100% of source obligations.

| Tail Rule ID | Source Rule | Source Evidence | Disposition | Target |
| --- | --- | --- | --- | --- |
| `PRD-TAIL-001` | `<atomic source obligation>` | `<source span>` | `<MATERIALIZED, WAITING_ROOM, ARCH_DRIVER, or EXCLUDED>` | `<feature, invariant, or owned follow-up>` |

## Cross-Story Workflow Invariants

| Invariant ID | Rule | Applies To |
| --- | --- | --- |
| `PRD-INV-001` | `<rule that MUST remain true across stories>` | `<features>` |

## Hidden NFR Sweep

Record assumptions that are not explicit in the source but are required for a
complete `youWantR` model. The mandatory axes are Performance, Security,
Scalability, Usability, Reliability, and Domain. Compatibility and operability
remain supplemental checks where relevant and MUST NOT replace the six mandatory
axes.

| NFR ID | Axis | Assumption / Open Issue | Source | Owner | Destination Surface | Disposition |
| --- | --- | --- | --- | --- | --- | --- |
| `PRD-NFR-001` | `<Performance, Security, Scalability, Usability, Reliability, or Domain>` | `<assumption or no finding>` | `<source or missing>` | `<owner>` | `<architecture, detail design, project-context, or open issue>` | `<open, resolved, or no finding>` |

## Product Obligations and Candidate Interface Contracts

Product Obligation rows preserve observable `youWantR` outcomes. Candidate
Interface rows are non-binding inputs to later architecture or detail design;
they MUST NOT be treated as product acceptance.

| Obligation ID | Product Obligation | Source Evidence | Disposition |
| --- | --- | --- | --- |
| `PRD-OBL-001` | `<observable product outcome>` | `<source span>` | `<MATERIALIZED, WAITING_ROOM, or EXCLUDED>` |

| Candidate Interface ID | API / CLI / Signature / Protocol / Exception Detail | Linked Obligation | Destination | Binding |
| --- | --- | --- | --- | --- |
| `PRD-IFC-001` | `<candidate interface detail>` | `<PRD-OBL-001>` | `<architecture or detail design>` | `no` |

## Verification Obligation Handoff

Record applicable verification obligations for the selected feature. Preserve
the relevance basis so unrelated PRD content is not copied into the story.

| Obligation ID | Test Level | Obligation | Relevance | Evidence Span |
| --- | --- | --- | --- | --- |
| `PRD-VER-001` | `<UnitTesting, SysTesting, or UserTesting>` | `<verification outcome>` | `<selected feature or invariant>` | `<source span>` |

## Requirement Dependency DAG and Waiting Room

Wave 1 is the current focus. Waves 2..K remain in the Volere #26 Waiting Room
until `prd_operation: next_wave` updates the living PRD.

| Feature ID | Stable Capability | Wave | Depends On | Waiting Room State |
| --- | --- | --- | --- | --- |
| `PRD-CAP-001` | `<feature>` | `Wave-1` | `<none>` | `ACTIVE` |

## Open Issues

| Issue ID | Blocking | Question / Fit Conflict | Owner | Resolution |
| --- | --- | --- | --- | --- |
| `PRD-ISSUE-001` | `<yes or no>` | `<question>` | `<owner>` | `<pending>` |

## Candidate Solution Ideas and Brownfield Touchpoints

Premature `HOW` hints are non-binding. They MUST NOT become user-story
acceptance criteria without later architecture or detail-design approval.

| Idea ID | Reuse / Extend / New | Candidate Solution or Tech Hint | Binding |
| --- | --- | --- | --- |
| `PRD-IDEA-001` | `<REUSE or EXTEND or NEW>` | `<implementation hint>` | `no` |

## Usage Example

1. Import a source with `SPEC_importProductRequire`.
2. Analyze it into this PRD root with `SPEC_analyzeProductRequire` using
   `decompose`, `next_wave`, or `reconcile_delta`.
3. Select one current `PRD-CAP-*` feature.
4. Materialize exactly one traceable user story with `SPEC_analyzeFeature`.
