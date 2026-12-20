[中文](QUICKSTART.md) | [English](QUICKSTART.en.md)

# Quickstart: from download to first prompt in 5 minutes

The free edition produces prompts only; it does not generate images. You need one brief, any chat model (or an agent that supports Skills), and your own image tool. No account, no API key, no paid dependency. Everything reads and works offline after download.

## Route A: install as agent Skills (recommended)

Prerequisites: the `npx` route needs Node.js; the `install.sh` route needs `sh` on macOS/Linux (on Windows use Git Bash or Route B).

```bash
npx skills add meatota/prompt-master
```

Or clone and install (default target: `~/.agents/skills`):

```bash
git clone https://github.com/meatota/prompt-master.git
cd prompt-master && ./install.sh
```

If your agent reads Skills from another directory, pass it explicitly:

```bash
./install.sh ~/.claude/skills    # Claude Code
./install.sh ~/.codex/skills     # Codex
./install.sh /path/to/skills     # any other agent's skills directory
```

No git? Use **Code → Download ZIP** on the GitHub repo page, unzip, and run `./install.sh` inside the unzipped folder.

Verify: `ls ~/.agents/skills` (or the directory you passed) should show `prompt-master-twelve-rings` and `prompt-master-audit`, each with a `SKILL.md`. The Skills are self-contained: method and writer template ship inside each Skill's `references/`, so they keep working without the rest of the repo.

Uninstall: delete those two folders from your skills directory. Nothing else is written; no background process.

## Route B: no agent — paste into any chat model

1. Open the writer template (`free-toolkit/写手提示词模板.md`, Chinese) and paste it in full to your model (ChatGPT, Claude, DeepSeek, or a local Ollama model).
2. Send your brief, e.g. `One young woman waiting for someone in a cafe, vertical.`
3. You should get back: registered locked items, self-reported completions, a sectioned English prompt, and a negative prompt. Take the English prompt to your image tool.

## Route C: write it by hand

Read the method (`free-toolkit/十二环方法.md`, Chinese; the long-form article is in English at [articles/twelve-rings-overview.en.md](articles/twelve-rings-overview.en.md)), write one deliverable per ring, and assemble. The [14 worked examples](free-toolkit/examples/README.md) show what each ring hands over. When an image feels off, check the [troubleshooting table](troubleshooting.en.md) and change only the ring that slipped.

## First run: how to tell it worked

Brief: `One young woman waiting for someone in a cafe, vertical.`

A passing output includes at least:

- Locked items (one young woman / cafe / waiting / vertical) whose English forms appear verbatim in the final prompt;
- Self-reported completions (window-side table, empty chair, gaze toward the entrance) listed one by one and revocable;
- Final English prompt and negative prompt kept separate, with no reasoning pasted into the prompt body;
- The audit's three numbers reported separately: text conservation, delivery decision, image implementation ("not measured" if no image was generated).

If something is missing, send it back and re-run; do not silently edit locked items yourself.

## FAQ

- **`npx` not found**: Node.js is not installed. Install Node, or use `install.sh` / Route B.
- **Agent does not see the Skills**: confirm you installed into the directory your agent actually reads (see Route A), then restart the agent session.
- **`./install.sh` permission denied**: run `sh install.sh`, or `chmod +x install.sh` first.
- **Method only, no Skills**: Route C; every file works offline after download.
- **Image does not match the prompt**: check the [troubleshooting table](troubleshooting.en.md) first. For a long shot, state the subject's height ratio as a number in the brief; "long shot" alone will not hold the model back.
