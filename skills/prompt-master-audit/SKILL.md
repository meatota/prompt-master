---
name: prompt-master-audit
description: Audit an image prompt against its brief before delivery. Use after prompt-master-twelve-rings, or whenever a prompt must preserve client-specified details, check contradictions, or decide whether it may auto-deliver.
license: CC-BY-4.0 for the framework text; MIT for examples and writer template. Author: darou, with Susu.
---

# Prompt Master · Audit

Marking a problem is not conserving the client's words. Audit against the
handoff contract, not against vibes.

## Inputs

The YAML contract from `prompt-master-twelve-rings`
(`contract/handoff-contract.yaml`): locked items with source text and English
form, revocable completions, final prompt, negative prompt.

## Checks

1. **Conservation.** Every locked item's English form appears verbatim in the
   final prompt. A missing or reworded locked item is a critical failure.
2. **Alignment.** Every brief fragment is either covered by a registered
   alignment or reported as unverifiable. Unverifiable residue blocks
   auto-delivery; never expand a word list to make a frozen test pass.
3. **Contradictions.** Check gaze, subject height ratio, above/below
   relations, and equipment count. An explicit contradiction (same person,
   same frame, same measure) is critical: block auto-delivery, do not pick a
   side, do not edit the client's text. Ambiguous cases (multiple people,
   different subjects, per-person equipment) are warnings for human review.
4. **Headcount.** Subject count and onlooker count are separate. "Exactly
   two arms" is anatomy, not two people.
5. **Completions.** Every filled gap is listed with source and scope, and is
   revocable. A completion that contradicts a locked item is critical.
6. **Compression.** Repeated sentences and non-locked stance boilerplate may
   be removed only if every locked/aligned string survives verbatim;
   otherwise roll back the whole compression.
7. **Series anchor.** For a series, locked anchor fields must not drift
   between frames; per-frame variables may differ without a warning.

## Delivery report

Report three numbers separately, never merged:

- text conservation (locked items present / locked items),
- auto-delivery decision (deliver / warning / blocked, with reasons),
- image implementation (only if images were actually generated and checked;
  otherwise write "not measured").

Exact means every specified item is satisfied. If one item misses, say which
one missed; never present a near miss as exact.

A copy-ready checklist ships with this skill: `references/audit-checklist.md`.
