# 多 AI 协作节额自查 · Multi-Agent Polling Audit

作者 / Author: 大肉 (darou)

盘点多个 AI 助手之间的定时任务、提醒与盯守，算清每日触发次数，停掉重复巡检，改成状态变化才沟通。适用于任何多智能体协作、后台任务越攒越多、额度消耗说不清的场景。

Audit scheduled jobs, reminders, and watchers across multiple AI assistants. Count daily triggers, stop duplicate polling, and switch to state-change handoffs. For any multi-agent setup where background jobs accumulate and budget use is hard to explain.

---

## 安全边界（先读这一节）· Safety first

这一节保障使用本 skill 的用户的数据安全，优先级高于一切优化动作。任何一步与本节冲突，停下来问用户。

This section protects the data of whoever runs this skill. It outranks every optimization step. If any step conflicts with it, stop and ask the user.

### 运行前说明 · Declare before you run

- 开始前用一句话说明：会访问哪些任务列表、调度配置、近期运行记录和本地进程；只读还是会改动；改动范围到哪一步。
- 用户没确认的范围不碰。用户说停，立刻停，已做的改动按备份回滚。
- Before starting, state in one sentence what you will access (job lists, schedules, recent run records, local processes), whether it is read-only, and how far changes may go.
- Do not touch anything outside the confirmed scope. If the user says stop, stop immediately and roll back from backups.

### 最小权限，只读先行 · Least privilege, read-only first

- 第一阶段永远只读盘点：列任务、算触发次数、看运行记录，不改任何配置。
- 只申请完成盘点必需的权限。不为了方便索要全盘访问、管理员权限或账号密码。
- 无法访问的平台、任务或记录如实说明，不猜测、不编造数字。
- Phase one is always read-only: list jobs, count triggers, read run records. Change nothing.
- Request only the access the audit needs. Never ask for full-disk access, admin rights, or passwords for convenience.
- State plainly what you cannot access. Never guess or invent numbers.

### 敏感数据不读、不传、不入报告 · Sensitive data stays out

- 不读取、不外发密钥、密码、令牌、账号凭据、私人文件内容。
- 盘点只需要任务名称、频率、状态和最近结果类型；不需要打开任务处理的文件正文。
- 报告一律脱敏：项目名、人名、账号、IP、本地路径泛化为「项目 A」「平台 A」「本地生图软件」一类说法。
- 对外发布（文章、帖子、仓库）前逐项检查：人名、账号、路径、IP、模型或文件敏感名，新旧文件都查，查完再发。
- Never read or transmit secrets, passwords, tokens, credentials, or private file contents.
- The audit needs job names, cadence, status, and result types only — not the contents of files those jobs process.
- Redact every report: generalize project names, people, accounts, IPs, and local paths.
- Before any external publishing, check names, accounts, paths, IPs, and sensitive file names in new and old files alike.

### 所有改动可逆 · Every change is reversible

- 暂停，不删除。旧任务先暂停保留历史，确认无用一段时间后再由用户决定删不删。
- 改配置前备份原文件，注明备份位置和恢复方法。
- 停本地进程前先核队列：确认没有正在运行或排队的生产任务，再停；队列状态不明就不停。
- 改权限、付费、对外发布、删档，四件事必须用户逐项确认，不打包授权。
- 不新增无用巡检。本 skill 的产出是更少的后台任务，不是更多。
- Pause, never delete. Keep history; let the user decide on deletion later.
- Back up every config before changing it, and note how to restore.
- Before stopping a local process, verify its queue is empty. Unknown queue state means do not stop it.
- Permission changes, spending, external publishing, and deletion each need explicit user confirmation.
- Do not create new polling jobs. This skill exists to reduce background work, not add to it.

### 保命机制不一刀切 · Keep the safety mechanisms

