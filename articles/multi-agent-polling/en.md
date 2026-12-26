# Stop Letting Your AI Agents Poll Each Other

*A field note from running a multi-agent project, and auditing where the budget actually went.*

I run a long-running creative project with several AI assistants: one coordinates, one writes and designs, one verifies technical feasibility, others handle research and first-pass review. The idea was simple — a small team, each with a specialty.

After a while, one thing stood out: **usage was draining much faster than progress was accumulating.**

So I audited the background jobs. The biggest surprise was not the work itself. It was this:

> A large share of the budget was being spent on agents checking whether other agents had done anything.

## The anti-pattern: scheduled check-ins between agents

The original setup was polling. Every ten minutes, one assistant would scan a shared folder, another assistant's workspace, and the handoff log to see if anything had changed. Another assistant did the same in the opposite direction. After checking, they would often update a registry, refresh a dashboard, or file a short report saying, in effect, "no change."

Imagine every department in a company calling every other department every ten minutes to ask, "Any updates?" — then writing up the call in a daily report. The actual work does not increase. The communication overhead does.

Worse, most of these jobs were never designed as a system. They accumulated. Someone says "keep an eye on that," an assistant turns it into a recurring check, the original need passes, and the check keeps running because nobody gave it an end condition. Multiply that by weeks of casual instructions and you get a fleet of watchers nobody can fully enumerate.

One concrete sample: the last 12 runs of an auto-advance job contained 4 completed results and **8 runs marked "no update."** That sample does not prove every empty run costs the same — but it is more than enough reason to audit your scheduled jobs.

## The fix: speak on state change, not on schedule

We replaced polling with a deliberately boring protocol:

**A change triggers a message. No change triggers nothing.**

Only four events justify a message: a new task, a review verdict, a real blocker, or a decision the human needs to make. Each message is a short card with exactly four fields:

- **Task ID** — unique, versioned, so nothing runs twice.
- **What to do** — this step only, not a restatement of the whole project.
- **Where the evidence is** — files, versions, verdicts, diffs.
- **Done means** — acceptance criteria, current state, and whether there is a next step.

The receiver acknowledges and starts. When finished, it replies with a result card: deliverable, review status, next step. One task, one owner. "Waiting for confirmation" is a state, not a failure — it is never a reason to blindly re-dispatch the same task.

The shared handoff file still exists, but its job changed: it is the ledger — evidence, versions, audit trail — not a document every agent re-reads every few minutes. The project dashboard refreshes only when state actually changes.

Not every platform can message another reliably, so we kept a small number of low-frequency fallback checks. If a message is not confirmed delivered, we check its status and deduplicate before retrying, instead of submitting a duplicate task.

![Cover](en/01-cover.svg)

![The numbers](en/02-data.svg)

## What changed, in numbers

These figures come from one day's actual job list, schedules, run records, and one short-card test. Project, account, task, and file names are redacted.

| Metric | Before | After | Notes |
|---|---:|---:|---|
| Platform A: planned triggers for a designated set of 8 polling/daily jobs | 487 / day | 24 / day | ~95.1% fewer. Seven jobs paused; the main project check went from every 10 minutes to hourly. (144×3 + 48 + 4 + 3 → 24) |
| Platform B: planned triggers for enabled recurring jobs | 245 / day | 77 / day | ~68.6% fewer. Three loops paused, one coordination job slowed; necessary data checks kept. One-off reminders excluded. |
| Platform B: all historical scheduled jobs | 77 total, 7 enabled | 77 total, 4 enabled | 36 paused, 37 ended. History kept, nothing deleted. |
| Cross-platform coordination for the main project | 192 / day | 96 / day | Nominally halved. This row overlaps the rows above — do not add them together. |
| One short-card acknowledgement | Up to ~10 min to even notice (estimated from the polling interval) | ~9.5 seconds | Single real test, message to acknowledgement. Not a latency guarantee. |
| Local free memory | 43,457 free pages | 111,474 free pages | Same machine, 16 KiB pages: ~1.04 GiB freed after stopping an idle image-generation backend. Single before/after record. |

Read the percentages carefully: **they describe scheduling frequency, not saved model budget.** No platform here reports per-poll consumption, and an empty check does not cost the same as a complex generation task. Anyone who turns "95% fewer wake-ups" into "95% cheaper" is selling you something.

What we can honestly claim: high-frequency wake-ups dropped sharply, the duplicate polling stopped, and in a real test a handoff no longer waited for the next scheduled check. How much budget this saves over months needs comparable task volume and sustained measurement. One day of balance-watching proves nothing.

![Field evidence](en/03-evidence.svg)

## Polling is not the only leak

Four quieter forms of waste showed up in the same audit:

1. **Re-reading the whole project.** If only one message and two files changed, do not stuff the entire project history back into context. Reviewed material does not need re-reviewing unless a change affects the conclusion.
2. **Duplicate work dressed up as diligence.** Three agents writing the same plan, or independently verifying the same mechanical number, is not quality. Assign one owner per task; reuse results.
3. **Confusing review with repetition.** Independent review is non-negotiable — but each reviewer should check a different thing. Creative quality, technical feasibility, and final acceptance are three different questions, not the same calculation done three times.
4. **Building ahead of need.** If a scene is not in the current shot list, it does not need fine modeling today. Spend on what ships next.

And one distinction worth keeping: **an AI polling job is not the same as a local watchdog.** A lightweight script that reconnects a dropped link every minute costs almost nothing and prevents real outages. An idle GPU backend holding a gigabyte of memory for no task is the opposite. Audit them differently; do not blanket-delete reliability mechanisms, and check the queue before killing any process.

![The fix](en/04-flow.svg)

## If I were setting this up from scratch

Three layers, in this order:

1. **Immediate handoff** — short cards with unique IDs, sent on state change.
2. **Low-frequency fallback** — light checks only for undelivered messages, missed handoffs, or genuine wait conditions, at a cadence matched to delivery rhythm. Not every agent gets its own patrol.
3. **Shared record** — decisions, versions, verdicts, and blockers, traceable, without copying private conversations or refreshing unchanged data.

Every new automated job should declare: one-off or recurring, what ends it, and what finding is worth a notification. Review old jobs regularly; pause before deleting, so a mistaken cleanup is reversible.

## Running several AIs as one team

A few operating rules that survived contact with a real project:

- **Humans set goals, a coordinator runs the process, specialists own their craft.** The coordinator manages dependencies, dispatch, acknowledgement, conflicts, and release gates — and does not redo everyone's work.
- **Schedule by dependency, not by nagging.** Split the project into independently verifiable stages with explicit inputs, outputs, and pass conditions. Independent work runs in parallel; a failed gate does not get quietly waved downstream.
- **One shared version of the facts.** Every task has an ID, owner, input version, dependencies, output, and acceptance state. "Sent," "acknowledged," "statically checked," and "accepted" are four different states.
- **Review independently, not identically.** Deterministic checks (counts, hashes, dimensions, duplicates) go to scripts. Judgment calls (taste, narrative, risk) go to capable models. Unverified stays labeled unverified, deadline or not.
- **Write rules for resources, failure, and permission too.** Shared hardware gets a queue. Generation gets a budget and acceptance criteria before it starts. A timeout means "confirm whether it was submitted," not "submit again." Cross-platform outsourcing gets only the data the task needs. Publishing and spending stay human decisions.

Judge the team by three numbers: **acceptance rate of real deliverables, acknowledgement-to-delivery time, and budget plus rework per accepted result.** Not by how fast it replies, and definitely not by how many status reports it produces.

## A self-audit prompt you can steal

Paste this into whichever assistant manages your tasks:

```text
Act as my AI project coordinator. Within the tasks, scheduled reminders, recent run records, and resources you can actually access, audit for duplicate polling, idle waiting, duplicate dispatch and review, repeated full-context reads, idle processes, and other unnecessary consumption. Reassign work by importance, urgency, and dependency; give every task a single owner, input version, acceptance criteria, end condition, and current state. Keep necessary reminders, backups, safety mechanisms, and independent review. Hand off on change; do not report when nothing changed. Apply the reversible optimizations I have authorized; do not delete archives, spend money, change permissions, publish externally, or create new polling jobs without asking. Finish with a verifiable before/after comparison, what you actually changed, remaining blockers, and next steps. State plainly what you cannot access or quantify.
```

If a platform can only chat and cannot see your job list or control local processes, it should say which parts are advice and which parts it actually executed. A plan is not a result.

## The takeaway

The real lesson was not a trick to make budget last longer. It was this: **when several AIs form a team, the communication protocol itself needs designing.**

Multi-agent collaboration should not degenerate into multi-agent surveillance. What it needs is immediate handoff, clear ownership, reliable evidence, and review that checks different things.

Spend the budget on creation, reasoning, design, and execution — not on an endless chorus of "any updates?"

If you run more than one AI on a project, open your scheduled-jobs list and ask one question: *when did this check last discover a change that mattered?* If you cannot remember, that job is your first optimization.

---

*Redacted field notes from a real collaboration setup. Scheduling figures are one day's configuration accounting, not a vendor benchmark. The short-card timing and memory figures are single observations and should not be generalized across devices, models, or workloads.*

*By darou （大肉）*


---

[中文版](zh.md)
