# Product Requirements Detail-Level Verification Design

## Story and Design Inputs

- Active FEAT/EXP story: `US-catddMaintainer-normalizePrdFeatureExpectationLanguage`
- Active StoryIdAlias: `US-261129.212225`
- Active requirements: [FEAT/EXP Living PRD Story](../../.catdd/spec/doingUS/20261129-normalize-prd-feature-expectation-language-UserStory.md)
- Active task plan: [FEAT/EXP Living PRD Tasks](../../.catdd/spec/doingUS/20261129-normalize-prd-feature-expectation-language-UserStory-Tasks.md)
- Completed refinement story: `US-catddMaintainer-improveProductRequirementAnalysisQuality`
- StoryIdAlias: `US-261128.162112`
- Completed requirements: [PRD Quality Refinement Story](../../.catdd/spec/doneUS/20261128-refine-product-require-analysis-quality-UserStory.md)
- Retained baseline: `US-specDeveloper-supportProductRequirementsInSpecFlow` (`US-261118.221254`)
- Completed baseline requirements: [PRD-Feature Story](../../.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md)
- Detail design: [Product Requirements Detail Design](README_ProductRequirementsDetailDesign.md)
- SUT: `slashCommands` command contracts plus `methodPrompts` Product Requirements semantics
- Test level: `UnitTesting`
- Test scope: `realSysRtm` for retained baseline TPs; `mockSysRtm` is sufficient
  for the active FEAT/EXP source-contract TPs
- Test file: `slashCommands/tests/product_requirements_contract.sh`
- Architecture verification: not applicable; source-only story

## Verification Constraints and Goals

| Constraint / Goal | Source | Why It Matters | Observable Evidence |
| --- | --- | --- | --- |
| Required source files and headings exist | `US-261118.221254-AC-Typical-01`, `US-261118.221254-AC-Typical-05`, `US-261118.221254-AC-Typical-06`, `US-261118.221254-AC-Typical-07`, `US-261118.221254-AC-Typical-08`, `US-261118.221254-AC-Typical-09`, `US-261118.221254-AC-Typical-10`, `US-261118.221254-AC-Typical-11` | Prevents documentation references without a canonical implementation | Shell assertions |
| Canonical source delivery and mirror parity are complete | Story `## Scope` and `## Story Completion Conditions` | A command contract without its template, flow, catalog, or changed EN/ZH mirrors is incomplete | Exact file, heading, and reference assertions |
| Import metadata and reporting are explicit | `US-261118.221254-AC-Typical-01` | Source loss, mode ambiguity, and missing provenance are otherwise undetectable | Field, path, mode, and next-command assertions |
| PRD operations never create stories directly | `US-261118.221254-AC-Typical-05`, `US-261118.221254-AC-Typical-06`, `US-261118.221254-AC-Typical-07`, `US-261118.221254-AC-Fault-03` | Enforces the selected-feature handoff boundary | Command-text assertions |
| Wave, delta, and handoff semantics are atomic and observable | `US-261118.221254-AC-Typical-06`, `US-261118.221254-AC-Typical-07` | Aggregated oracles can pass while identity, blockers, or delta classifications are absent | Classification, preservation, trace, and non-copy assertions |
| Feature ID takes precedence and preserves trace | `US-261118.221254-AC-Typical-06`, `US-261118.221254-AC-Misuse-03` | Prevents artifact loss and untraceable stories | Command-text assertions |
| Product exclusions and local test boundary hold | `US-261118.221254-AC-Typical-09`, `US-261118.221254-AC-Typical-10`, `US-261118.221254-AC-Typical-11` | Keeps scope and verification inside approved directories | Repository-path and command-text assertions |
| P0 edge/misuse/fault branches are explicit | `US-261118.221254-AC-Edge-01`, `US-261118.221254-AC-Edge-02`, `US-261118.221254-AC-Misuse-01`, `US-261118.221254-AC-Misuse-02`, `US-261118.221254-AC-Misuse-03`, `US-261118.221254-AC-Fault-02`, `US-261118.221254-AC-Fault-03` | Prevents omission of invalid inputs and failure behavior | Command-text assertions |
| Volere completeness and Quality Gateway are executable requirements | `US-261128.162112-AC-Typical-01`, `US-261128.162112-AC-Fault-01` | Prevents only happy-path stakeholder/event coverage and silent quality failures | Boundary, probe-disposition, ten-check, provenance, and blocked-completion assertions |
| Elicitation and hidden assumptions are stateful and traceable | `US-261128.162112-AC-Typical-02`, `US-261128.162112-AC-Edge-02` | Prevents open-ended prompting, invented defaults, lost preferences, and unowned assumptions | Module-order, ranked-option, freeze/reopen, and owner-routing assertions |
| Functionality, tail rules, and interface ownership remain separate | `US-261128.162112-AC-Typical-03`, `US-261128.162112-AC-Typical-04`, `US-261128.162112-AC-Misuse-01` | Prevents tail-rule loss and premature API/CLI/signature contracts in the PRD | Index, conservation-total, candidate-contract, and forbidden-embedding assertions |
| Downstream extraction and adversarial candidates are scoped | `US-261128.162112-AC-Edge-03`, `US-261128.162112-AC-Misuse-02`, `US-261128.162112-AC-Fault-02` | Prevents unrelated PRD copying, missing verification obligations, wrong-SUT candidates, and silent source drift | Relevance, test-level, SUT-grounding, and observable diagnostic assertions |
| FEAT/EXP is the only canonical product hierarchy | `US-261129.212225-AC-Typical-01`, `US-261129.212225-AC-Misuse-01` | Prevents CAP/CL synonym drift and competing product keys | Source-term, relation, and forbidden-alias assertions |
| Expectation records satisfy the 5W1H contract | `US-261129.212225-AC-Typical-01`, `US-261129.212225-AC-Edge-01` | Makes functional, quality, constraint, exclusion, and operational expectations complete without promoting internal design | Field, typed-obligation, and product-binding HOW assertions |
| FEAT/EXP generation preserves every source obligation | `US-261129.212225-AC-Typical-02`, `US-261129.212225-AC-Fault-01` | Preserves the predecessor 100% conservation invariant after replacing the CL product identity | Register, disposition, and conservation assertions |
| One selected FEAT produces one story with relevant EXP evidence only | `US-261129.212225-AC-Typical-03`, `US-261129.212225-AC-Misuse-01` | Prevents per-EXP story fragmentation and unrelated PRD copying | Input, ownership, handoff, and relevance assertions |
| Authorized source and guide surfaces agree on FEAT/EXP | `US-261129.212225-AC-Typical-04`, `US-261129.212225-AC-Fault-01` | Prevents command/method/template/flow/guide drift after the terminology change | Exact file and marker assertions across the approved source boundary |

## Behavior Inventory

