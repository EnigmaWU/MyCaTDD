# PRD with LLMs vs. CaTDD: Width & Depth Synthesis, Architectural Blueprint & Command Naming Taxonomy

A holistic synthesis across **9 recent academic papers** (2025–2026) and **2 landmark practitioner critiques** (Thoughtworks & Marmelab) on using Large Language Models and CodeAgents with Product Requirements Documents (PRDs), designed to establish the theoretical and operational foundation for **how CaTDD (`Px-SpecFlow`) should support PRDs** before committing to concrete `SPEC_*` command names or schemas.

Companion Paper-Level Studies in `refDocs/papers/`:

- [PRDBench (2510.24358v3) & Zero2Repo (2609.38269v3) vs. CaTDD](2510.24358v3_PRDBench_vs_CaTDD.md)
- [SeGa (2604.23509v3), Spec-Driven PBT (2611.15920v1) & AttackTrees (2610.03820v1) vs. CaTDD](2604.23509v3_SeGa_vs_CaTDD.md)
- [Scalable Interactive Oversight (2602.04210v2), HiddenLens (2610.29996v1) & SWE-Clar (2610.31854v1) vs. CaTDD](2602.04210v2_InteractivePRD_vs_CaTDD.md)
- [FeatureLoop (2610.35488v2) & Practitioner SDD Critiques vs. CaTDD](2610.35488v2_FeatureLoop_vs_CaTDD.md)
- Foundation Governance Models: [SGRM (2607.16680) vs. CaTDD](2607.16680_vs_CaTDD.md) and [EPIC (2610.07534) vs. CaTDD](2610.07534_vs_CaTDD.md)
- Companion Book Study: [Mastering the Requirements Process / Volere (3e) vs. CaTDD](../books/Mastering-the-Requirements-Process-3e_vs_CaTDD.md)

---

## 1. Executive Summary: Why a PRD Is NOT Just a "Big Feature"

In `Px-SpecFlow` today, pre-story intake handles three narrow shapes:
1. `SPEC_importIssue -> SPEC_analyzeIssue`: $1 \to 1$ repair story (observed vs. expected defect).
2. `SPEC_importFeature -> SPEC_analyzeFeature`: $1 \to 1$ capability story (single feature idea).
3. `SPEC_importUserStory`: $1 \to N$ verbatim queue of *already-formalized* `US-*` / `AC-*` items.

A natural first intuition is to clone `SPEC_importFeature` / `SPEC_analyzeFeature` into `SPEC_importDraftPRD` / `SPEC_analyzeDraftPRD` that reads a draft PRD and writes $N$ `todoUS/*-UserStory.md` files. **The research literature and practitioner field reports prove that a naive $1\text{ PRD} \to N\text{ upfront } \texttt{todoUS}$ clone fails for five empirical reasons:**

| Empirical Failure Mode | Research & Field Evidence | Consequence of Naive PRD Cloning |
| --- | --- | --- |
| **1. Tail-Rule Evaporation ("90–99% Near-Miss")** | **Zero2Repo (`2609.38269v3`)**: 78.5% of failed runs pass $\ge 90\%$ of tests; 67–100% of top-agent failures come from dropping a single low-frequency rule in the PRD. | Summarizing prose PRDs into user stories silently drops rare boundary, bypass, and exception clauses. |
| **2. Raw-PRD & Whole-PRD Context Poisoning** | **SeGa (`2604.23509v3`, ISSTA 2026)**: Enterprise PRDs reach 13K–115K tokens; using raw PRDs drops F1 from 0.75 to 0.32, and passing *all* functionalities without focal scoping collapses precision. | Downstream stories must consume a normalized **Functionality & Invariant Index**, never raw 100K-token PRD prose. |
| **3. Open-Ended Chat Fatigue & Unstated NFRs** | **Scalable Oversight (`2602.04210v2`)**: Vanilla chat degrades alignment (`0.464 -> 0.359`); **HiddenLens (`2610.29996v1`)**: Each requirement hides 2.71 unstated NFR assumptions in $W(R) \setminus E(R)$. | Flat `BRAINSTORM` questions miss unstated NFRs and exhaust humans unless structured as a recursive option tree. |
| **4. Upfront "Markdown Madness" & Stale Backlog** | **FeatureLoop (`2610.35488v2`)**: Full upfront execution scores 40.3% vs. 64.1% progressive DAG waves; **Böckeler & Zaninotto**: Dumping 8–20 spec files creates Waterfall review overload and brownfield duplication. | Generating 20 `todoUS/*.md` files upfront creates unreviewable Markdown slop that goes stale before Wave 1 finishes. |
| **5. Mid-Project PRD Evolution & Shared-State Drift** | **FeatureLoop (`2610.35488v2`)**: 85/147 requirement groups introduce evolving info; 32.4% of hard failures are shared-state drift; 75.3% of failed runs only test internal helpers. | Static one-shot "Draft PRD" import breaks on `PRD v1 -> v2` updates, shared state, and unwired public entrypoints. |

