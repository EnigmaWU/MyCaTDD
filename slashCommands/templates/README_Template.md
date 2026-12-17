# {{ProjectName}}

{{ProjectName}} is {{one-sentence project or module positioning}}.

This is the SpecCoding template for project-root `README.md`. Create or update it from `SPEC_takeDetailDesign` when a story needs shared project or module overview, ownership, public behavior, or links to deeper SPEC docs.

- **When**: Create or update via `SPEC_takeDetailDesign` when a story changes shared project or module positioning, ownership, public behavior, or the active set of SPEC docs.
- **Where**: Place as committed team-shared `SPEC` at project-root `README.md` or `<module-or-submodule>/README.md` (never under `.catdd/metaspec/`).
- **Why**: Owns `WHAT` the project/module is, `WHY` it exists, and the compact file-level SPEC router (`HOW/WHO/WHEN/WHERE` runbooks live in `README_UserGuide.md`; view-packet routing lives in `README_ArchDesign.md`).

## What

{{Describe the project or module capability in user-visible terms.}}

Key surfaces:

- {{Public behavior or API surface 1}}
- {{Public behavior or API surface 2}}
- {{Important limitation or non-goal}}

## Why

{{Explain the user or engineering value this project/module provides.}}

## Ownership

| Area | Owner | Notes |
| --- | --- | --- |
| {{Area}} | {{Owner}} | {{Decision or responsibility}} |

## SPEC Docs

| File | Purpose | Primary Readers & Questions Answered |
| --- | --- | --- |
| [README_ArchDesign](README_ArchDesign.md) | Architecture design, view selection, module boundaries, dependencies, data flow, and key decisions. | Architects, Developers, Operators — Which views explain system boundaries, quanta, runtime placement, and trade-offs? |
| [README_UserStories](README_UserStories.md) | Project or module-scoped user stories and trace links. | Product Owners, Developers, QA — What stories and acceptance criteria are active, planned, or done? |
| [README_UserGuide](README_UserGuide.md) | User-facing or developer-facing usage guidance. | Users, New Contributors, Operators — How, when, where, and by whom is this project/module installed, run, and operated? |
| [README_DetailDesign](README_DetailDesign.md) | Detailed design, acceptance criteria, interfaces, state, and behavior decisions. | Developers, Reviewers — What are the exact APIs, schemas, data structures, and module-level behaviors? |
| [README_CompatDesign](README_CompatDesign.md) | Compatibility matrix, supported versions, platforms, protocols, formats, toolchains, and integration boundaries. | Integrators, Release Maintainers, Operators — Which platforms, versions, protocols, and toolchains are supported? |
| [README_VerifyDesign](README_VerifyDesign.md) | Verification design, CaTDD category coverage, US/AC/TC traceability, and test strategy. | QA Engineers, Developers, Reviewers — How are requirements verified across test levels, scopes, and CaTDD categories? |

## Current Scope

- In scope: {{Scope item}}
- Out of scope: {{Non-goal}}
- Open question: {{Question}}

## Usage Example

Run from the repository root to instantiate this overview template into a temporary file:

```bash
TMP_DOC="$(mktemp -d)/README.md"
cp slashCommands/templates/README_Template.md "$TMP_DOC"
sed -n '1,80p' "$TMP_DOC"
```

Expected result: the temporary file shows the project overview README structure and placeholders to replace.

## Maintenance Rule

Keep this file focused on WHAT the project/module is, WHY it exists, ownership, public behavior, and compact file-level SPEC doc links and reader routing. Keep detailed view packets and architecture roadmaps inside `README_ArchDesign.md`, and keep step-by-step HOW/WHO/WHEN/WHERE runbooks inside `README_UserGuide.md`.
