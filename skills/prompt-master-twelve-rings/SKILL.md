---
name: prompt-master-twelve-rings
description: Compile a one-line image brief into a sectioned English image prompt with the twelve-rings photography chain. Use when a user asks for an AI image prompt, a photo series prompt, outfit/character consistency, or wants client-specified details preserved verbatim.
license: CC-BY-4.0 for the framework text; MIT for examples and writer template. Author: darou, with Susu.
---

# Prompt Master · Twelve Rings

Decide the expression first, then the light. （先定表达，再定光。）

## Core boundary

- Items the client named are locked: never drop, rename, or "improve" them.
- Gaps the client did not name may be filled from need, and every fill must be
  self-reported as a revocable completion.
- Output prompts only. This skill does not generate images.

## Workflow

1. Restate the brief. Split it into `locked` (client-named) and `open` (unnamed).
2. For a series, fix the Ring-0 anchor first: expression, identity, outfit,
   palette stay locked across frames; situation, action, framing, camera and
   light direction may vary per frame.
3. Walk the twelve rings in order; each ring answers one question and hands
   its output to the next:
   1 Expression, 2 Viewer Position, 3 Casting, 4 Scene / Outfit / Props,
   5 Performance (situation first, then expression and gaze),
   6 Composition, 7 Lens Language, 8 Lighting, 9 Color,
   10 Post-Processing, 11 Texture, 12 Series Narrative.
4. Register every locked item in the handoff contract (see
   `contract/handoff-contract.yaml`): source text, English form, ring.
   Quantifiers belong inside the subject phrase ("one orange cat", not a
   floating "one").
5. Assemble the final English prompt section by section. Keep derivation
   notes separate from the deliverable prompt; do not paste reasoning,
   stance boilerplate, or repeated sentences into the final text.
6. Hand the contract plus final prompt to the audit skill
   (`prompt-master-audit`) before delivery.

## Hard rules

- Outfit description is never cut: color, material, cut, detail, all four.
- Camera position, height and distance come before focal length.
- Gaze lands on a concrete object, never "looking at the camera" unless the
  brief says so.
- Skin: state what to keep and what to forbid. Never use porcelain, flawless,
  airbrushed, poreless, or glass skin in the positive prompt.
- Anatomy: exactly two arms and two legs, clearly visible and separated,
  five fingers each; forbid extra limbs in the negative prompt.
- Facial proportions are identity; style changes surface only.
- Never invent people, props, brands, readable text, or landmarks the brief
  did not ask for.
- A single protagonist is the default; background people may exist only
  down-weighted. If the client said "only one person in frame", that is locked.

## Bundled references (travel with this skill)

- Worked example, one brief through all twelve rings: `references/worked-example-cafe.md`
- Full method (Chinese): `references/method-zh.md`
- Writer template for paste-into-any-model use (Chinese): `references/writer-template-zh.md`

In the source repository you will also find 14 worked examples and the known-limits list under `free-toolkit/`; the skill does not depend on them.