---

## 2. Placing PRD Precisely Inside CaTDD's Canonical Model (`SPEC = youWantR + iWhyD + aiHowC`)

In [README_UbiLang.md](../../README_UbiLang.md), CaTDD defines:

```text
SPEC = youWantR + iWhyD + aiHowC
```

Where does a **PRD** belong?

- **A PRD is NOT `SPEC`**. Calling a PRD a "ProductSpec" blurs CaTDD's core distinction: a PRD does not contain verified architectural rationale (`iWhyD`) or comment-alive executable verification and code (`aiHowC`).
- **A PRD is a Macro `youWantR` Corpus Coupled with Candidate `iWhyD` Drivers**:
  1. **Macro `youWantR` obligations**: Business objectives, user personas/actors, functional capabilities, cross-story product-workflow invariants (`Spec-Driven PBT`), business rules, and low-frequency edge/error clauses (`Zero2Repo`).
  2. **Candidate `iWhyD` drivers (to be routed, NOT solved inside `todoUS`)**: Domain terminology candidates for `README_UbiLang.md`, public CLI/API/UI contract obligations for `README_UsageDesign.md` (`PRDBench` / `Zero2Repo` fixed-interface requirement), shared-state hotspots for `README_ArchDesign.md` / `README_StateDesign.md` (`FeatureLoop`), and 6-axis NFR / trust-boundary obligations (`HiddenLens` + `AttackTrees`) for `README_Security/Perf/Error/Resource/CompatDesign.md`.
  3. **Persistent Multi-Wave `metaspec` Control Ledger**: Unlike a single-shot `Issue` or `Feature` that becomes inert history in `analyzedNews/` after emitting one `todoUS`, an analyzed PRD acts as an **active multi-wave Requirement DAG parent** across Waves $1..K$ and `PRD v1 -> v2` revisions!

---

## 3. The WIDTH Axis: Five Real-World PRD Entry & Lifecycle Scenarios

A complete "CaTDD Support PRD" design must cover the full **Width** of how PRDs actually enter and evolve in software projects:

| Scenario ID | Starting Input | Real-World Trigger | Required CaTDD Behavior |
| --- | --- | --- | --- |
| **W1: Seed / Rough Brief** | 1-paragraph product idea, pitch note, or rough client commission (`SWE-Clar`, `2602.04210`) | Greenfield kickoff or major new subsystem idea where no full PRD exists yet | Right-size check first: if single capability, route to `SPEC_importFeature`; if multi-capability, capture brief and use 5-module recursive decision-tree `BRAINSTORM` to elicit missing scope. |
| **W2: Draft or Baseline PRD** | 5–100K-token `.md`, converted `.pdf`/`.docx`, tables, flowcharts, `TBD` notes (`SeGa`, `PRDBench`) | PM, customer, or architect delivers a multi-feature PRD | Subagent-friendly lossless intake (`import_mode: auto`), multimodal table/diagram normalization, 100% Clause & Invariant extraction, DAG construction, and **Wave-1-only** `todoUS` materialization. |
| **W3: Next-Wave Materialization** | Already-analyzed PRD in `analyzedNews/` with `planned` Wave $2..K$ nodes (`FeatureLoop`) | Wave 1 (`Walking Skeleton`) stories are closed in `doneUS/`; team is ready for Wave 2 | Re-read actual brownfield state (`projectContext.md` + `README*` updated by Wave 1) and materialize Wave 2 `todoUS/*-UserStory.md` slices Just-in-Time without stale assumptions. |
| **W4: Evolving PRD Revision (`v1 -> v2`)** | Updated PRD version or change request amending an analyzed PRD (`FeatureLoop`, `DRILS`) | Stakeholder changes rules, adds scope, or retires a capability mid-project | Diff `PRD v2` against `PRD v1` Clause Ledger & DAG; classify clauses (`UNCHANGED`, `ADDED`, `MODIFIED`, `RETIRED`); protect existing `StoryIdAlias` in `doneUS`/`doingUS`/`todoUS` and emit only delta stories or `REVISE` flags. |
| **W5: Already-Structured US/AC Doc** | Formalized `US-*` / `AC-*` table or module `README_UserStory.md` | Existing structured backlog | Guardrail redirect: do **not** re-run PRD decomposition; route directly to `SPEC_importUserStory`. |