| Source reference | Operation / rule / invariant | In-scope variants and dimensions | Questions raised |
| --- | --- | --- | --- |
| `US-261118.221254-AC-Typical-01` / `RULE-01` | Preserve PRD intake without synthesizing downstream artifacts | Markdown/converted Markdown; inline/subagent/auto; maturity/source-kind values | None |
| Story `## Scope` / `## Story Completion Conditions` | Deliver the complete canonical source surface and changed mirror surfaces | Method files; template; command catalog; flow; guides; EN/ZH parity; required Markdown checks | None |
| `US-261118.221254-AC-Typical-05` / `RULE-03`, `RULE-04`, `RULE-10` | Create and evolve the configured living PRD root | Default/custom file/custom directory; decompose/next-wave/delta; valid/blocked input | None |
| `US-261118.221254-AC-Typical-06` / `RULE-04`, `RULE-11` | Materialize one traceable story while preserving blockers and excluding unrelated PRD content | Pending feature only; PRD feature only; both; blocked feature; relevant versus unrelated PRD content | None |
| `US-261118.221254-AC-Typical-07` / `RULE-04`, `RULE-05` | Advance waves and reconcile revisions without creating stories | Brownfield context; all four delta classifications; `StoryIdAlias` / `CreatedAt`; archive | None |
| `US-261118.221254-AC-Typical-08` / `US-261118.221254-AC-Typical-09` / `US-261118.221254-AC-Typical-10` / `RULE-12`, `RULE-13`, `RULE-14` | Keep architecture scope, source ownership, and method semantics explicit | Verification-only/product architecture; method versus slash ownership | None |
| `US-261118.221254-AC-Typical-11` / `RULE-15` | Prove source contracts with a local non-mutating test | Test present/absent; RED/GREEN; prohibited dependency/path | None |
| `US-261118.221254-AC-Edge-01` / `US-261118.221254-AC-Edge-02` / `RULE-02`, `RULE-03`, `RULE-07`, `RULE-08` | Route proportionate inputs and quarantine premature implementation hints | Rabbit/Horse/Elephant; structured US; PRD/non-PRD repository | None |
| `US-261118.221254-AC-Misuse-01` / `US-261118.221254-AC-Misuse-02` / `US-261118.221254-AC-Misuse-03` / `RULE-01`, `RULE-05`, `RULE-07`, `RULE-08`, `RULE-09`, `RULE-11` | Reject invalid source, identity, path, mode, and feature-ID conditions | Abort input; autonomous requirements; collision/path escape; unknown/retired ID | None |
| `US-261118.221254-AC-Fault-02` / `US-261118.221254-AC-Fault-03` / `RULE-03`, `RULE-04`, `RULE-05`, `RULE-09`, `RULE-10` | Stop safely on workspace, PRD-root, input, and completeness failures | Workspace drift; missing/invalid root; binary input; blocking questions; incomplete conservation | None |
| `US-261128.162112-AC-Typical-01` / `RULE-01`, `RULE-02` | Qualify boundary completeness, all five probe families, ten Quality Gateway checks, and clause provenance | Event/Non-Event; CRUD; custodial; migration; new problem; applicable/not applicable | None |
| `US-261128.162112-AC-Typical-02` / `US-261128.162112-AC-Edge-02` / `RULE-04`, `RULE-05`, `RULE-06` | Execute the module tree and preserve preference/assumption state | Five modules; ranked choices; `DontCare`; `DontKnow`; freeze/reopen; six hidden axes | None |
| `US-261128.162112-AC-Typical-03` / `US-261128.162112-AC-Typical-04` / `US-261128.162112-AC-Edge-03` / `RULE-07`, `RULE-08`, `RULE-09`, `RULE-10`, `RULE-12` | Preserve functionality/invariant identity, tail conservation, interface ownership, source synchronization, and relevant downstream obligations | Index/tail; product/interface; exact file surfaces; Unit/Sys/User slicing | None |
| `US-261128.162112-AC-Edge-01` / `US-261128.162112-AC-Misuse-01` / `US-261128.162112-AC-Misuse-02` / `US-261128.162112-AC-Fault-01` / `US-261128.162112-AC-Fault-02` / `RULE-01`, `RULE-03`, `RULE-06`, `RULE-09`, `RULE-11`, `RULE-12` | Route proportional input, quarantine invalid HOW detail, validate SUT ownership, and preserve bounded failures | Rabbit/Horse/Elephant; exact interface detail; grounded/ungrounded misuse; incomplete gates; contract drift | None |
| `US-261129.212225-AC-Typical-01` / `RULE-01`, `RULE-02`, `RULE-03`, `RULE-04` | Define FEAT as the total feature and EXP as an owned expectation with relevant 5W1H | One FEAT to many EXPs; functional, quality, constraint, driver, boundary, exclusion, interface, operational types | None |
| `US-261129.212225-AC-Typical-02` / `RULE-02`, `RULE-04`, `RULE-06` | Generate conserved Feature and Expectation registers | Resolved obligation, unresolved question, exclusion, deferral, non-binding HOW | None |
| `US-261129.212225-AC-Typical-03` / `RULE-05`, `RULE-06` | Hand one selected FEAT to one story | Relevant EXPs, fit criteria, invariants, evidence spans, verification obligations, unknown FEAT | None |
| `US-261129.212225-AC-Typical-04` / `RULE-01`, `RULE-07`, `RULE-08` | Keep authorized source surfaces synchronized | Commands, method, template, EN/ZH flows and guides, detail verification, contract test | None |
| `US-261129.212225-AC-Edge-01` / `RULE-03`, `RULE-04`, `RULE-08` | Classify every resolved obligation without overloading EXP | Typed obligations, N/A rationale, accepted assumption, unresolved question, internal solution hint | None |
| `US-261129.212225-AC-Misuse-01` / `RULE-01`, `RULE-02`, `RULE-03`, `RULE-08` | Reject synonym drift and semantic overloading | CAP/CL canonical use, `PRD-REQ`/`PRD-BEH` peers, unresolved question as EXP, one EXP per story | None |
| `US-261129.212225-AC-Fault-01` / `RULE-06`, `RULE-07`, `RULE-08` | Block on contract or conservation failure | Missing surface, failed contract check, lost obligation, silent legacy rewrite | None |

## Test-Level Assignment and Routing

| TP range | Category | `TestLevel` | `TestScope` | Peer reality | Owning design | Promotion reference |
| --- | --- | --- | --- | --- | --- | --- |
| `TP-001`, `TP-005`, `TP-007..008`, `TP-016..022`, `TP-033..047`, `TP-056..066` | Typical | `UnitTesting` | `realSysRtm` | Real local repository files | This document | N/A |
| `TP-086..096`, `TP-099..102` | Typical | `UnitTesting` | `mockSysRtm` | No external peer; repository source files are fixtures | This document | N/A |
| `TP-048..051`, `TP-067..070` | Edge | `UnitTesting` | `realSysRtm` | Real local repository files | This document | N/A |
| `TP-103..107` | Edge | `UnitTesting` | `mockSysRtm` | No external peer; repository source files are fixtures | This document | N/A |
| `TP-013`, `TP-023`, `TP-025..028`, `TP-052..053`, `TP-071..072` | Misuse | `UnitTesting` | `realSysRtm` | Real local repository files | This document | N/A |
| `TP-098`, `TP-108..111` | Misuse | `UnitTesting` | `mockSysRtm` | No external peer; repository source files are fixtures | This document | N/A |
| `TP-015`, `TP-029..032`, `TP-054..055`, `TP-073..074` | Fault | `UnitTesting` | `realSysRtm` | Real local repository files | This document | N/A |
| `TP-097`, `TP-112..115` | Fault | `UnitTesting` | `mockSysRtm` | No external peer; repository source files are fixtures | This document | N/A |

