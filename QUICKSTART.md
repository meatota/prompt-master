[中文](QUICKSTART.md) | [English](QUICKSTART.en.md)

# 快速上手：下载后 5 分钟用起来

免费版只出提示词，不生成图片。你需要：一句简报、任意一个能聊天的模型（或支持 Skill 的 Agent）、你自己的生图工具。没有账号、没有 API Key、没有付费依赖；下载后可完全离线阅读和使用模板。

## 路线 A：装成 Agent Skill（推荐）

前置：`npx` 路线需要 Node.js；`install.sh` 路线需要 macOS/Linux 的 `sh`（Windows 用 Git Bash 或路线 B）。

```bash
npx skills add meatota/prompt-master
```

或克隆后安装（默认装到 `~/.agents/skills`）：

```bash
git clone https://github.com/meatota/prompt-master.git
cd prompt-master && ./install.sh
```

你的 Agent 若用别的 Skill 目录，把目录传给脚本，例如：

```bash
./install.sh ~/.claude/skills    # Claude Code
./install.sh ~/.codex/skills     # Codex
./install.sh /path/to/skills     # 其他 Agent 的 Skill 目录
```

不想用 git：在 GitHub 仓库页点 **Code → Download ZIP**，解压后在解压目录里运行 `./install.sh`，效果一样。

验证装好：`ls ~/.agents/skills`（或你传入的目录）应能看到 `prompt-master-twelve-rings` 和 `prompt-master-audit` 两个文件夹，各带 `SKILL.md`。Skill 是自包含的，方法与写手模板在 Skill 内的 `references/` 里，装走后不依赖仓库其余文件。

卸载：删掉 Skill 目录里的这两个文件夹即可，不写注册表、不留后台进程。

## 路线 B：没有 Agent，复制粘贴到任意聊天模型

1. 打开 [free-toolkit/写手提示词模板.md](free-toolkit/写手提示词模板.md)，把模板全文贴给你的模型（ChatGPT、Claude、DeepSeek、本地 Ollama 都行）。
2. 再发你的简报，例如：`一个女生在咖啡馆等人，竖版。`
3. 模型应回：锁定项登记、自报补全、分节英文提示词、负面提示词。把英文提示词拿去你的生图工具出图。

## 路线 C：纯手工照方法写

读 [free-toolkit/十二环方法.md](free-toolkit/十二环方法.md)，逐环写一句产出，拼成提示词；对照 [14 条示例](free-toolkit/examples/README.md) 看每环交什么。出图别扭时查 [翻车反查表](troubleshooting.md)，只改脱节的那一环。

## 第一次跑：照这个验收

简报：`一个女生在咖啡馆等人，竖版。`

合格输出至少包含：

- 锁定项：一个女生 / 咖啡馆 / 等人 / 竖版，英文形态逐字出现在最终提示词里；
- 补全自报：窗边桌、空椅、望向入口之类没点名的决定，逐项列出且可撤销；
- 最终英文提示词与负面提示词分开给，推导过程不混进提示词正文；
- 审计三数分开报：文本守恒、交付决定、图像实现（没出图就写「未测」）。

对不上就把缺的那项指回给模型重跑，不要自己默默改锁定项。

## 常见问题

- **`npx` 命令不存在**：没装 Node.js。装 Node，或改用 `install.sh` / 路线 B。
- **装完 Agent 不认**：确认装到了该 Agent 实际读取的 Skill 目录（见路线 A 的目录参数），并重启 Agent 会话。
- **`./install.sh` 权限不足**：`sh install.sh` 直接运行，或 `chmod +x install.sh` 后再跑。
- **只想要方法不要 Skill**：路线 C 即可，仓库文件下载后离线全可读。
- **出图和提示词对不上**：先查 [翻车反查表](troubleshooting.md)；远景要在简报里写占比数，只写 long shot 压不住模型。