---

## 4. The DEPTH Axis: Seven Research-Grounded Mechanisms Inside PRD Analysis

To prevent every failure mode identified across the 9 papers and 2 practitioner critiques, CaTDD's PRD analysis pipeline needs **two levels of depth** (Document-Wide Macro Depth $\to$ Wave-Scoped Story Depth):

```mermaid
flowchart TB
    Raw["Raw PRD / Brief (.md, PDF->MD, DOCX->MD)"] --> Intake["Step 0: Lossless Intake & Right-Size Check"]
    Intake --> Pending[".catdd/metaspec/pendingNews/*-PRD.md"]

    subgraph Macro["Phase A: Document-Wide Macro Analysis (Saved in analyzedNews/*-PRD.md)"]
        Tree["A1. 5-Module Recursive Decision-Tree BRAINSTORM (2602.04210 + SWE-Clar)"]
        Clause["A2. Atomic PRD Clause & Tail-Rule Ledger — 100% Conservation (Zero2Repo)"]
        SemKB["A3. Functionality Entries & Cross-Story Workflow Invariants (SeGa + Spec-Driven PBT)"]
        Hidden["A4. AST Smells E(R) + 6-Axis Hidden NFR Assumptions W(R)\\E(R) + Misuse Zones (HiddenLens + 2610.03820)"]
        Brown["A5. Brownfield Surface Alignment: REUSE / EXTEND / NEW + Shared-State Hotspots (Böckeler + FeatureLoop)"]
        DAG["A6. Requirement Group Dependency DAG (Q1 ⊂ Q2 ⊂ ... ⊂ QK) & Anti-Faux-Agile Filter"]
        Tree --> Clause --> SemKB --> Hidden --> Brown --> DAG
    end

    Pending --> Tree
    DAG --> Analyzed[".catdd/metaspec/analyzedNews/*-PRD.md (PRD Ledger + DAG + Chat History)"]

    subgraph Micro["Phase B: Wave-Gated Story Materialization (Default = Wave 1 / MVP Only)"]
        Wave1["Materialize Wave 1 Slices Only -> todoUS/*-UserStory.md"]
        Defer["Keep Wave 2..K as Planned DAG Slices (Zero Markdown Madness)"]
        EntryGate["Enforce Public-Entrypoint SysTesting/UserTesting in Completion Conditions (Fixes 75.3% Helper Gap)"]
        Ledger["Register Wave 1 US + StoryIdAlias + DAG Dependencies in README_UserStories.md"]
        Wave1 --> EntryGate --> Ledger
    end

    DAG --> Wave1
    DAG --> Defer
    Defer -. "After Wave 1 closes in doneUS/" .-> Wave1
```

### Summary of the 7 Depth Guardrails