All TPs use `UnitTesting`. Retained baseline TPs keep `realSysRtm`; the new
FEAT/EXP source-contract slice uses `mockSysRtm` because no external system is
under test. Repository source files are deterministic local fixtures and every
external dependency is absent rather than unmocked. The SUT is the local
Markdown source contract; the test does not execute product runtime behavior.

## CaTDD x Agile Testing Quadrants Coverage

| CaTDD method axis | Agile quadrant axis | Verification meaning | Required Now | Evidence |
| --- | --- | --- | --- | --- |
| Typical | Q1/Q2 Support | Baseline lifecycle plus FEAT/EXP semantics, 5W1H, conservation, and one-FEAT handoff are explicit | Yes | TC-001, TC-008, TC-010..011, TC-019..025, TC-036..050, TC-059..069, TC-089..099, TC-102..105 |
| Edge | Q1/Q2/Q3 | Proportionality, checkpoint reopening, obligation typing, unresolved-state routing, migration aliases, and relevance-scoped extraction are explicit | Yes | TC-051..054, TC-070..073, TC-106..110 |
| Misuse | Q1/Q3 | Invalid caller, unknown FEAT, synonym drift, competing keys, interface-contract leakage, and wrong-SUT candidates are explicit | Yes | TC-016, TC-026, TC-028..031, TC-055..056, TC-074..075, TC-101, TC-111..114 |
| Fault | Q1/Q4 | Unexpected PRD mutation, workspace/readability, incomplete quality/conservation, alias drift, and contract-drift failures are explicit | Yes | TC-018, TC-032..035, TC-057..058, TC-076..077, TC-100, TC-115..118 |

## Test-Point Discovery Ledger

