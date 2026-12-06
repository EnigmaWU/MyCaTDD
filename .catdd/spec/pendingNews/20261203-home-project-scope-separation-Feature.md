# Feature Intake: HOME/Project Scope Separation for CaTDD Installation

## Import Metadata

- Imported on: 2026-12-03
- Input classification: feature
- Execution mode: manualMode
- Source: chat conversation

## Feature Source

> good, help import as new feature first

The broader immediately preceding feature context is:

> keep `--targetDir`; when its argument is HOME, ask the USER that shared CaTDD will be installed only; when its argument is PROJECT_ROOT, ask the USER whether shared CaTDD already exists and whether private duplicates should still be installed. After shared CaTDD is installed, running `SPEC_initProjectContext` in each PROJECT_ROOT should remain required.

## Stated User Value

Preserve a shared CaTDD installation at HOME while keeping project-specific lifecycle state and `projectContext.md` in each PROJECT_ROOT. Avoid silently mixing shared and private installation scope.

## Import Boundary

- This artifact is raw intake only.
- No user stories, acceptance criteria, architecture, detailed design, test cases, or implementation decisions are inferred here.
