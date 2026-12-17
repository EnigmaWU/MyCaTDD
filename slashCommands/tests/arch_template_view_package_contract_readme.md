# Architecture Template & View-Package Contract Test

## Purpose

Verify the portable Markdown architecture template, project overview template,
synchronized `SPEC_{take,update,review}ArchDesign` slash commands, and additive
repository template checks for:

- `US-catddMaintainer-refineArchTemplateViewPackage` (`US-261206.214402`)

The test suite is offline, dependency-free POSIX shell (`UnitTesting`,
`mockSysRtm`), inspects repository files read-only, uses isolated `mktemp -d`
copies for drift/mutation fault proofs, invokes zero network tools, and leaves
tracked repository files unchanged.

## Status

- Story scope: 28 P0 Functional TCs (`Typical` 16, `Edge` 4, `Misuse` 4, `Fault` 4).
- Current phase: **GREEN & Reviewed (`SPEC_implProductCodes` complete, `SPEC_reviewProductCodes = PASS`, post-code `SPEC_reviewImplTests = PASS`; ready for `SPEC_updateMadePlan` / `SPEC_commitStoryWorks`)**.
- Active markers: 28 `🟢 GREEN/PASSED` (`0` RED, `0 BROKEN_TEST`; `69/69` `VERIFY_KEYPOINT` assertions passing).
- Real-runtime scope (`realSysRtm`): `➖ N/A` (portable specification artifacts have no separate runtime peer).
- Observed RED baseline (pre-code): `sh slashCommands/tests/arch_template_view_package_contract.sh` -> `SUMMARY: passed=4 failed=24` (`exit 1`, `0 BROKEN_TEST`; `TC-17`, `TC-24`, `TC-25`, `TC-28` pre-existing regression per `DD-ADV-02`).
- Observed GREEN verification (post-code, verified before `@[Status]` comment refresh with zero executable test edits): `sh slashCommands/tests/arch_template_view_package_contract.sh` -> `SUMMARY: passed=28 failed=0` (`exit 0`), alongside all repository validators (`scripts/test_readme_templates.sh`, `scripts/test_documentation_contract.sh`, `scripts/test_slashcommands_complete.sh`, `scripts/check_readme_mirror.sh`, `scripts/test_specflow_take_plan.sh`, and `slashCommands/tests/product_requirements_contract.sh` `94/94`).
- Advisories applied: `SKEL-ADV-01` (comment-stripped network scan in `TC-25`), `SKEL-ADV-02` (section-scoped C4 heading absence in `TC-01`), `SKEL-ADV-03` (clean-copy pass + mutated-copy drift fail in `TC-23`), and `IMPL-ADV-02` (explicit `"product view packets"` wording alongside `"product C4 views"` in `verification_only` Conflict Guards).

## Covered

| Category | TCs | Coverage |
| --- | --- | --- |
| Typical | `TC-01..03` | View-set-neutral outer `## Architecture Views`, Stakeholder-Concern-View depth/exclusion matrix, 5-view-set Pros/Cons/Scope comparison with C4 starter (`AC-Typical-01`) |
| Typical | `TC-04..06` | 8-element View Packet schema, inline default + `MAY` split heuristics / `MUST` post-split invariants, authoritative Detail/State/Verify links (`AC-Typical-02`) |
| Typical | `TC-07..08` | `N/A because ...` / `TBD by <owner/date or milestone>` placeholder discipline and Unified Cross-View Correspondence table (`AC-Typical-03`) |
| Typical | `TC-09..10`, `TC-26..27` | Option A visible `When / Where / Why` applicability in both templates and `3b` two-tier documentation roadmaps (`AC-Typical-04`) |
| Typical | `TC-11..14` | Synchronized `SPEC_{take,update,review}ArchDesign.md` commands, preserved legacy CaTDD headings, and additive `scripts/test_readme_templates.sh` assertions (`AC-Typical-05`) |
| Edge | `TC-15..16` | Command acceptance of justified non-C4 view sets and `linked-file` split view packets with `README_ArchDesign.md` master index (`AC-Edge-01`) |
| Edge | `TC-17..18` | Preserved `architecture_scope: verification_only` + `C4` compatibility (`product_requirements_contract.sh` TC-008) and optional supplementary pairwise correspondence tables (`AC-Edge-02`) |
| Misuse | `TC-19..22` | `SPEC_reviewArchDesign.md` `REVISE` (`rework_route = SPEC_updateArchDesign`) gates for unjustified C4, missing notation key/catalog, blank/bare `TBD`, and duplicated DetailDesign specs (`AC-Misuse-01`) |
| Fault | `TC-23..25`, `TC-28` | Isolated `mktemp -d` drift detection, mutated legacy heading non-zero failure, offline/read-only/scope self-contract (`methodPrompts/**` untouched), and live 5-script repository validator pass (`AC-Fault-01`) |

Authoritative TP definitions and discovery dispositions live in
[Architecture Template Detail Verification Design](README_ArchTemplateViewPackageDetailVerifyDesign.md).
Exact contract specifications live in
[Architecture Template Detail Design](README_ArchTemplateViewPackageDetailDesign.md).

## Manual

Run the implemented POSIX shell contract suite from the repository root:

```bash
sh slashCommands/tests/arch_template_view_package_contract.sh
```

Expected result before `SPEC_implProductCodes` (valid RED with `DD-ADV-02` regression split):

```text
SUMMARY: passed=4 failed=24
```

Expected result after `SPEC_implProductCodes` (all P0 checks passing):

```text
SUMMARY: passed=28 failed=0
```

To run one TC during diagnosis:

```bash
CATDD_TEST_CASE=TC-01 sh slashCommands/tests/arch_template_view_package_contract.sh
```