1. **Right-Sizing & Anti-Bureaucracy Gate** (*Böckeler*): If the input has $\le 1$ functional area and $\le 5$ scenarios, halt PRD ceremony and route to `SPEC_analyzeFeature` or `SPEC_analyzeIssue`.
2. **5-Module Recursive Decision-Tree `BRAINSTORM`** (*Scalable Interactive Oversight* `2602.04210` + *SWE-Clar* `2610.31854`): Ask closed-form 3–5 option questions (`+ Delegate to projectContext default [DontCare]` / `+ Block as Pink Question [DontKnow]`) across *Objectives/Actors*, *Capabilities/Boundaries*, *Rules/Data*, *6-Axis NFRs*, and *Wave Topology*, persisting propagated decisions in `## Chat History`.
3. **100% PRD Clause & Tail-Rule Conservation Ledger** (*Zero2Repo* `2609.38269`): Enumerate every explicit PRD obligation (`PRD-CL-01..M`, especially low-frequency bypasses, limits, and error distinctions). Every clause **MUST** resolve to `MATERIALIZED(US-...)`, `PLANNED(WAVE-k)`, `ARCH_DRIVER(README_...)`, or `EXCLUDED(approved)` — zero silent summarization loss.
4. **Functionality KB & Cross-Story Semantic Invariants** (*SeGa* `2604.23509` + *Spec-Driven PBT* `2611.15920`): Extract PRD-level workflow/lifecycle invariants *before* code inspection and link only relevant Functionality Entries + Invariants to each slice so downstream coding agents never drown in unrelated PRD sections.
5. **Dual Scan: Surface Smells $E(R)$ + Unstated Hidden Assumptions $W(R) \setminus E(R)$ + Grounded Misuse/Failure Candidates** (*HiddenLens* `2610.29996` + *AttackTrees* `2610.03820`): Surface unstated assumptions across *Performance, Security, Scalability, Usability, Reliability, Domain* and map them to required `README_*Design.md` surfaces and `projectContext.md` conventions.
6. **Brownfield `REUSE / EXTEND / NEW` & Shared-State Hotspot Map** (*Böckeler* + *FeatureLoop* `2610.35488`): Inspect existing repo docs/surfaces to prevent duplicate class invention and route shared-state hotspots (32.4% of hard failures) to `SPEC_takeArchDesign` / `README_StateDesign.md` in Wave 1.
7. **Wave-Gated Materialization + Public-Entrypoint Verification Condition** (*FeatureLoop* + *Zaninotto*):
   - Ban "Faux Agile" technical plumbing stories and ban implementation code inside requirement specs.
   - Default `wave_scope = wave_1` (Walking Skeleton / MVP) so `todoUS/` receives 1–4 high-clarity stories instead of 20 stale Markdown files.
   - Require every user-facing slice to declare public-entrypoint `SysTesting` / `UserTesting` obligations in `## Story Completion Conditions (EPIC E3.4)` to close the 75.3% helper-only verification gap.

---

## 5. Principled Naming & Command Topology Analysis

Now that we understand the full **Width** (W1–W5) and **Depth** (A1–A6 + Wave Materialization), we can evaluate why the initial intuitive names (`SPEC_importDraftPRD` / `SPEC_analyzeDraftPRD`) were slightly skewed — and compare the cleanest architectural options for `Px-SpecFlow`.

### 5.1 Three Naming Insights from CaTDD's Ubiquitous Language

1. **Drop `Draft` from the Command Name (Keep `prd_maturity` as an Input Field)**:
   - In `Px-SpecFlow`, command nouns name the **artifact class** (`Issue`, `Feature`, `UserStory`, `ArchDesign`, `DetailDesign`), never its temporary draft quality (`SPEC_importIssue`, not `SPEC_importDraftIssue`).
   - Putting `Draft` in `SPEC_importDraftPRD` makes Scenarios **W1** (seed brief), **W2** (approved baseline PRD v1.0), and **W4** (PRD v2.0 revision) sound out-of-scope! Modeling `prd_maturity: seed | draft | baseline | revision` as an input parameter lets one canonical noun cover W1–W4 cleanly.
2. **Prefer `PRD` over `ProductSpec` or `ProductRequireDocument`**:
   - **Avoid `ProductSpec`**: In [README_UbiLang.md](../../README_UbiLang.md), `SPEC` is a sacred top-level equation (`SPEC = youWantR + iWhyD + aiHowC`). Calling a requirements-only input `ProductSpec` violates `EPIC I2.1` (Ubiquitous Language consistency) by conflating `R` with `SPEC`.
   - **Avoid `ProductRequireDocument`**: Grammatically truncated (`Require` vs. `Requirements`), 35+ characters long, and asymmetrical if paired with `PrdDraft`.
   - **Why `PRD` wins**: `PRD` (*Product Requirements Document*) is universally understood, matches `CaTDD` acronym casing in `SPEC_patchOriginalCaTDD` (i.e., `SPEC_importPRD`, `SPEC_analyzePRD`; Codex skill adapters automatically become `spec-import-prd`, `spec-analyze-prd`), and places the artifact squarely in `R` (`youWantR`).
3. **Decide How Wave $2..K$ Materialization & `PRD v1 -> v2` Evolution Are Exposed (2 Commands vs. 3 Commands)**:

### 5.2 Command Topology Matrix

