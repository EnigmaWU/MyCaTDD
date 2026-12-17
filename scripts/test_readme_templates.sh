#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FLOW_DOC="$REPO_ROOT/slashCommands/flows/Px-SpecFlow.md"
TAKE_DETAIL_DESIGN="$REPO_ROOT/slashCommands/commands/Px-SpecFlow/SPEC_takeDetailDesign.md"

fail() {
  echo "[readme-template-test] $*" >&2
  exit 1
}

required_pairs=(
  "README.md|slashCommands/templates/README_Template.md"
  "README_UbiLang.md|slashCommands/templates/README_UbiLangTemplate.md"
  "README_ArchDesign.md|slashCommands/templates/README_ArchDesignTemplate.md"
  "README_UserStories.md|slashCommands/templates/README_UserStoriesTemplate.md"
  "README_UserGuide.md|slashCommands/templates/README_UserGuideTemplate.md"
  "README_DetailDesign.md|slashCommands/templates/README_DetailDesignTemplate.md"
  "README_ErrorDesign.md|slashCommands/templates/README_ErrorDesignTemplate.md"
  "README_ResourceDesign.md|slashCommands/templates/README_ResourceDesignTemplate.md"
  "README_StateDesign.md|slashCommands/templates/README_StateDesignTemplate.md"
  "README_PerfDesign.md|slashCommands/templates/README_PerfDesignTemplate.md"
  "README_CompatDesign.md|slashCommands/templates/README_CompatDesignTemplate.md"
  "README_DiagnosisDesign.md|slashCommands/templates/README_DiagnosisDesignTemplate.md"
  "README_SecurityDesign.md|slashCommands/templates/README_SecurityDesignTemplate.md"
  "README_VerifyDesign.md|slashCommands/templates/README_VerifyDesignTemplate.md"
  "README_ArchVerifyDesign.md|slashCommands/templates/README_ArchVerifyDesignTemplate.md"
  "README_DetailVerifyDesign.md|slashCommands/templates/README_DetailVerifyDesignTemplate.md"
  "README_UsageDesign.md|slashCommands/templates/README_UsageDesignLiteCliTemplate.md"
)

additional_templates=(
  "slashCommands/templates/README_UsageDesignMicroServiceTemplate.md"
)

domain_templates=(
  "slashCommands/templates/README_ArchDesignTemplate.md"
  "slashCommands/templates/README_DetailDesignTemplate.md"
  "slashCommands/templates/README_ErrorDesignTemplate.md"
  "slashCommands/templates/README_ResourceDesignTemplate.md"
  "slashCommands/templates/README_StateDesignTemplate.md"
  "slashCommands/templates/README_PerfDesignTemplate.md"
  "slashCommands/templates/README_CompatDesignTemplate.md"
  "slashCommands/templates/README_DiagnosisDesignTemplate.md"
  "slashCommands/templates/README_SecurityDesignTemplate.md"
  "slashCommands/templates/README_ArchVerifyDesignTemplate.md"
  "slashCommands/templates/README_DetailVerifyDesignTemplate.md"
)

missing=0

for pair in "${required_pairs[@]}"; do
  readme="${pair%%|*}"
  template="${pair##*|}"

  if [[ ! -f "$REPO_ROOT/$template" ]]; then
    echo "[readme-template-test] missing SpecCoding README template for $readme: $template" >&2
    missing=1
  fi

  grep -Fq "\`$readme\`" "$FLOW_DOC" || {
    echo "[readme-template-test] Px-SpecFlow does not document required README SPEC doc: $readme" >&2
    missing=1
  }

  if [[ "$readme" != "README.md" ]]; then
    grep -Fq "\`$readme\`" "$TAKE_DETAIL_DESIGN" || {
      echo "[readme-template-test] SPEC_takeDetailDesign does not name required README SPEC doc: $readme" >&2
      missing=1
    }
  fi

  if [[ -f "$REPO_ROOT/$template" ]]; then
    grep -Fq '## Usage Example' "$REPO_ROOT/$template" || {
      echo "[readme-template-test] template missing Usage Example: $template" >&2
      missing=1
    }
  fi
done

for template in "${additional_templates[@]}"; do
  if [[ ! -f "$REPO_ROOT/$template" ]]; then
    echo "[readme-template-test] missing additional SpecCoding README template: $template" >&2
    missing=1
  elif ! grep -Fq '## Usage Example' "$REPO_ROOT/$template"; then
    echo "[readme-template-test] additional template missing Usage Example: $template" >&2
    missing=1
  fi