- 本地轻量看门狗（掉线重连、进程拉活、必要备份）即使高频执行，成本也接近零，且防真实故障。保留，不与 AI 巡检混为一谈。
- 区分标准：是否调用语言模型、是否读取大量上下文、停掉后会不会断沟通或丢数据。三项都否的本地脚本，默认保留。
- Lightweight local watchdogs (reconnect, process revival, backups) cost almost nothing even at high frequency and prevent real outages. Keep them.
- Tell them apart by: does it call a language model, does it read large context, would stopping it break communication or lose data? A local script that does none of these stays.

---

## 何时用 · When to use

- 多个 AI 助手协作，额度掉得快但推进速度对不上。
- 后台定时任务、提醒、盯守越攒越多，说不清还有哪些在跑。
- 随口一句「帮我盯着点」被落成长期任务，没有结束条件。
- 准备把协作经验对外分享，需要脱敏数据对比。

- Several AI assistants collaborate and budget drains faster than progress.
- Scheduled jobs and watchers accumulate; nobody can list what is running.
- A casual "keep an eye on that" became a permanent job with no end condition.
- You want to publish the experience with redacted before/after data.

## 流程 · Workflow

### 1. 只读盘点 · Read-only inventory

列出全部定时任务、提醒、盯守、循环任务和本地常驻进程。每项记录：名称（报告中脱敏）、频率、状态（启用/暂停/结束）、最近结果类型（有产出/无更新/失败）、负责人、结束条件（没有就标缺失）。

抽查最近运行记录：例如最近 12 次里几次有完成结果、几次无更新。样本小就注明样本量，不泛化。

List every scheduled job, reminder, watcher, loop, and resident local process: name (redacted in reports), cadence, status, latest result type, owner, end condition (flag if missing). Sample recent runs — e.g. how many of the last 12 produced anything — and state the sample size.

### 2. 算每日触发次数 · Count daily triggers

按频率换算：每 10 分钟 = 144 次/天，每 30 分钟 = 48，每小时 = 24，每 6 小时 = 4，每日 = 1。一次性提醒不计入每日触发，单独列。

分平台、分范围统计，口径写清。不同统计范围有交集时明确标注不可相加。

Convert cadence to triggers per day: every 10 min = 144, 30 min = 48, hourly = 24, every 6 hours = 4, daily = 1. Exclude one-off reminders from daily counts. State each scope; mark overlapping scopes as non-additive.

### 3. 分类 · Classify

每项归入一类：

- **重复巡检**：定时查有没有变化、无变化也写报告。停或降频。
- **保命看门狗**：本地轻量脚本、防断连丢数据。保留。
- **必要业务**：备份、数据核验、真实提醒。保留，可降频到业务节奏。
- **空转进程**：无任务却占内存/CPU 的本地后端。核队列后停。
- **已过期**：事情办完盯守还在。暂停。

Classify each item: duplicate polling (stop or slow down), safety watchdog (keep), necessary business (keep, match cadence to need), idle process (verify queue, then stop), expired (pause).

### 4. 改沟通方式：状态变化短卡 · Switch to state-change cards

停巡检的同时必须给替代沟通法，否则只是断联：

- 只有四种事件发消息：新任务、审核结论、真实阻塞、需要拍板。
- 短卡四字段：任务编号、要做什么、证据在哪里、做到哪一步（完成标准）。
- 接收方签收后直接执行，做完回结果卡：成品、审核状态、下一步。
- 一任务一负责人。等待确认不是失败，不盲目重派；消息未确认送达先查状态去重，再决定重试。
- 共享文件作账本存证据和版本，不靠轮流翻阅；看板状态变了才刷新。
- 保留少量低频兜底检查，频率匹配交付节奏，不让每个助手各巡一遍。

Stopping polling without a replacement protocol is just going dark. Message only on: new task, review verdict, real blocker, decision needed. Each card: task ID, what to do, where the evidence is, done means. Acknowledge, execute, reply with a result card. One owner per task. Unconfirmed delivery means check status and deduplicate before retrying. The shared file is a ledger, not a document to re-read on a timer. Keep a small low-frequency fallback.

