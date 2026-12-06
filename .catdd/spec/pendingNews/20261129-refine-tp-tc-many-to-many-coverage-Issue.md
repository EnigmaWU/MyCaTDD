# Issue: refine TP/TC coverage to many-to-many

Imported via `SPEC_importIssue` on 2026-11-29.

## Source

Developer request:

> [$spec-import-issue](/Users/enigmawu/.agents/skills/spec-import-issue/SKILL.md)
> refine: TP-1..N-TCs, TC-1..N-TPs

Clarified rule from the preceding discussion:

> TP is MUST covered by at least one TC, TP MAY covered by many TC, TC MAY have
> many TPs

Session context:

- The correction arose while comparing CaTDD with Frama-C and discussing
  whether strong formal evidence can complement or substitute for a finite
  executable test case.
- The import captures the requested method-contract change only. It does not
  analyze the change, create a user story, or generate acceptance criteria.

Current conflicting method statements:

- `.catdd/methodPrompts/CaTDD_methodPrompt.md:96`
- `.catdd/methodPrompts/CaTDD_methodPrompt.md:97`
- `.catdd/methodPrompts/CaTDD_methodPrompt.md:113`
- `.catdd/methodPrompts/CaTDD_methodPrompt-testStructure.md:175`
- `.catdd/methodPrompts/CaTDD_methodPrompt-testStructure.md:214`
- `.catdd/methodPrompts/CaTDD_methodPrompt-testStructure.md:215`
- `.catdd/methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md:257`
- `.catdd/methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md:263`
- `.catdd/methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md:279`
- `.catdd/methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md:307`

The current method also contains a cardinality example that classifies
`TP-01 -> TC-01 and TC-02` as a failure at
`.catdd/methodPrompts/CaTDD_methodPrompt.md:238`.

The installed and generated surfaces must be reconciled with the canonical
method source rather than edited as independent semantic authorities.

## Classification

- Type: research / method-contract refinement
- Area: CaTDD US/AC/TP/TC cardinality, test-point ledger, traceability
  validation, method prompts, templates, commands, and generated agent
  adapters
- Impact: canonical method semantics and downstream validation behavior

## Observed Behavior

The current CaTDD method requires each TP to map to exactly one TC in a
complete verification design. It permits one TC to cover multiple TPs:

```text
TP-01 -> TC-01
TP-02 -> TC-01
TP-03 -> TC-01
```

It currently rejects or instructs the designer to split the TP when one TP is
covered by multiple TCs:

```text
TP-01 -> TC-01
TP-01 -> TC-02    # currently invalid
```

The developer intends a many-to-many relationship instead.

## Expected Behavior

The intended TP/TC coverage contract is:

- Every TP **MUST** be covered by at least one TC.
- A TP **MAY** be covered by multiple TCs.
- Every TC **MUST** cover at least one TP.
- A TC **MAY** cover multiple TPs.
- A TP with zero covering TCs remains incomplete and must not be reported as
  covered.

The relationship should support all of:

```text
TP-01 <-> TC-01

TP-01 -> TC-01
      -> TC-02

TP-01 -> TC-01
TP-02 -> TC-01
TP-03 -> TC-01

TP-01 -> TC-01
      -> TC-02
TP-02 -> TC-01
      -> TC-03
```

Equivalently, the complete-design cardinality is:

```text
TP coverage: 1..N TCs
TC coverage: 1..N TPs
```

The requested clarification is specifically about the TP/TC relationship.
It does not state a change to the existing requirement that each TP has exactly
one owning AC.

## Likely Affected Surfaces

- `.catdd/methodPrompts/CaTDD_methodPrompt.md`
- `.catdd/methodPrompts/CaTDD_methodPrompt-testStructure.md`
- `.catdd/methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md`
- `.catdd/methodPrompts/README.md`
- Source equivalents under `methodPrompts/`
- US/AC/TP/TC templates and worked examples
- Verification-design templates and ledgers using a singular
  `Covering TC ID` field
- Traceability and documentation-contract validation
- Generated Codex, Copilot, and other agent adapters after canonical
  propagation

## Open Clarification

- When multiple TCs cover the same TP, how should aggregate TP status be
  determined? Must every TC pass, or does the method need to declare distinct
  evidence roles or scopes?
- Should multiple TCs covering one TP be valid only when they provide distinct
  evidence, such as different test levels, runtime scopes, or verification
  methods, rather than accidental duplicate tests?
- Should the ledger field change from `Covering TC ID` to an ordered
  `Covering TC IDs` list?
- How should bidirectional validation handle a TP with multiple covering TCs
  and a TC with multiple TPs?
- Is the rule intended to include a future formal-verification result as a TC,
  or does that require a separate broader verification-case/evidence model?
- Are existing artifacts using the old exact-one rule to be treated as legacy
  mappings, or must active artifacts be migrated to the new cardinality?

## Next Recommended Command

`/SPEC_analyzeIssue`
