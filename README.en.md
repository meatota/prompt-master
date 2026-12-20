[中文](README.md) | [English](README.en.md)

# Prompt Master (Free Edition)

![Twelve Rings: decide the expression first, then the light](articles/images-en/cover.png)

**Say what picture you want in one sentence. This turns it into a prompt your AI image tool can actually follow.**

For anyone generating images with AI: one image looks great, then a series falls apart. The face changes every frame, outfit details vanish, fixing one thing moves everything else. That is the problem this project solves.

- **You put in**: one plain sentence, like "one young woman waiting for someone in a cafe, vertical."
- **You get back**: a finished English prompt for your image tool, plus a checklist showing whether anything you asked for was changed, and what decisions were filled in for you.
- **How this differs from a prompt collection**: a collection gives you ready-made sentences to copy, and they stop working when the subject changes. This gives you an order for writing prompts that works on any subject. What you named stays word for word. What you did not name gets filled in, and every fill is reported, never silent.

The method is called the Twelve-Ring Photography Chain. Its rule: **decide the expression first, then the light** — work out what the image should say before touching lighting, composition, or any other technical choice. Details below.

| Morning | Afternoon | Dusk |
|---|---|---|
| ![Morning](articles/images-en/demo-morning.png) | ![Afternoon](articles/images-en/demo-afternoon.png) | ![Dusk](articles/images-en/demo-dusk.png) |

Same expression, same person, only the light changes. That consistency is what the chain protects.

## Measured results (not polished)

- Companion compiler mainline: **670 tests passing** (1 skipped, run 2026-12-20). Compiler code is not in the free edition; see Boundaries.
- Frozen 20-brief exam: text conservation **63/65**, sampled image implementation **17/17** specified items, auto-delivery would have passed 12/20 at the time. Blockers were fixed one by one and re-verified on fresh frozen sets; old scores are not passed off as new ones.
- Compression blind test, 12 pairs / 48 images: posed, standing-still feel **1.083 → 0.625**, specified items **96/96**, extra limbs 0/48.
- Identity/style conflict set **34/40**, subset retest 8/8. We do not claim 40/40.
- Full known limits: [free-toolkit/已知局限.md](free-toolkit/已知局限.md) (Chinese).

## One-command install (Skill form)

```bash
npx skills add meatota/prompt-master
```

Or clone and install locally:

```bash
git clone https://github.com/meatota/prompt-master.git
cd prompt-master && ./install.sh
```

Prerequisites: `npx` needs Node.js; `install.sh` needs `sh` on macOS/Linux and installs to `~/.agents/skills` by default — use `./install.sh ~/.claude/skills` for Claude Code or `./install.sh ~/.codex/skills` for Codex. No git? Download the ZIP from the repo's **Code** menu, unzip, and run `./install.sh` inside. Then tell your agent: compile this brief with `prompt-master-twelve-rings`, then audit it with `prompt-master-audit`.

**No agent?** Paste the writer template into any chat model, then send your brief. Full steps, first-run acceptance checks, and FAQ: [QUICKSTART.en.md](QUICKSTART.en.md). Works fully offline after download; no account, no API key.

The two skills hand off through a fixed YAML contract ([example](skills/prompt-master-twelve-rings/contract/handoff-contract.yaml)): the writer registers locked items and self-reported completions; the audit checks conservation, contradictions, and the delivery decision item by item.

## The twelve rings

![Twelve rings structure](articles/images-en/structure-twelve-rings.png)

1 Expression → 2 Viewer Position → 3 Casting → 4 Scene / Outfit / Props → 5 Performance (situation first, then expression and gaze) → 6 Composition → 7 Lens Language → 8 Lighting → 9 Color → 10 Post-Processing → 11 Texture → 12 Series Narrative. For a series, fix the Ring-0 anchor first (expression, identity, outfit, palette locked across frames); per frame only situation, action, camera and light direction vary.

Method (Chinese): [free-toolkit/十二环方法.md](free-toolkit/十二环方法.md); 14 worked examples: [free-toolkit/examples/](free-toolkit/examples/README.md); writer template: [free-toolkit/写手提示词模板.md](free-toolkit/写手提示词模板.md); long-form article: [articles/twelve-rings-overview.en.md](articles/twelve-rings-overview.en.md).

## Boundaries: what the free edition includes

- **Includes:** the twelve-rings method, two skills, the YAML handoff contract, writer prompt template, 14 examples, known limits.
- **Excludes:** compiler code, lexicons, model weights, paid content. The compiler product is provided separately; the free edition works with any model you already have.
- Prompts only; no image generation. Your own image tool renders from the prompt.
- Image feels off? Check the [troubleshooting table](troubleshooting.en.md) and change only the ring that slipped.

## License and credit

- Framework and method documents: [CC BY 4.0](LICENSE-CC-BY-4.0.md).
- Examples, writer template and skill text: [MIT](LICENSE-MIT.md).
- Copyright **darou （大肉）**, with Susu. Third-party notices: [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
