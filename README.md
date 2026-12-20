[中文](README.md) | [English](README.en.md)

# Prompt Master · 提示词大师（免费版）

![摄影链路十二环：先定表达，再定光](articles/images-zh/cover.png)

**一句话，说清你想要什么图；它帮你写成 AI 生图工具能照着画的提示词。**

给用 AI 出图的人：单张好看、一做系列就崩，脸每张不一样，衣服细节总丢，改一处全图跟着变——这个项目治的就是这些毛病。

- **你输入**：一句大白话，比如「一个女生在咖啡馆等人，竖版」。
- **你得到**：一份写好的英文提示词（拿去你的生图工具出图），外加一张清单：你点名要的东西有没有被改动、它替你补了哪些决定。
- **和提示词合集的区别**：合集给你现成句子抄，换个题材就不好使；这里给的是一套写提示词的顺序，任何题材都能照着走。你点名的东西一字不动，没点名的它补上并告诉你补了什么，不偷偷改。

方法叫「摄影链路十二环」，口号是**先定表达，再定光**：先想清这张图要说什么，再决定光线、构图这些技术的事。下面慢慢讲。

| 清晨 | 午后 | 黄昏 |
|---|---|---|
| ![清晨](articles/images-zh/demo-morning.png) | ![午后](articles/images-zh/demo-afternoon.png) | ![黄昏](articles/images-zh/demo-dusk.png) |

同一表达、同一人物，只换光：这就是十二环要保住的一致性。

## 实测数字（不粉饰）

- 配套编译器主线 **670 个测试全过**（skipped=1，2026-12-20 实跑）。编译器代码不在免费版内，见下「边界」。
- 冻结考试 20 题：文本守恒 **63/65**，图像抽样指定项 **17/17**，当时自动交付能过 12/20——卡点已逐项修复并用新冻结集复验，不拿旧分冒充新分。
- 压缩盲评 12 对 48 张图：站桩感 **1.083 → 0.625**，指定项 **96/96**，多余肢体 0/48。
- 身份/风格冲突集 **34/40**，子集复测 8/8。不写 40/40。
- 已知局限全量公开：见 [free-toolkit/已知局限.md](free-toolkit/已知局限.md)。

## 一键安装（Skill 形态）

```bash
npx skills add meatota/prompt-master
```

或克隆后本地安装：

```bash
git clone https://github.com/meatota/prompt-master.git
cd prompt-master && ./install.sh
```

前置：`npx` 需要 Node.js；`install.sh` 需要 macOS/Linux 的 `sh`，默认装到 `~/.agents/skills`，Claude Code 用 `./install.sh ~/.claude/skills`，Codex 用 `./install.sh ~/.codex/skills`。不想用 git 可在仓库页 **Code → Download ZIP** 解压后运行。装完对你的 Agent 说：用 `prompt-master-twelve-rings` 把这句简报编译成提示词，再用 `prompt-master-audit` 审一遍。

**没有 Agent 也能用**：把[写手提示词模板](free-toolkit/写手提示词模板.md)全文贴给任意聊天模型，再发简报即可。完整步骤、第一次验收标准和常见问题见 [QUICKSTART.md](QUICKSTART.md)。下载后可完全离线使用，无账号、无 API Key。

两个 Skill 用固定 YAML 契约交接（[示例契约](skills/prompt-master-twelve-rings/contract/handoff-contract.yaml)）：写手登记客户锁定项与自报补全，审计逐项核对守恒、矛盾与交付决定。

## 十二环

![十二环结构图](articles/images-zh/structure-twelve-rings.png)

1. 表达 → 2. 观者位置 → 3. 选角 → 4. 场景/服装/道具 → 5. 模特表达（Performance：先情境，后表情视线）→ 6. 构图 → 7. 镜头语言 → 8. 布光 → 9. 色彩 → 10. 后期 → 11. 质感 → 12. 组图叙事。组图先定第 0 环全局锚点（表达/身份/服装/色板整组锁），单张只变情境、动作、机位与光向。

完整方法：[free-toolkit/十二环方法.md](free-toolkit/十二环方法.md)；14 条完整示例：[free-toolkit/examples/](free-toolkit/examples/README.md)；写手模板：[free-toolkit/写手提示词模板.md](free-toolkit/写手提示词模板.md)；长文：[articles/twelve-rings-overview.zh.md](articles/twelve-rings-overview.zh.md)。

## 边界：免费版包含什么、不包含什么

- **包含**：十二环方法、两个 Skill、YAML 交接契约、写手提示词模板、14 条示例、已知局限。
- **不包含**：编译器代码、词库、模型权重、付费内容。自动写环与编译器成品另行提供；免费版拿手边任意模型就能照着用。
- 只出提示词，不生成图片；图片由你自己的生图工具按提示词出。
- 出图别扭先查[翻车反查表](troubleshooting.md)，只改脱节的那一环。

## 许可与署名

- 框架与方法文档：[CC BY 4.0](LICENSE-CC-BY-4.0.md)。
- 示例集、写手模板与 Skill 文本：[MIT](LICENSE-MIT.md)。
- 著作权归 **大肉 darou**，素素协作。第三方声明见 [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)。