| TP ID | Owning AC | Covering TC | Source / rule | Observable oracle | Category | TestLevel | TestScope | Disposition | TC Declaration |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `US-261118.221254-TP-001` | `US-261118.221254-AC-Typical-01` | `US-261118.221254-TC-001` | `EX-01`, `RULE-01` | Import preserves source sections or traceable links and creates no story, AC, architecture, or living-PRD side effect | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-001` |
| `US-261118.221254-TP-002` | `US-261118.221254-AC-Typical-05` | `US-261118.221254-TC-005` | `EX-08`, `RULE-03`, `RULE-04`, `RULE-10` | Historical aggregate root-precedence/conservation/archive/no-story obligation | Typical | `UnitTesting` | `realSysRtm` | EXCLUDED | Superseded by TP-017..019 and TP-033..035 |
| `US-261118.221254-TP-003` | `US-261118.221254-AC-Typical-06` | `US-261118.221254-TC-006` | `EX-09`, `EX-11`, `RULE-11` | Historical aggregate input-mode/trace/immutability obligation | Typical | `UnitTesting` | `realSysRtm` | EXCLUDED | Superseded by TP-020..022 and TP-036 |
| `US-261118.221254-TP-004` | `US-261118.221254-AC-Typical-07` | `US-261118.221254-TC-007` | `EX-10`, `RULE-04`, `RULE-05` | Historical aggregate wave/delta obligation | Typical | `UnitTesting` | `realSysRtm` | EXCLUDED | Superseded by TP-041..042 and TP-034; TC-007 to retire |
| `US-261118.221254-TP-005` | `US-261118.221254-AC-Typical-08` | `US-261118.221254-TC-008` | `EX-12`, `RULE-12` | Architecture commands disclose `verification_only` and product-scope fallback | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-008` |
| `US-261118.221254-TP-006` | `US-261118.221254-AC-Typical-09` | `US-261118.221254-TC-009` | `EX-13`, `RULE-13` | Historical aggregate source-delivery obligation | Typical | `UnitTesting` | `realSysRtm` | EXCLUDED | Superseded by TP-043..047; TC-009 to retire |
| `US-261118.221254-TP-007` | `US-261118.221254-AC-Typical-10` | `US-261118.221254-TC-010` | `EX-14`, `RULE-14` | Method layer owns semantics and slash layer references it | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-010` |
| `US-261118.221254-TP-008` | `US-261118.221254-AC-Typical-11` | `US-261118.221254-TC-011` | `EX-15`, `RULE-15` | Test is local, dependency-free, non-mutating, and contains declared AC/TP/TC trace | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-011` |
| `US-261118.221254-TP-009` | `US-261118.221254-AC-Edge-01` | `US-261118.221254-TC-012` | `EX-06`, `RULE-02`, `RULE-07` | Historical aggregate proportionality/option-tree obligation | Edge | `UnitTesting` | `realSysRtm` | EXCLUDED | Superseded by TP-048..049; TC-012 to retire |
| `US-261118.221254-TP-010` | `US-261118.221254-AC-Edge-02` | `US-261118.221254-TC-013` | `EX-07`, `RULE-03`, `RULE-08` | Historical aggregate quarantine/coexistence obligation | Edge | `UnitTesting` | `realSysRtm` | EXCLUDED | Superseded by TP-050..051; TC-013 to retire |
| `US-261118.221254-TP-011` | `US-261118.221254-AC-Misuse-01` | `US-261118.221254-TC-014` | `CEX-01`, `RULE-01`, `RULE-07`, `RULE-08` | Historical aggregate misuse obligation | Misuse | `UnitTesting` | `realSysRtm` | EXCLUDED | Superseded by TP-023..025 |
| `US-261118.221254-TP-012` | `US-261118.221254-AC-Misuse-02` | `US-261118.221254-TC-015` | `CEX-02`, `RULE-05`, `RULE-09` | Historical aggregate identity/path obligation | Misuse | `UnitTesting` | `realSysRtm` | EXCLUDED | Superseded by TP-026..028 |
| `US-261118.221254-TP-013` | `US-261118.221254-AC-Misuse-03` | `US-261118.221254-TC-016` | `CEX-06`, `RULE-11` | Unknown/retired PRD feature ID is rejected without writes | Misuse | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-016` |
| `US-261118.221254-TP-014` | `US-261118.221254-AC-Fault-02` | `US-261118.221254-TC-017` | `CEX-04`, `RULE-05`, `RULE-09` | Historical aggregate workspace/input fault obligation | Fault | `UnitTesting` | `realSysRtm` | EXCLUDED | Superseded by TP-029..032 |
| `US-261118.221254-TP-015` | `US-261118.221254-AC-Fault-03` | `US-261118.221254-TC-018` | `CEX-05`, `RULE-03`, `RULE-04`, `RULE-10` | Blocking PRD gaps preserve evidence and prevent Ready stories | Fault | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-018` |
| `US-261118.221254-TP-016` | `US-261118.221254-AC-Typical-01` | `US-261118.221254-TC-019` | `RULE-01` | `auto` selects `subagent` for multi-artifact input or above 120 lines / 8KB and `inline` otherwise | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-019` |
| `US-261118.221254-TP-017` | `US-261118.221254-AC-Typical-05` | `US-261118.221254-TC-020` | `EX-08`, `RULE-10` | `custom_prd_file` takes precedence for the living PRD root | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-020` |
| `US-261118.221254-TP-018` | `US-261118.221254-AC-Typical-05` | `US-261118.221254-TC-021` | `EX-08`, `RULE-10` | `custom_prd_dir/README_ProductRequirements.md` is selected when no explicit file is configured | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-021` |
| `US-261118.221254-TP-019` | `US-261118.221254-AC-Typical-05` | `US-261118.221254-TC-022` | `EX-08`, `RULE-10` | Project-root `README_ProductRequirements.md` is selected when no override is configured | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-022` |
| `US-261118.221254-TP-020` | `US-261118.221254-AC-Typical-06` | `US-261118.221254-TC-023` | `EX-09`, `RULE-11` | `pending_feature` alone preserves the existing feature-analysis workflow | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-023` |
| `US-261118.221254-TP-021` | `US-261118.221254-AC-Typical-06` | `US-261118.221254-TC-024` | `EX-09`, `RULE-11` | `prd_feature_id` alone creates one story with feature and clause trace | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-024` |
| `US-261118.221254-TP-022` | `US-261118.221254-AC-Typical-06` | `US-261118.221254-TC-025` | `EX-11`, `RULE-11` | Supplying both inputs selects `prd_feature_id` and leaves the pending file untouched | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-025` |
| `US-261118.221254-TP-023` | `US-261118.221254-AC-Misuse-01` | `US-261118.221254-TC-026` | `CEX-01`, `RULE-07` | `abortUS/*` input is rejected and routed to `SPEC_analyzeAbortedUserStory` | Misuse | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-026` |
| `US-261118.221254-TP-024` | `US-261118.221254-AC-Misuse-01` | `US-261118.221254-TC-027` | `CEX-01`, `RULE-07` | Historical aggregate orientation-mode obligation | Misuse | `UnitTesting` | `realSysRtm` | EXCLUDED | Superseded by TP-052..053; TC-027 to retire |
| `US-261118.221254-TP-025` | `US-261118.221254-AC-Misuse-01` | `US-261118.221254-TC-028` | `RULE-08` | Technical-plumbing-only "Faux Agile" items are rejected as standalone user stories | Misuse | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-028` |
| `US-261118.221254-TP-026` | `US-261118.221254-AC-Misuse-02` | `US-261118.221254-TC-029` | `CEX-02`, `RULE-09` | A colliding Story ID or StoryIdAlias stops before writes | Misuse | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-029` |
| `US-261118.221254-TP-027` | `US-261118.221254-AC-Misuse-02` | `US-261118.221254-TC-030` | `CEX-02`, `RULE-09` | A missing historical CreatedAt stops before migration writes | Misuse | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-030` |
| `US-261118.221254-TP-028` | `US-261118.221254-AC-Misuse-02` | `US-261118.221254-TC-031` | `CEX-02`, `RULE-09` | A path escaping the repository or `metaspec_root` is rejected before mutation | Misuse | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-031` |
| `US-261118.221254-TP-029` | `US-261118.221254-AC-Fault-02` | `US-261118.221254-TC-032` | `CEX-04`, `RULE-09` | Multiple populated metaspec workspaces stop and route to `HARNESS_migrateMetaspec` | Fault | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-032` |
| `US-261118.221254-TP-030` | `US-261118.221254-AC-Fault-02` | `US-261118.221254-TC-033` | `CEX-04`, `RULE-04` | Missing living PRD on an update operation routes to `decompose` or ASK | Fault | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-033` |
| `US-261118.221254-TP-031` | `US-261118.221254-AC-Fault-02` | `US-261118.221254-TC-034` | `CEX-04`, `RULE-10` | An invalid custom PRD file or directory is rejected before mutation | Fault | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-034` |
| `US-261118.221254-TP-032` | `US-261118.221254-AC-Fault-02` | `US-261118.221254-TC-035` | `CEX-04`, `RULE-09` | An unconverted or unreadable binary source is rejected with Markdown-conversion guidance | Fault | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-035` |
| `US-261118.221254-TP-033` | `US-261118.221254-AC-Typical-05` | `US-261118.221254-TC-036` | `EX-08`, `RULE-03` | The living PRD preserves every source clause and fit criterion with explicit disposition | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-036` |
| `US-261118.221254-TP-034` | `US-261118.221254-AC-Typical-05` | `US-261118.221254-TC-037` | `EX-08`, `RULE-04` | The analyzed intake is archived with mandatory chat history | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-037` |
| `US-261118.221254-TP-035` | `US-261118.221254-AC-Typical-05` | `US-261118.221254-TC-038` | `EX-08`, `RULE-04` | PRD analysis creates no `todoUS` story or story-registry write | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-038` |
| `US-261118.221254-TP-036` | `US-261118.221254-AC-Typical-06` | `US-261118.221254-TC-039` | `EX-09`, `RULE-04` | Feature analysis leaves the living PRD unchanged | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-039` |
| `US-261118.221254-TP-037` | `US-261118.221254-AC-Typical-01` | `US-261118.221254-TC-040` | `EX-01`, `RULE-01` | Pending intake records `prd_maturity`, `prd_source_kind`, and literal headings, actors, goals/metrics, and TBD inventory | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-040` |
| `US-261118.221254-TP-038` | `US-261118.221254-AC-Typical-01` | `US-261118.221254-TC-041` | `EX-01`, `RULE-01` | Import supports the stated source kinds and modes, writes the pending artifact, and reports output path, mode, and next command | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-041` |
| `US-261118.221254-TP-039` | `US-261118.221254-AC-Typical-06` | `US-261118.221254-TC-042` | `EX-09`, `RULE-11` | PRD-backed feature analysis preserves blocking questions in the materialized story | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-042` |
| `US-261118.221254-TP-040` | `US-261118.221254-AC-Typical-06` | `US-261118.221254-TC-043` | `EX-09`, `RULE-11` | Materialized stories trace relevant feature, clause, and fit IDs without copying unrelated PRD content | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-043` |
| `US-261118.221254-TP-041` | `US-261118.221254-AC-Typical-07` | `US-261118.221254-TC-044` | `EX-10`, `RULE-04` | `next_wave` reads current brownfield context, updates Waiting Room/wave state, and creates no story | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-044` |
| `US-261118.221254-TP-042` | `US-261118.221254-AC-Typical-07` | `US-261118.221254-TC-045` | `EX-10`, `RULE-05` | `reconcile_delta` classifies `UNCHANGED` / `ADDED` / `MODIFIED` / `RETIRED`, preserves `StoryIdAlias` and `CreatedAt`, updates the PRD, and creates no story | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-045` |
| `US-261118.221254-TP-043` | `US-261118.221254-AC-Typical-09` | `US-261118.221254-TC-046` | `EX-13`, `RULE-13`, `RULE-14` | Required method, Product Requirements command, and `SPEC_analyzeFeature` source files exist and cross-reference the method contract | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-046` |
| `US-261118.221254-TP-044` | `US-261118.221254-AC-Typical-09` | `US-261118.221254-TC-047` | `EX-13`, `RULE-13` | The PRD template exposes all required requirements-engineering sections | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-047` |
| `US-261118.221254-TP-045` | `US-261118.221254-AC-Typical-09` | `US-261118.221254-TC-048` | `EX-13`, `RULE-13` | The PRD template contains a working `## Usage Example` | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-048` |
| `US-261118.221254-TP-046` | `US-261118.221254-AC-Typical-09` | `US-261118.221254-TC-049` | `EX-13`, `RULE-13` | Flow, command catalog, guide, and changed EN/ZH surfaces reference the Product Requirements lifecycle with heading parity | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-049` |
| `US-261118.221254-TP-047` | `US-261118.221254-AC-Typical-09` | `US-261118.221254-TC-050` | `EX-13`, `RULE-13` | The implementation surface excludes deferred product paths and prohibited inline table `<br>` usage | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-050` |
| `US-261118.221254-TP-048` | `US-261118.221254-AC-Edge-01` | `US-261118.221254-TC-051` | `EX-06`, `RULE-02` | Rabbit input routes to feature/issue analysis, structured US input routes to `SPEC_importUserStory`, and Elephant ceremony is not forced | Edge | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-051` |
| `US-261118.221254-TP-049` | `US-261118.221254-AC-Edge-01` | `US-261118.221254-TC-052` | `EX-06`, `RULE-02`, `RULE-07` | Seed/draft elicitation uses five recursive modules, three-to-five ranked options, `DontCare` defaults, and blocking `DontKnow` Pink Questions | Edge | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-052` |
| `US-261118.221254-TP-050` | `US-261118.221254-AC-Edge-02` | `US-261118.221254-TC-053` | `EX-07`, `RULE-03` | Premature HOW hints are quarantined as non-binding inputs for architecture/detail work and never copied into story ACs | Edge | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-053` |
| `US-261118.221254-TP-051` | `US-261118.221254-AC-Edge-02` | `US-261118.221254-TC-054` | `EX-07`, `RULE-08` | Non-PRD update/review/detail flows continue to work without requiring a living PRD | Edge | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-054` |
| `US-261118.221254-TP-052` | `US-261118.221254-AC-Misuse-01` | `US-261118.221254-TC-055` | `CEX-01`, `RULE-07` | PRD intake and analysis halt `execution_mode: autonomousMode` and require `manualMode` | Misuse | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-055` |
| `US-261118.221254-TP-053` | `US-261118.221254-AC-Misuse-01` | `US-261118.221254-TC-056` | `CEX-01`, `RULE-07` | `analysis_mode: AUTONOMOUS` is explicit opt-in only and MUST NOT switch the story lifecycle to `autonomousMode` | Misuse | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-056` |
| `US-261118.221254-TP-054` | `US-261118.221254-AC-Fault-02` | `US-261118.221254-TC-057` | `CEX-04`, `RULE-09` | An existing but unreadable resolved living PRD root stops without partial writes or lane moves | Fault | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-057` |
| `US-261118.221254-TP-055` | `US-261118.221254-AC-Fault-03` | `US-261118.221254-TC-058` | `CEX-05`, `RULE-03`, `RULE-04` | Clause conservation below 100 percent blocks completion and asks the developer instead of inventing content | Fault | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-058` |
| `US-261128.162112-TP-056` | `US-261128.162112-AC-Typical-01` | `US-261128.162112-TC-059` | `EX-01`, `RULE-01` | PAM goals, negative stakeholders, adjacent systems, and Event/Non-Event/BUC/Brown Cow/PUC boundaries are recorded with source evidence | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-059` |
| `US-261128.162112-TP-057` | `US-261128.162112-AC-Typical-01` | `US-261128.162112-TC-060` | `EX-01`, `RULE-01` | All five probe families record evidence-backed results or explicit `not applicable` rationale | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-060` |
| `US-261128.162112-TP-058` | `US-261128.162112-AC-Typical-01` | `US-261128.162112-TC-061` | `EX-01`, `RULE-02` | All ten Quality Gateway checks plus `Originator`, `Sat/Dissat`, and `Conflicts` are recorded, with failures preserved | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-061` |
| `US-261128.162112-TP-059` | `US-261128.162112-AC-Typical-02` | `US-261128.162112-TC-062` | `EX-02`, `RULE-04` | Five named modules execute in order and each unresolved node presents three-to-five ranked closed-form options with consequences | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-062` |
| `US-261128.162112-TP-060` | `US-261128.162112-AC-Typical-02` | `US-261128.162112-TC-063` | `EX-06`, `RULE-04` | `DontCare` records a project default and provenance, while `DontKnow` creates a blocking Pink Question with an owner | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-063` |
| `US-261128.162112-TP-061` | `US-261128.162112-AC-Typical-02` | `US-261128.162112-TC-064` | `EX-02`, `RULE-05` | A checkpoint after each completed module freezes accepted preferences, default provenance, blockers, and downstream impact before later consumption | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-064` |
| `US-261128.162112-TP-062` | `US-261128.162112-AC-Typical-02` | `US-261128.162112-TC-065` | `RULE-06` | The six named hidden-assumption axes are mandatory, compatibility/operability remain supplemental, and every finding has an owner plus destination surface | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-065` |
| `US-261128.162112-TP-063` | `US-261128.162112-AC-Typical-03` | `US-261128.162112-TC-066` | `EX-03`, `RULE-07` | Functionality and Invariant Index rows contain stable IDs, intent, source evidence spans, domain terms, and workflow/state invariants | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-066` |
| `US-261128.162112-TP-064` | `US-261128.162112-AC-Typical-03` | `US-261128.162112-TC-067` | `EX-03`, `RULE-08` | Tail rules are atomic and traceable, and their dispositions conserve exactly 100% of source obligations | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-067` |
| `US-261128.162112-TP-065` | `US-261128.162112-AC-Typical-04` | `US-261128.162112-TC-068` | `EX-04`, `EX-10`, `RULE-12` | Command, method, template, catalog, EN/ZH guides, and local test name the same selected mechanisms within the approved source paths | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-068` |
| `US-261128.162112-TP-066` | `US-261128.162112-AC-Typical-04` | `US-261128.162112-TC-069` | `RULE-09` | Product `youWantR` obligations remain separate from non-binding candidate interface contracts | Typical | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-069` |
| `US-261128.162112-TP-067` | `US-261128.162112-AC-Edge-01` | `US-261128.162112-TC-070` | `EX-05`, `RULE-03` | Formality selection is evidence-based, Rabbit inputs break out to issue/feature analysis, and Horse/Elephant paths apply proportional depth | Edge | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-070` |
| `US-261128.162112-TP-068` | `US-261128.162112-AC-Edge-02` | `US-261128.162112-TC-071` | `EX-06`, `RULE-05` | Reopening a frozen preference records a new developer decision and every affected downstream module | Edge | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-071` |
| `US-261128.162112-TP-069` | `US-261128.162112-AC-Edge-03` | `US-261128.162112-TC-072` | `EX-07`, `RULE-07`, `RULE-10` | A selected feature extracts only relevant clauses, invariants, domain terms, and evidence spans | Edge | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-072` |
| `US-261128.162112-TP-070` | `US-261128.162112-AC-Edge-03` | `US-261128.162112-TC-073` | `EX-07`, `RULE-10` | Relevant UnitTesting, CLI/API SysTesting, and workflow UserTesting obligations survive the selected-feature handoff | Edge | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-073` |
| `US-261128.162112-TP-071` | `US-261128.162112-AC-Misuse-01` | `US-261128.162112-TC-074` | `EX-08`, `CEX-02`, `RULE-09` | Exact interface detail is quarantined as non-binding, missing detail is not invented, and observable product outcomes remain valid | Misuse | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-074` |
| `US-261128.162112-TP-072` | `US-261128.162112-AC-Misuse-02` | `US-261128.162112-TC-075` | `EX-09`, `CEX-04`, `RULE-06`, `RULE-11` | Misuse/Failure candidates require product evidence and correct SUT ownership, or are excluded/routed explicitly | Misuse | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-075` |
| `US-261128.162112-TP-073` | `US-261128.162112-AC-Fault-01` | `US-261128.162112-TC-076` | `CEX-01`, `RULE-02`, `RULE-04`, `RULE-06`, `RULE-08` | Unresolved Quality Gateway checks, tail dispositions, assumptions, or Pink Questions remain visible and prevent completion | Fault | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-076` |
| `US-261128.162112-TP-074` | `US-261128.162112-AC-Fault-02` | `US-261128.162112-TC-077` | `CEX-05`, `RULE-12` | Missing/contradictory required surfaces or prohibited paths produce a specific failing contract diagnostic | Fault | `UnitTesting` | `realSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-077` |
| `US-261129.212225-TP-075` | `US-261129.212225-AC-Typical-01` | `US-261129.212225-TC-078` | `EX-01`, `RULE-01`, `RULE-02` | Historical aggregate FEAT/EXP hierarchy obligation | Typical | `UnitTesting` | `mockSysRtm` | EXCLUDED | Superseded by TP-086..090; TC-078 retired before materialization |
| `US-261129.212225-TP-076` | `US-261129.212225-AC-Typical-01` | `US-261129.212225-TC-079` | `EX-01`, `EX-02`, `RULE-03`, `RULE-04` | Historical aggregate 5W1H obligation | Typical | `UnitTesting` | `mockSysRtm` | EXCLUDED | Superseded by TP-088..090; TC-079 retired before materialization |
| `US-261129.212225-TP-077` | `US-261129.212225-AC-Typical-02` | `US-261129.212225-TC-080` | `EX-01`, `EX-02`, `EX-03`, `RULE-02`, `RULE-04` | Historical aggregate register-schema obligation | Typical | `UnitTesting` | `mockSysRtm` | EXCLUDED | Superseded by TP-091..092; TC-080 retired before materialization |
| `US-261129.212225-TP-078` | `US-261129.212225-AC-Typical-02` | `US-261129.212225-TC-081` | `EX-03`, `RULE-06`, `RULE-08` | Historical aggregate source-conservation obligation | Typical | `UnitTesting` | `mockSysRtm` | EXCLUDED | Superseded by TP-093..094; TC-081 retired before materialization |
| `US-261129.212225-TP-079` | `US-261129.212225-AC-Typical-03` | `US-261129.212225-TC-082` | `EX-01`, `EX-04`, `RULE-05` | Historical aggregate FEAT-to-story handoff obligation | Typical | `UnitTesting` | `mockSysRtm` | EXCLUDED | Superseded by TP-095..097; TC-082 retired before materialization |
| `US-261129.212225-TP-080` | `US-261129.212225-AC-Typical-03` | `US-261129.212225-TC-083` | `CEX-03`, `RULE-05`, `RULE-06` | Historical aggregate handoff misuse/immutability obligation | Typical | `UnitTesting` | `mockSysRtm` | EXCLUDED | Superseded by TP-098..099; TC-083 retired before materialization |
| `US-261129.212225-TP-081` | `US-261129.212225-AC-Typical-04` | `US-261129.212225-TC-084` | `EX-03`, `EX-04`, `RULE-07` | Historical aggregate source-synchronization obligation | Typical | `UnitTesting` | `mockSysRtm` | EXCLUDED | Superseded by TP-100..102; TC-084 retired before materialization |
| `US-261129.212225-TP-082` | `US-261129.212225-AC-Typical-04` | `US-261129.212225-TC-085` | `CEX-01`, `RULE-07` | Historical aggregate CAP/CL and legacy-test obligation | Typical | `UnitTesting` | `mockSysRtm` | EXCLUDED | Superseded by TP-102 and TP-107..108; TC-085 retired before materialization |
| `US-261129.212225-TP-083` | `US-261129.212225-AC-Edge-01` | `US-261129.212225-TC-086` | `EX-02`, `EX-03`, `RULE-03`, `RULE-04`, `RULE-08` | Historical aggregate typed-obligation obligation | Edge | `UnitTesting` | `mockSysRtm` | EXCLUDED | Superseded by TP-103..106; TC-086 retired before materialization |
| `US-261129.212225-TP-084` | `US-261129.212225-AC-Misuse-01` | `US-261129.212225-TC-087` | `CEX-01`, `CEX-02`, `CEX-03`, `RULE-01`, `RULE-02`, `RULE-03`, `RULE-08` | Historical aggregate misuse obligation | Misuse | `UnitTesting` | `mockSysRtm` | EXCLUDED | Superseded by TP-108..111; TC-087 retired before materialization |
| `US-261129.212225-TP-085` | `US-261129.212225-AC-Fault-01` | `US-261129.212225-TC-088` | `CEX-01`, `CEX-02`, `CEX-03`, `RULE-06`, `RULE-07`, `RULE-08` | Historical aggregate fault obligation | Fault | `UnitTesting` | `mockSysRtm` | EXCLUDED | Superseded by TP-112..115; TC-088 retired before materialization |
| `US-261129.212225-TP-086` | `US-261129.212225-AC-Typical-01` | `US-261129.212225-TC-089` | `EX-01`, `RULE-01` | A total product feature is represented by one `PRD-FEAT-*` row with a stable identity | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-089` |
| `US-261129.212225-TP-087` | `US-261129.212225-AC-Typical-01` | `US-261129.212225-TC-090` | `EX-01`, `RULE-02` | Each `PRD-EXP-*` has exactly one owning FEAT and a FEAT may own many EXPs | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-090` |
| `US-261129.212225-TP-088` | `US-261129.212225-AC-Typical-01` | `US-261129.212225-TC-091` | `EX-01`, `EX-02`, `RULE-04` | The EXP contract exposes WHO, WHEN, WHERE, WHAT, WHY, and product-HOW fields | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-091` |
| `US-261129.212225-TP-089` | `US-261129.212225-AC-Typical-01` | `US-261129.212225-TC-092` | `EX-02`, `RULE-04` | An irrelevant 5W1H dimension is recorded as `N/A` with rationale instead of being silently omitted | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-092` |
| `US-261129.212225-TP-090` | `US-261129.212225-AC-Typical-01` | `US-261129.212225-TC-093` | `EX-02`, `RULE-03`, `RULE-04` | Product HOW is accepted only for an externally binding behavior or constraint; internal design is quarantined | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-093` |
| `US-261129.212225-TP-091` | `US-261129.212225-AC-Typical-02` | `US-261129.212225-TC-094` | `EX-01`, `RULE-01` | Feature records contain stable ID, feature, intent, shared context, evidence, wave, dependencies, state, and legacy aliases | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-094` |
| `US-261129.212225-TP-092` | `US-261129.212225-AC-Typical-02` | `US-261129.212225-TC-095` | `EX-01`, `EX-02`, `RULE-02`, `RULE-04` | Expectation records contain owner, type, relevant 5W1H, evidence, fit criterion, disposition, open reference, and legacy aliases | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-095` |
| `US-261129.212225-TP-093` | `US-261129.212225-AC-Typical-02` | `US-261129.212225-TC-096` | `EX-03`, `RULE-06` | The source ledger exposes its stable ID, evidence, one allowed disposition, required target/reference fields, and per-row count | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-096` |
| `US-261129.212225-TP-094` | `US-261129.212225-AC-Typical-02` | `US-261129.212225-TC-097` | `EX-03`, `RULE-06`, `RULE-08` | The source ledger conservation total equals the declared source total and every disposition-specific reference resolves | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-097` |
| `US-261129.212225-TP-095` | `US-261129.212225-AC-Typical-03` | `US-261129.212225-TC-098` | `EX-01`, `EX-04`, `RULE-05` | `SPEC_analyzeFeature` accepts one current FEAT and creates exactly one User Story | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-098` |
| `US-261129.212225-TP-096` | `US-261129.212225-AC-Typical-03` | `US-261129.212225-TC-099` | `EX-04`, `RULE-05`, `RULE-06` | The generated story traces only relevant EXPs, fit criteria, invariants, evidence spans, and verification obligations | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-099` |
| `US-261129.212225-TP-097` | `US-261129.212225-AC-Typical-03` | `US-261129.212225-TC-100` | `CEX-03`, `RULE-05` | Feature analysis leaves the living PRD byte-for-byte unchanged | Fault | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-100` |
| `US-261129.212225-TP-098` | `US-261129.212225-AC-Typical-03` | `US-261129.212225-TC-101` | `CEX-03`, `RULE-05` | An unknown or retired FEAT is rejected before story, ledger, lane, or living-PRD writes | Misuse | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-101` |
| `US-261129.212225-TP-099` | `US-261129.212225-AC-Typical-03` | `US-261129.212225-TC-102` | `CEX-03`, `RULE-06` | PRD content unrelated to the selected FEAT or its relevant EXPs is excluded from the story | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-102` |
| `US-261129.212225-TP-100` | `US-261129.212225-AC-Typical-04` | `US-261129.212225-TC-103` | `EX-03`, `EX-04`, `RULE-07` | Applicable command, method, template, flow, guide, and detail-verification sources use the same FEAT/EXP and 5W1H semantics | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-103` |
| `US-261129.212225-TP-101` | `US-261129.212225-AC-Typical-04` | `US-261129.212225-TC-104` | `EX-03`, `RULE-07` | English and Chinese flow and guide mirrors have matching FEAT/EXP heading structure and lifecycle references | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-104` |
| `US-261129.212225-TP-102` | `US-261129.212225-AC-Typical-04` | `US-261129.212225-TC-105` | `EX-03`, `RULE-07` | The local contract test contains assertions for every required authorized source surface | Typical | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-105` |
| `US-261129.212225-TP-103` | `US-261129.212225-AC-Edge-01` | `US-261129.212225-TC-106` | `EX-02`, `RULE-03` | Resolved quality, constraint, architecture-driver, and operational obligations are represented as their typed EXP variants | Edge | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-106` |
| `US-261129.212225-TP-104` | `US-261129.212225-AC-Edge-01` | `US-261129.212225-TC-107` | `EX-02`, `RULE-03` | Resolved boundary, exclusion, and interface obligations are represented as their typed EXP variants | Edge | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-107` |
| `US-261129.212225-TP-105` | `US-261129.212225-AC-Edge-01` | `US-261129.212225-TC-108` | `CEX-02`, `RULE-08` | An unresolved question remains a `PRD-ISSUE-*` or open decision and does not become an approved EXP | Edge | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-108` |
| `US-261129.212225-TP-106` | `US-261129.212225-AC-Edge-01` | `US-261129.212225-TC-109` | `EX-02`, `RULE-04`, `RULE-08` | An internal implementation idea remains a non-binding candidate and does not fill the EXP product-HOW field | Edge | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-109` |
| `US-261129.212225-TP-107` | `US-261129.212225-AC-Edge-01` | `US-261129.212225-TC-110` | `EX-03`, `RULE-07` | Legacy IDs are accepted only through the normalized mapping table and retain their original strings and lineage | Edge | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-110` |
| `US-261129.212225-TP-108` | `US-261129.212225-AC-Misuse-01` | `US-261129.212225-TC-111` | `CEX-01`, `RULE-07` | A proposal that presents CAP/CL as canonical is rejected | Misuse | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-111` |
| `US-261129.212225-TP-109` | `US-261129.212225-AC-Misuse-01` | `US-261129.212225-TC-112` | `CEX-01`, `RULE-01`, `RULE-02` | A proposal that adds `PRD-REQ-*` or `PRD-BEH-*` as competing product keys is rejected | Misuse | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-112` |
| `US-261129.212225-TP-110` | `US-261129.212225-AC-Misuse-01` | `US-261129.212225-TC-113` | `CEX-02`, `RULE-03`, `RULE-08` | A proposal that converts an unresolved question into an approved EXP is rejected | Misuse | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-113` |
| `US-261129.212225-TP-111` | `US-261129.212225-AC-Misuse-01` | `US-261129.212225-TC-114` | `CEX-03`, `RULE-05` | A proposal that creates one story per EXP or treats EXP as the story-selection unit is rejected | Misuse | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-114` |
| `US-261129.212225-TP-112` | `US-261129.212225-AC-Fault-01` | `US-261129.212225-TC-115` | `CEX-01`, `RULE-07` | A missing or contradictory required source surface fails with a diagnostic naming the surface | Fault | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-115` |
| `US-261129.212225-TP-113` | `US-261129.212225-AC-Fault-01` | `US-261129.212225-TC-116` | `CEX-02`, `RULE-06` | An unaccounted source obligation or broken conservation total fails with a diagnostic naming the source row | Fault | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-116` |
| `US-261129.212225-TP-114` | `US-261129.212225-AC-Fault-01` | `US-261129.212225-TC-117` | `CEX-03`, `RULE-07` | A legacy alias collision or silent rewrite fails and preserves the prior mapping | Fault | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-117` |
| `US-261129.212225-TP-115` | `US-261129.212225-AC-Fault-01` | `US-261129.212225-TC-118` | `CEX-01`, `RULE-07` | A failed required contract assertion blocks completion rather than being reported as success | Fault | `UnitTesting` | `mockSysRtm` | DESIGNED | `product_requirements_contract.sh#TC-118` |

### Discovery Gate Report

```text
Current refinement disposition counts: DESIGNED 19 / QUESTION 0 / EXCLUDED 0 / REFERRED 0 / GAP 0
Retained predecessor counts: DESIGNED 45 / QUESTION 0 / EXCLUDED 10 / REFERRED 0 / GAP 0
Active FEAT/EXP refinement counts: DESIGNED 30 / QUESTION 0 / EXCLUDED 11 / REFERRED 0 / GAP 0
Verification design routing: detail design only (UnitTesting)
discovery_status: PASS
test_design_status: retained TC-001..077 implemented; superseded TC-078..088 retired before materialization; active TC-089..118 implemented GREEN=30
skeleton_review_status: PASS for active FEAT/EXP slice
ready_for_implementation: yes after pre-code `SPEC_reviewImplTests`
Residual risk: source-text assertions prove contract presence, not LLM execution
Review evidence: active requirement review PASS; detail design PASS; 30/30 skeleton cardinality PASS; RED `passed=66 failed=28`; GREEN `passed=94 failed=0`
Next action: `SPEC_reviewProductCodes`, then post-code `SPEC_reviewImplTests`
```

## Submodule Verification Strategy

| Unit | SUT boundary | Fixture | Oracle | Primary TPs |
| --- | --- | --- | --- | --- |
| Method contract | `methodPrompts/` source files | Repository files | Canonical FEAT/EXP, 5W1H, expectation types, semantic ownership, formality, and SUT routing | TP-007, TP-056, TP-058, TP-066..067, TP-071..072, TP-086..090, TP-108..109 |
| Command contracts | `slashCommands/commands/Px-SpecFlow/` | Repository files | FEAT/EXP generation, source-ledger use, selected-FEAT handoff, obligation classification, and completion guards | TP-001, TP-005, TP-013, TP-015..023, TP-025..042, TP-046..055, TP-057, TP-059..062, TP-068..070, TP-073, TP-095..099, TP-103..106, TP-110..111, TP-114 |
| Template | `slashCommands/templates/README_ProductRequirementsTemplate.md` | Repository file | Feature, Expectation, source-obligation, legacy-identity, and Usage Example contracts | TP-044..045, TP-063..064, TP-091..094, TP-107 |
| Cross-artifact synchronization | Command, method, template, EN/ZH flow and guides, detail verification, and contract test | Repository files | Identical FEAT/EXP vocabulary and exact required-source coverage | TP-043, TP-065, TP-100..101 |
| Local test contract | `slashCommands/tests/product_requirements_contract.sh` | Its own source plus repository files | Allowed path, no-network, non-mutating self-check, and FEAT/EXP/alias drift diagnostics | TP-008, TP-074, TP-102, TP-112..113, TP-115 |

Supporting surfaces do not claim ownership. For the refinement TPs:

| TP | Primary unit | Supporting surfaces |
| --- | --- | --- |
| `TP-056` | Method contract | Command and template |
| `TP-057` | Command contracts | Template and contract test |
| `TP-058` | Method contract | Command, template, and guides |
| `TP-059` | Command contracts | Method, template, and guides |
| `TP-060` | Command contracts | Method, template, and `projectContext.md` |
| `TP-061` | Command contracts | Template and analyzed Chat History |
| `TP-062` | Command contracts | Method and template |
| `TP-063` | Template | Command and method |
| `TP-064` | Template | Command, method, and contract test |
| `TP-065` | Cross-artifact synchronization | All listed source and guide surfaces |
| `TP-066` | Method contract | Command and template |
| `TP-067` | Method contract | Command and guides |
| `TP-068` | Command contracts | Template and analyzed Chat History |
| `TP-069` | Command contracts | Template and method |
| `TP-070` | Command contracts | Method and downstream story/design surfaces |
| `TP-071` | Method contract | Command and template |
| `TP-072` | Method contract | Command and `projectContext.md` |
| `TP-073` | Command contracts | Template and contract test |
| `TP-074` | Local test contract | All required source surfaces inspected by the test |
| `TP-086` | Method contract | Command and template |
| `TP-087` | Method contract | Command and template |
| `TP-088` | Method contract | Command and template |
| `TP-089` | Method contract | Command and template |
| `TP-090` | Method contract | Command, template, and candidate-solution section |
| `TP-091` | Template | Command and method |
| `TP-092` | Template | Command and method |
| `TP-093` | Template | Command and contract test |
| `TP-094` | Template | Command, contract test, and source archive |
| `TP-095` | Command contracts | Method and story ledger |
| `TP-096` | Command contracts | Living PRD and downstream story |
| `TP-097` | Command contracts | Living PRD archive |
| `TP-098` | Command contracts | Story ledger and living PRD |
| `TP-099` | Command contracts | Living PRD and story |
| `TP-100` | Cross-artifact synchronization | All authorized command, method, template, flow, guide, and verification surfaces |
| `TP-101` | Cross-artifact synchronization | EN/ZH flow and guide mirrors |
| `TP-102` | Local test contract | All authorized source surfaces |
| `TP-103` | Command contracts | Method and template type vocabulary |
| `TP-104` | Command contracts | Method and template type vocabulary |
| `TP-105` | Command contracts | Open Issues and checked-in decision state |
| `TP-106` | Command contracts | Candidate Solution section |
| `TP-107` | Template | Living PRD legacy mapping and source archive |
| `TP-108` | Method contract | Command, template, and contract test |
| `TP-109` | Method contract | Command, template, and contract test |
| `TP-110` | Command contracts | Open Issues and story generation |
| `TP-111` | Command contracts | Story ledger and living PRD |
| `TP-112` | Local test contract | All required source surfaces |
| `TP-113` | Local test contract | Source-obligation ledger and source archive |
| `TP-114` | Command contracts | Legacy mapping table and source archive |
| `TP-115` | Local test contract | All required source surfaces |

## Test Approach Design

| Approach Area | Decision | Why This Fits | Review Signal |
| --- | --- | --- | --- |
| SUT declaration | Markdown/source contract surface | The implemented product is prompt/source text | Test overview names the SUT |
| Fixture data | Existing repository source files | The deliverable is the source itself | No generated product state |
| Mocking | None | No runtime dependency is under test | No network or product process |
| Assertions | File existence plus literal contract markers | Proves required prompt content is present | Each TC has focused assertions |
| Execution | POSIX shell, `set -eu`, read-only repository access | Dependency-free and portable | Exit `0` only after all checks |
| New-slice test scope | `mockSysRtm` | No runtime or external peer is required | New TPs remain source-contract tests |

## Lightweight Evidence Handoff

| Verification Area | AC Scope | Evidence Owner | Evidence Location | Status |
| --- | --- | --- | --- | --- |
| Source contract | 11 current-story ACs / 19 TPs / 19 TCs | Local contract test | `slashCommands/tests/product_requirements_contract.sh` | GREEN: all 19 refinement TCs pass; full suite 64/64 |
| Baseline contract | 15 predecessor ACs / 45 active TPs | Local contract test | `slashCommands/tests/product_requirements_contract.sh` | GREEN: 45 passed, 0 failed; retained without regression |
| Review | story/ledger/design/TC consistency | SpecCoding reviews | `.catdd/spec/doingUS/` | Requirement, detail, skeleton, product-code, and post-code test reviews all `PASS` |
| Active FEAT/EXP contract | 7 current-story ACs / 30 atomic TPs / 30 TCs | Local contract test | `slashCommands/tests/product_requirements_contract.sh` | GREEN=30; full suite 94/94 |

## Risks and Deferred Coverage

| Risk / Deferred Area | Reason | Owner / Trigger | Required Evidence Before Close |
| --- | --- | --- | --- |
| LLM execution behavior | Prompt source may be interpreted differently by a CodeAgent | Future SysTesting story | Runtime transcript or fixture-driven execution |
| Installer and adapter propagation | Explicitly outside this story | Future installation story | Generated adapters and install tests |
| Product project-root PRD files | Target-project runtime artifacts, not source-repository implementation | Future target-project use | Target-project integration evidence |
| Project context and installed mirrors still mention CAP/CL | Explicitly outside the developer-approved source boundary and recorded as `US-261129.212225-REQ-ADV-02` | Future consumer-reconciliation story | No claim of repository-wide or installed-product migration |
| Guide and verification surfaces can be omitted from the source synchronization | Multiple English/Chinese and test-design files participate in the contract | `SPEC_reviewDetailDesign` and TP-100..102 | Exact path and marker coverage in TC-103..105 |
| Existing populated external PRDs retain legacy identities | Automatic migration is deferred | Future migration story | Explicit alias mapping and no silent rewrite |
| Source-text quality checks can overfit marker presence | The local contract cannot fully judge semantic PRD quality | Detail-design review and future runtime evidence | Atomic TP oracles plus explicit residual-risk disclosure |

## Open Questions

- None.