done

for template in "${domain_templates[@]}"; do
  if [[ -f "$REPO_ROOT/$template" ]]; then
    grep -Fq 'Embedded software' "$REPO_ROOT/$template" || {
      echo "[readme-template-test] template missing Embedded software points: $template" >&2
      missing=1
    }
    grep -Fq 'digital video/audio' "$REPO_ROOT/$template" || {
      echo "[readme-template-test] template missing digital video/audio points: $template" >&2
      missing=1
    }
  fi
done

[[ "$missing" -eq 0 ]] || fail "missing SpecCoding README template files"

grep -Fq '## 2. Core System Concept Model' "$REPO_ROOT/slashCommands/templates/README_UbiLangTemplate.md" || fail "README_UbiLangTemplate.md must include Core System Concept Model"
grep -Fq '## Core System Concepts & Bounded Contexts' "$REPO_ROOT/slashCommands/templates/README_ArchDesignTemplate.md" || fail "README_ArchDesignTemplate.md must include Core System Concepts & Bounded Contexts"
grep -Fq '## Architecture Characteristic Derivation' "$REPO_ROOT/slashCommands/templates/README_ArchDesignTemplate.md" || fail "README_ArchDesignTemplate.md must include Architecture Characteristic Derivation"
grep -Fq '## Architecture Quanta' "$REPO_ROOT/slashCommands/templates/README_ArchDesignTemplate.md" || fail "README_ArchDesignTemplate.md must include Architecture Quanta"
grep -Fq 'Gated CaTDD Lenses / Categories (`Source-of-Truth Gate`)' "$REPO_ROOT/slashCommands/templates/README_ArchDesignTemplate.md" || fail "README_ArchDesignTemplate.md must map Px-SpecFlow surfaces to Gated CaTDD Lenses / Categories"
grep -Fq '## Architecture Fitness Functions' "$REPO_ROOT/slashCommands/templates/README_ArchDesignTemplate.md" || fail "README_ArchDesignTemplate.md must include Architecture Fitness Functions"
grep -Fq 'Verification Route (`CaTDD P0/P1/P2/P3 TP` vs. `Non-TC Arch-Fitness: Static / Monitor / Chaos / Manual`)' "$REPO_ROOT/slashCommands/templates/README_ArchDesignTemplate.md" || fail "README_ArchDesignTemplate.md must distinguish CaTDD P0/P1/P2/P3 TP from Non-TC Arch-Fitness"
grep -Fq 'define-ubiquitous-language' "$REPO_ROOT/slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md" || fail "SPEC_takeArchDesign must wire define-ubiquitous-language skill"
grep -Fq 'define-bounded-contexts' "$REPO_ROOT/slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md" || fail "SPEC_takeArchDesign must wire define-bounded-contexts skill"
grep -Fq 'define-ubiquitous-language' "$REPO_ROOT/slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md" || fail "SPEC_reviewArchDesign must wire define-ubiquitous-language skill"

grep -Fxq '## When, Where, and Why' "$REPO_ROOT/slashCommands/templates/README_ArchDesignTemplate.md" || fail "README_ArchDesignTemplate.md must include When, Where, and Why"
grep -Fxq '## Architecture Documentation Roadmap' "$REPO_ROOT/slashCommands/templates/README_ArchDesignTemplate.md" || fail "README_ArchDesignTemplate.md must include Architecture Documentation Roadmap"
grep -Fxq '## View-Set Selection and Packaging' "$REPO_ROOT/slashCommands/templates/README_ArchDesignTemplate.md" || fail "README_ArchDesignTemplate.md must include View-Set Selection and Packaging"
grep -Fxq '### Candidate View-Set Comparison' "$REPO_ROOT/slashCommands/templates/README_ArchDesignTemplate.md" || fail "README_ArchDesignTemplate.md must include Candidate View-Set Comparison"
grep -Fxq '## Cross-View Element Correspondence' "$REPO_ROOT/slashCommands/templates/README_ArchDesignTemplate.md" || fail "README_ArchDesignTemplate.md must include Cross-View Element Correspondence"
grep -Fq 'Primary Readers & Questions Answered' "$REPO_ROOT/slashCommands/templates/README_Template.md" || fail "README_Template.md must include Primary Readers & Questions Answered column in SPEC Docs"

echo "[readme-template-test] PASSED: every SpecCoding README SPEC doc has a portable template"
