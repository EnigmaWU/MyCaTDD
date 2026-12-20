# Issue: install USER-facing `CaTDD_UbiLang.md` using the refined UbiLang template

Imported via `SPEC_importIssue` on 2026-12-20.

- Import mode: `inline`
- Execution mode: `manualMode`
- Resolved `metaspec_root`: `.catdd/spec`
- Dependency: **must be analyzed and implemented only after issue B is analyzed, implemented, and closed**

## Dependency

Depends on issue B:

- `.catdd/spec/analyzedNews/20261220-refine-ubilang-template-from-refdocs-Issue.md`
- B status at dependency refresh: analyzed, not yet closed — A remains deferred until B closes.

Issue B refines `README_UbiLangTemplate.md`. A consumes that refined template to update the existing USER-facing CaTDD vocabulary, so A is ordered after B rather than worked in parallel.

## Source

Developer request (verbatim):

> so, two things now: A) install CaTDD_UbiLang.md for USER accurately use and understanding CaTDD; B) update our README_UbiLangTemplate.md from candidates in refDocs, right ?

Sequencing clarification (verbatim):

> [$spec-import-issue](/Users/enigmawu/.agents/skills/spec-import-issue/SKILL.md)  import B first, then after B analyzed&closed, import A second, that we use new README_UbiLangTempalte.md to update existing README_UbiLangUSER.md for later installion, do you know what I mean?

Follow-up instruction (verbatim):

> you may import A either, just note it depend on issue B, right?

## Classification

- Type: `refactor` (documentation refinement and installation packaging).
- Area: USER-facing CaTDD vocabulary, `README_UbiLangUSER.md`, `CaTDD_UbiLang.md`, and CaTDD installation/distribution surfaces.
- Scope: A only — update the existing USER vocabulary using the refined template from B, then prepare/install it as `CaTDD_UbiLang.md`.

## Observed Behavior

- `README_UbiLangUSER.md` exists at the repository root and is the existing canonical USER-view vocabulary for using CaTDD on a project.
- `README_UbiLangDEV.md` is its separate companion for evolving CaTDD itself.
- `README_UbiLangTemplate.md` is the project-domain vocabulary template seeded into target projects; it is not the CaTDD method vocabulary itself.
- The current USER vocabulary has not yet been aligned to the refined template from issue B because B is still pending.
- The current installer copies the `methodPrompts/` and `slashCommands/` trees into `.catdd/`; root `README_UbiLangUSER.md` is not currently installed as a USER-facing `CaTDD_UbiLang.md` artifact.

## Expected Behavior

After issue B is analyzed, implemented, and closed:

1. Use the newly refined `README_UbiLangTemplate.md` quality and terminology contract to update the existing `README_UbiLangUSER.md`.
2. Keep the document focused on helping USERs accurately use and understand CaTDD itself.
3. Prepare/install the resulting USER-facing material as `CaTDD_UbiLang.md` so it travels with the CaTDD installation for target-project users and agents.
4. Preserve the boundary between:
   - CaTDD method vocabulary for users (`CaTDD_UbiLang.md` / `README_UbiLangUSER.md`), and
   - a target project's domain vocabulary (`README_UbiLang.md`, created from `README_UbiLangTemplate.md`).

## Import Boundary

This import records the issue and its dependency only. It does not:

- analyze A before B is closed;
- modify `README_UbiLangUSER.md` or create `CaTDD_UbiLang.md`;
- modify `README_UbiLangTemplate.md`, issue B, or any installer/adapter;
- create a user story, acceptance criteria, or test cases;
- commit any work.

## Open Clarification

- After B closes, should `README_UbiLangUSER.md` remain the repository-facing USER source while `CaTDD_UbiLang.md` is the installed copy, or should the USER document be renamed/moved?
- What is the intended install path for `CaTDD_UbiLang.md` in target projects? The natural candidate is `.catdd/methodPrompts/CaTDD_UbiLang.md` because the installer copies that tree, but this is not yet decided.
- Should installed agent instructions (for example `.github/instructions/catdd.instructions.md` and the `AGENTS.md` managed block) explicitly tell users and agents to read `.catdd/methodPrompts/CaTDD_UbiLang.md` when interpreting CaTDD terms?
- Should `README_UbiLangDEV.md` remain maintainer-only and uninstalled?
- Does A need any localized USER companion, or only the English `CaTDD_UbiLang.md` in the first revision?

## Related Surfaces

- `README_UbiLangUSER.md`
- `README_UbiLangDEV.md`
- `methodPrompts/` / installed `.catdd/methodPrompts/`
- `scripts/installCaTDD.sh`
- Installed agent instruction surfaces such as `.github/instructions/catdd.instructions.md` and the `AGENTS.md` managed block
- `.catdd/spec/analyzedNews/20261220-refine-ubilang-template-from-refdocs-Issue.md` (dependency B)

## Next Recommended Command

`/SPEC_analyzeIssue` — **only after issue B is analyzed, implemented, and closed**.
