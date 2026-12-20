# Xyz vs. CaTDD Report Template

Use this template to compare one source (**Xyz**: a paper, blog or book) with current CaTDD. It codifies the "VS" structure of the [refDocs comparisons](../../refDocs/papers/), such as [SGRM](../../refDocs/papers/2607.16680_vs_CaTDD.md) and [RepoMaster](../../refDocs/papers/2505.21577v3_RepoMaster_vs_CaTDD.md), and adds the evidence and review rules of [learnXyzAgent](README.md). [中文版](README_Xyz_vs_CaTDD_Template_ZH.md)

## Who, What, When, Where, and Why

- **Who:** The developer running a manual `llmAnalysis` today, and the learnXyzAgent runtime from V1. A CaTDD developer reviews every report in `devReview`.
- **What:** One report per source with seven numbered sections and a Usage Example, plus a Chinese mirror with the same headings.
- **When:** In the `llmAnalysis` step, after `keyCaTDD` has loaded the [baseline](README_latestCaTDD.md) and before `devReview`.
- **Where:** Save the report as `<id>_<Name>_vs_CaTDD.md` beside its source, for example in `Papers/`, with `<id>_<Name>_vs_CaTDD_ZH.md` and the run trajectory `<id>_<Name>_trajectory.md` next to it.
- **Why:** A fixed skeleton makes reports comparable with refDocs and with each other, exposes skipped analysis, and lets the runtime check structure mechanically. Without it, the first [DLA report](Papers/3805760.3814904_DLA_vs_CaTDD.md) reused the file name but not the structure.

## How

1. Copy the Report Skeleton below and replace every `{{Placeholder}}`. Replace `Xyz` with the source's short name. Keep the text of each numbered section title before the colon unchanged.
2. Fill the sections in order. If a section has no finding, keep the heading and say so; do not drop or pad it.
3. Write the `_ZH.md` mirror. Translate the title and body; keep `##` and `###` headings in English, as refDocs mirrors do, so both files have the same heading levels and count.
4. Link the report from the [README](README.md) roadmap or Usage Example, and record the run in its trajectory.

Every report follows these rules:

- **Cite both sides.** Give the section, page, table or listing for each source claim, and link the canonical CaTDD artifact for each CaTDD claim.
- **Separate evidence from inference.** Label conclusions the source does not state as **Our inference**.
- **State limits.** Record the edition or version, access, study type, sample size and what the evidence cannot establish.
- **Check before calling an idea new.** Search prior comparisons and current contracts, and name the existing CaTDD equivalent in each refinement.
- **Recommend and verify.** End each refinement heading with `ADOPT`, `TRY`, `DEFER` or `REJECT`. State the affected artifacts and how to verify the claimed benefit.
- **Keep the review boundary.** Every recommendation stays developer review pending until `devReview` records a decision. A report never changes the CaTDD method, [README_latestCaTDD.md](README_latestCaTDD.md), the [following lists](README_followingLists.md) or SpecFlow state.
- **Label speculation.** Section 6 contains ideas, not findings; give each the evidence that would test it.

## Usage Example

From the repository root, start a new report from the skeleton, then check that both DLA reports follow the template sections:

```sh
template=workAgents/learnXyzAgent/README_Xyz_vs_CaTDD_Template.md
skeleton() { awk '/^````markdown$/{f=1;next} /^````$/{f=0} f' "$template"; }
skeleton > /tmp/Xyz_vs_CaTDD.md && grep -c '{{' /tmp/Xyz_vs_CaTDD.md
pattern='^## ([0-9]+\. [^:]+|Usage Example)'
for report in workAgents/learnXyzAgent/Papers/3805760.3814904_DLA_vs_CaTDD{,_ZH}.md; do
  diff <(skeleton | grep -oE "$pattern") <(grep -oE "$pattern" "$report") && echo "follows template: ${report##*/}"
done
```

Expect a count of lines to fill, then one `follows template:` line per report. A `diff` instead names the missing, extra or reordered section. The check covers structure only; `devReview` judges the content.

## Report Skeleton

````markdown
# {{SourceId}} ({{Xyz}}) vs. CaTDD: Comparative Analysis & Evolution Roadmap

**{{Manual or Agent}} `llmAnalysis` · {{YYYY-MM-DD}} · Baseline `{{revision}}` · Recommendations: {{for example 1 TRY, 1 REJECT}} · Developer review pending**

Source: {{Authors}}, *{{Title}}*, {{venue, edition or version, pages}}. [{{DOI or URL}}]({{link}}) · [Run trajectory]({{trajectory}}) · [中文版]({{report}}_ZH.md)

**Learning agenda:** {{The developer's question for this run and any constraints on acceptable changes.}}

---

## 1. Executive Summary & Context

{{The question Xyz addresses and the question CaTDD addresses, in two or three sentences.}}

- **What {{Xyz}} demonstrates:** {{Main claim, with section or page.}}
- **What CaTDD already owns:** {{Current practice, linked to canonical sources.}}
- **Evidence limits:** {{Study type, sample, runs, version, access, and what the evidence cannot establish.}}

| Evidence | Observation | Limit |
| --- | --- | --- |
| {{Section, page or table}} | {{What the source shows.}} | {{What it does not establish.}} |

**Finding:** {{The most decision-relevant result for the learning agenda, or "No actionable finding" and why.}}

---

## 2. Structural Taxonomy: {{Xyz}} vs. CaTDD

| {{Xyz}} concept | CaTDD counterpart | Fit |
| --- | --- | --- |
| {{Concept (section)}} | {{[Artifact](link), or (none)}} | {{Equivalent, Partial (what is missing), Stronger in CaTDD, or Gap}} |

**Honest reading:** {{Where the mapping is weak or absent and why that matters. Do not force a match.}}

---

## 3. SAME Analysis: Deep Conceptual Alignments

### 3.1 {{Shared principle}}

**{{Xyz}}:** {{Principle, cited.}} **CaTDD:** {{Equivalent practice, linked.}} **Why it matters:** {{What the agreement confirms.}}

---

## 4. DIFF Analysis: Divergences & Complementarities

| Dimension | {{Xyz}} | CaTDD |
| --- | --- | --- |
| {{Dimension}} | {{Approach.}} | {{Approach.}} |

### 4.1 {{Divergence}}

{{What differs, which side is stronger for which purpose, and whether it is a gap, a complement or a deliberate choice.}}

---

## 5. WHAT We May Learn to Refine CaTDD (Actionable Evolution)

### Refinement 1: {{Change}} — {{ADOPT, TRY, DEFER or REJECT}}

- **Insight from {{Xyz}}:** {{Evidence, cited.}}
- **Existing CaTDD equivalent:** {{Closest current control or prior comparison, linked; or "none found" and what was searched.}}
- **CaTDD Action:** {{The bounded change and the affected artifacts.}}
- **How to verify:** {{The trial or measurement that would show the benefit and its cost.}}

---

## 6. Beyond CaTDD: Emergent Ideas & Next-Generation Insights

*Speculation, not source findings or recommendations.*

### 6.1 {{Idea}}

{{The idea, why the comparison suggests it, and the evidence that would test it.}}

---

## 7. Synthesis: {{CaTDD's position relative to Xyz}}

| Dimension | {{Xyz}} | CaTDD |
| --- | --- | --- |
| {{Dimension}} | {{Summary.}} | {{Summary.}} |

### Conclusion

{{What goes to devReview, what remains unchanged, and the open questions.}}

---

## Usage Example

{{From the repository root, a copy-exec command that reproduces the key evidence.}}

```sh
{{command}}
```

{{Expected output and what it cannot establish.}}
````