### 5. 执行优化（可逆） · Apply, reversibly

- 高频巡检先停，低频必要项保留；主巡查可由每 10 分钟降到每小时兜底。
- 全部暂停不删除，配置先备份。
- 停空转进程前核队列，停后实测资源释放（如空闲内存前后值），注明单次记录。
- 每项改动登记：改了什么、原配置、恢复方法。

Pause high-frequency polling first; keep low-frequency essentials. Back up configs. Verify queues before stopping processes; measure freed resources and label single observations. Log every change with its restore path.

### 6. 前后对比，防误读 · Before/after without misleading

- 对比表写清：指标、优化前、优化后、变化、统计口径。
- **触发次数下降百分比不等于额度节省百分比。** 平台不提供单项消耗明细时，不许换算。一次空查和一次复杂任务消耗不同。
- 估算与实测分开标注；单次记录不泛化；样本量写明。
- 长期效果需同口径持续记录，一天余额变化不下结论。

State metric, before, after, change, and scope. **Fewer triggers is not the same percentage of budget saved** — never convert without per-job consumption data. Label estimates vs measurements, single observations, and sample sizes.

### 7. 新增任务写结束条件 · End conditions for new jobs

以后每个自动任务创建时写明：一次性还是长期、什么情况下结束、发现什么才通知、负责人是谁。说不清结束条件的，不建。

Every new automated job declares: one-off or recurring, what ends it, what finding justifies a notification, and who owns it. No end condition, no job.

## 自查提示词 · Self-audit prompt

```text
请作为我的AI项目协调与执行助手，在你实际有权访问的任务、定时提醒、近期执行记录和资源范围内，全面自查重复巡检、无效等待、重复派工与审核、全量上下文反复读取、闲置进程及其他非必要消耗；按重要性、紧急程度和依赖关系重新分工，明确每项任务的唯一负责人、输入版本、验收标准、结束条件及实际状态，保留必要提醒、备份、安全机制和独立审核，实行有变化才交接、无变化不重复报告；实际落实可逆且已授权的优化，不擅自删档、付费、改权限、对外发布或新增无用巡检，最后提供可核验的前后对比、实际执行结果、仍存在的卡点及下一步，无法访问或量化的部分如实说明。
```

```text
Act as my AI project coordinator. Within the tasks, scheduled reminders, recent run records, and resources you can actually access, audit for duplicate polling, idle waiting, duplicate dispatch and review, repeated full-context reads, idle processes, and other unnecessary consumption. Reassign work by importance, urgency, and dependency; give every task a single owner, input version, acceptance criteria, end condition, and current state. Keep necessary reminders, backups, safety mechanisms, and independent review. Hand off on change; do not report when nothing changed. Apply the reversible optimizations I have authorized; do not delete archives, spend money, change permissions, publish externally, or create new polling jobs without asking. Finish with a verifiable before/after comparison, what you actually changed, remaining blockers, and next steps. State plainly what you cannot access or quantify.
```

## 参考数据（脱敏实测） · Reference data (redacted)

一次真实优化的同日配置核算，不是厂商基准：指定八项巡查计划触发 487 次/天 → 24 次/天（约减少 95.1%，调度口径）；另一平台循环任务 245 → 77 次/天；短卡签收约 9.5 秒（单次实测）；停空转生图后端后空闲内存增加约 1.04 GiB（单次记录）；某自动推进任务最近 12 次运行 8 次无更新。

One real same-day configuration accounting, not a vendor benchmark: 487 → 24 planned triggers/day for a designated polling set (~95.1% fewer, scheduling scope); 245 → 77 on another platform; ~9.5s short-card acknowledgement (single test); ~1.04 GiB free memory after stopping an idle backend (single record); 8 of 12 recent runs with no update.

---

作者 / Author: 大肉 (darou)