| Option | Command Set | How W1–W4 Work | Pros | Cons |
| --- | --- | --- | --- | --- |
| **Option 1 (Recommended): Symmetric 2-Command Pair with Wave/Delta Modes** | `SPEC_importPRD` + `SPEC_analyzePRD` | • `SPEC_importPRD` imports W1/W2/W4 raw/multimodal PRD into `pendingNews/*-PRD.md` (`import_mode: auto -> subagent`). • `SPEC_analyzePRD` supports `prd_operation: decompose` (initial DAG + Wave 1 `todoUS`), `next_wave` (W3: materialize Wave $k$ from `analyzedNews/*-PRD.md`), and `reconcile_delta` (W4: `PRD v1 -> v2` diff against existing `PRD` & `README_UserStories.md`). | **100% symmetric** with `SPEC_importIssue`/`SPEC_analyzeIssue` and `SPEC_importFeature`/`SPEC_analyzeFeature`; minimal command count; easy mental model in `Px-SpecFlow` Part 1. | `SPEC_analyzePRD` carries 3 sub-operations (`decompose`, `next_wave`, `reconcile_delta`), so its input contract must branch cleanly. |
| **Option 2: Explicit 3-Command Multi-Wave Lifecycle** | `SPEC_importPRD` + `SPEC_analyzePRD` + `SPEC_slicePRD` (or `SPEC_materializePRDWave`) | • `SPEC_importPRD`: raw intake to `pendingNews/*-PRD.md`. • `SPEC_analyzePRD`: macro clarification, Clause/Invariant/Hidden-Assumption KB, Requirement DAG, and `v1 -> v2` delta reconciliation in `analyzedNews/*-PRD.md`. • `SPEC_slicePRD`: materializes selected wave/slices from the analyzed PRD DAG into `todoUS/*-UserStory.md`. | Strict single-responsibility separation between **Macro PRD Analysis/Evolution** and **Wave-by-Wave Story Slicing**; never overloads `analyze`. | Adds a 3rd pre-story command and an extra hop before Wave 1 `todoUS` exists (unless `SPEC_analyzePRD` can optionally emit Wave 1 directly). |
| **Option 3: Full-Words Naming Variant** | `SPEC_importProductRequirements` + `SPEC_analyzeProductRequirements` | Same mechanics as Option 1, spelling out `ProductRequirements` instead of `PRD` so BRDs/SRSs/RFPs read naturally under the same name. | Explicitly encompasses PRD, BRD, SRS, and RFP documents without acronym ambiguity. | Longer slash commands (`/SPEC_analyzeProductRequirements`) than `/SPEC_analyzePRD`. |

---

## 6. Locked Developer Decisions (`2026-11-18`)

All design checkpoints were aligned with the developer and registered as `US-specDeveloper-supportProductRequirementsInSpecFlow` (`US-261118.221254`) in [README_UserStories.md](../../README_UserStories.md) and [.catdd/spec/todoUS/20261118-prd-specflow-support-UserStory.md](../../.catdd/spec/todoUS/20261118-prd-specflow-support-UserStory.md):

1. **Living Macro `youWantR` Surface (`SPEC = youWantR + iWhyD + aiHowC`)**: Because `.catdd/metaspec` stores temporal progress (`metaspec`), the living Product Requirements model lives in project-root **`README_ProductRequirements.md`** (seeded from `slashCommands/templates/README_ProductRequirementsTemplate.md`), conditionally required when PRD workflows are used and realized/supported by slice-level stories in [README_UserStories.md](../../README_UserStories.md); raw intake snapshots + `## Chat History` remain archived in `<metaspec_root>/analyzedNews/*-ProductRequire.md`.
2. **Canonical 2-Command Symmetric Pair**: **`SPEC_importProductRequire`** + **`SPEC_analyzeProductRequire`** (compact verb+object stem matching `SPEC_takeArchDesign` / `SPEC_takeDetailDesign`).
3. **Full Lifecycle Operations**: `SPEC_analyzeProductRequire` supports all three operations: **`decompose`** (initial `README_ProductRequirements.md` + Wave 1 `todoUS` + `Waiting Room` Waves `2..K`), **`next_wave`** (Just-in-Time Wave `2..K` materialization from `Waiting Room`), and **`reconcile_delta`** (`PRD v1 -> v2` diff preserving existing `StoryIdAlias` / `CreatedAt` mappings).
