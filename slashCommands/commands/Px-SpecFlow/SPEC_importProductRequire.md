# SPEC_importProductRequire

## Metaspec Workspace

Before reading or writing any SpecCoding artifact, follow
[Metaspec Workspace Resolution](../../MetaspecWorkspaceResolution.md).

## Purpose

Import Product Requirements source material into
`<metaspec_root>/pendingNews/*-ProductRequire.md` without analyzing or
synthesizing downstream artifacts.

## CoT Pattern

**Linear** — import is deterministic. Preserve, classify, inventory, write, and
report only.

## Inputs

- `prd_source`: Markdown file, URL, copied brief text, or conversion result from
  a `prd`, `brd`, `srs`, `rfp`, or `product_brief` source. The stored input MUST
  be readable Markdown text inside the approved repository scope; remote URLs
  are captured into traceable text before import.
- `target_pending_file`: optional output filename under
  `<metaspec_root>/pendingNews/`.
- `import_mode`: `inline | subagent | auto`, default `auto`.
- `prd_maturity`: `seed | draft | baseline | revision`, default `draft`.
- `prd_source_kind`: `prd | brd | srs | rfp | product_brief`, default `prd`.
- `projectContext_file`: optional resolved project context.
- `execution_mode`: `manualMode | autonomousMode`.

## Procedure

1. Resolve exactly one `metaspec_root`.
2. Halt `execution_mode: autonomousMode` at the requirements boundary and
   require `manualMode` before continuing.
3. Reject `abortUS/*` input without writes and route it to
   `SPEC_analyzeAbortedUserStory`.
4. Reject an unconverted binary `.pdf` or `.docx` source and require conversion
   to Markdown before import.
5. Reject source and target paths that escape the repository or resolved
   `metaspec_root`, including paths containing traversal segments such as `..`.
6. The command MUST preserve source sections verbatim, or MUST preserve
   traceable source links when verbatim inclusion is impractical.
7. Record `prd_maturity`, `prd_source_kind`, headings, stated actors, stated
   goals and metrics, and explicit `TBD` markers as a literal structural
   inventory.
8. For `import_mode: auto`, select `subagent` when the source contains
   multi-artifact input or exceeds `120` lines or `8KB`; otherwise select `inline`.
   Explicit `inline` and `subagent` modes are supported.
9. Write `<metaspec_root>/pendingNews/*-ProductRequire.md`.
10. Report the output path, mode used, and
    `next_command = SPEC_analyzeProductRequire`.

## Output Contract

The pending artifact MUST contain:

- the preserved source or traceable source links;
- `prd_maturity` and `prd_source_kind`;
- the literal structural inventory;
- source provenance and import mode;
- no synthesized requirements.

The command MUST NOT synthesize or create user stories or acceptance criteria.
The command MUST NOT synthesize architecture decisions.
The command MUST NOT create or update the living PRD.

Deferred product surfaces remain unchanged: installers, adapters, `agentSkills/`,
`codeAgents/`, VS Code extensions, product-root README SPEC files, and scripts
outside `slashCommands/tests/`.

## Method References

- [methodPrompts README](../../../methodPrompts/README.md)
- [Product Requirements semantics](../../../methodPrompts/CaTDD_methodPrompt.md#product-requirements)

## Conflict Guard

Import is not analysis. A missing source, invalid mode, invalid enum value,
unresolved workspace, unreadable source, binary source, or escaping path MUST
stop before mutation.

ONE-MORE-THING: ask developer if something not sure
