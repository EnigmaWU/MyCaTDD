# Product Requirements

> Living `youWantR` root. Replace placeholders while preserving source IDs,
> source evidence, and explicit non-binding solution hints.

## PAM Goals

| Goal ID | Persona / Actor | Goal | Success Measure |
| --- | --- | --- | --- |
| `PRD-PAM-001` | `<actor>` | `<goal>` | `<observable metric>` |

## Feature Register

Each row is one total product Feature. `PRD-FEAT-*` is the only
story-selection unit.

| Feature ID | Total Feature | Intent / Brown Cow Essence | Shared WHO | Shared WHERE | Shared WHY | Source Evidence | Wave | Dependencies | State | Legacy Aliases |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `PRD-FEAT-001` | `<total product feature>` | `<product outcome>` | `<actor or boundary>` | `<scope or environment>` | `<value or rule>` | `<source span>` | `Wave-1` | `<none or ref>` | `ACTIVE` | `<none or legacy ids>` |

## Expectation Register

Each `PRD-EXP-*` belongs to exactly one Feature. A Feature MAY contain many
Expectations. Use all relevant 5W1H dimensions; record `N/A` with rationale for
an irrelevant dimension rather than omitting it.

`Expectation Type` is one of `Functional`, `Quality`, `Constraint`,
`ArchitectureDriver`, `Boundary`, `Exclusion`, `Interface`, or `Operational`.

| Expectation ID | Owning FEAT | Expectation Type | WHO | WHEN | WHERE | WHAT | WHY | Product HOW | Source Evidence | Fit Criterion | Disposition | Open Reference | Legacy Aliases |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `PRD-EXP-001` | `PRD-FEAT-001` | `<type>` | `<actor>` | `<trigger or condition>` | `<scope>` | `<observable expected outcome>` | `<reason>` | `<externally binding HOW or none>` | `<source span>` | `<Sat/Dissat>` | `<MATERIALIZED, WAITING_ROOM, or EXCLUDED>` | `<none or PRD-ISSUE ref>` | `<none or alias>` |

Product HOW is allowed only when the product itself mandates externally
observable behavior or a constraint. Internal implementation MUST remain a
non-binding candidate and MUST NOT populate product HOW.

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

| Expectation ID | within scope | relevant | complete | meaningful | testable fit criterion | consistent terminology | viable | requirement-versus-solution | no gold plating | no unapproved creep |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `PRD-EXP-001` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` | `<pass or fail>` |

### Quality Gateway Provenance

| Expectation ID | Originator | Sat / Dissat | Conflicts | Failed Check Disposition |
| --- | --- | --- | --- | --- |
| `PRD-EXP-001` | `<source role or artifact>` | `<satisfaction and dissatisfaction criterion>` | `<none or ref>` | `<none or approved disposition>` |

## Domain Glossary and Data Dictionary

| Term / Data ID | Meaning | Type / Unit | Owner |
| --- | --- | --- | --- |
| `PRD-DATA-001` | `<term>` | `<type>` | `<owner>` |

## Event-CRUD and Non-Event Checks

| Domain Data | Create | Read | Update | Delete | Required Non-Event |
| --- | --- | --- | --- | --- | --- |
| `<entity>` | `<check>` | `<check>` | `<check>` | `<check>` | `<refusal or absence>` |

## Source Obligation Ledger

Every raw source obligation and fit criterion MUST have exactly one stable
`PRD-TAIL-*` row. Its disposition is exactly one of `MATERIALIZED_EXP`,
`WAITING_ROOM_EXP`, `OPEN_QUESTION`, `DEFERRED`, `EXCLUDED`, `NON_BINDING`, or
`ALTERNATE_OWNER`.

`EXP IDs` are required only for materialized or waiting-room Expectations.
`Open Reference`, `Candidate Reference`, and `Alternate Owner` are required by
their respective dispositions. An unresolved question MUST remain an open
decision and MUST NOT become an approved EXP. The conservation count MUST equal
the declared source count and exactly 100% of source obligations.

Each source row has a `Conservation Count` value of `1`.

| Source Obligation ID | Source Text / Fit Criterion | Source Evidence | Disposition | EXP IDs | Open Reference | Candidate Reference | Alternate Owner | Conservation Count |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `PRD-TAIL-001` | `<atomic source obligation>` | `<source span>` | `<MATERIALIZED_EXP, WAITING_ROOM_EXP, OPEN_QUESTION, DEFERRED, EXCLUDED, NON_BINDING, or ALTERNATE_OWNER>` | `<one or more PRD-EXP-* or none>` | `<none or PRD-ISSUE ref>` | `<none or PRD-IDEA ref>` | `<none or owner>` | `1` |

## Functionality and Invariant Index

Use stable functionality and invariant identifiers. Keep the `Evidence Span`
and `Domain Terms` necessary to extract a selected feature without copying
unrelated requirements.

| Functionality ID | Intent | Evidence Span | Domain Terms | Workflow Invariant | State Invariant |
| --- | --- | --- | --- | --- | --- |
| `PRD-FUNC-001` | `<intent>` | `<source evidence>` | `<terms>` | `<PRD-INV-001>` | `<state invariant>` |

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

Observable product obligations are represented only by `PRD-EXP-*`. Candidate
Interface rows are non-binding inputs to later architecture or detail design;
they MUST NOT be treated as product acceptance.

| Candidate Interface ID | API / CLI / Signature / Protocol / Exception Detail | Linked EXP | Destination | Binding |
| --- | --- | --- | --- | --- |
| `PRD-IFC-001` | `<candidate interface detail>` | `<PRD-EXP-001>` | `<architecture or detail design>` | `no` |

## Verification Obligation Handoff

Record applicable verification obligations for the selected feature. Preserve
the relevance basis so unrelated PRD content is not copied into the story.

| Obligation ID | Test Level | Obligation | Relevance | Evidence Span |
| --- | --- | --- | --- | --- |
| `PRD-VER-001` | `<UnitTesting, SysTesting, or UserTesting>` | `<verification outcome>` | `<selected feature or invariant>` | `<source span>` |

## Requirement Dependency DAG and Waiting Room

Wave 1 is the current focus. Waves 2..K remain in the Volere #26 Waiting Room
until `prd_operation: next_wave` updates the living PRD.

| Feature ID | Total Feature | Wave | Depends On | Waiting Room State |
| --- | --- | --- | --- | --- |
| `PRD-FEAT-001` | `<feature>` | `Wave-1` | `<none>` | `ACTIVE` |

## Legacy Identity Mappings

Historical CAP/CL identities are preserved only here. A legacy ID maps to at
most one canonical ID at a time; a canonical ID MAY retain multiple historical
aliases. Alias rows are append-only and keyed by `(Legacy ID, Alias Revision)`.
The latest revision is current, and a collision MUST stop reconciliation.

| Legacy ID | Canonical ID | Kind | Alias Revision | Source Revision | Mapping Owner | Status |
| --- | --- | --- | --- | --- | --- | --- |
| `<none or historical CAP/CL ID>` | `<PRD-FEAT-* or PRD-EXP-*>` | `<FEAT_ALIAS or EXP_ALIAS>` | `<integer>` | `<source revision>` | `<owner>` | `<ACTIVE_ALIAS, RETIRED, or SUPERSEDED_WITH_LINEAGE>` |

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
3. Select one current `PRD-FEAT-*` feature.
4. Materialize exactly one traceable user story with `SPEC_analyzeFeature`.
