# DouFlow Skills

让 WorkBuddy、OpenClaw（小龙虾）、Codex、Cursor、Claude Code 等 AI Agent 直接调用你本机的 **DouFlow 桌面客户端**：给 AI 一个抖音链接，它可以帮你下载视频、提取字幕；Pro 用户还可以一句话触发数字人成片。

国内用户可以重点看 **WorkBuddy** 和 **OpenClaw（小龙虾）**：它们更适合作为低门槛入口。你也可以通过飞书、企微、微信助手等聊天入口连接小龙虾，在手机上远程给电脑里的 DouFlow 下任务。

![DouFlow AI video creation screen](assets/douflow-video-home-1600x900.png)

> 本仓库不是独立下载器，也不是爬虫工具。
> 真实的视频下载、字幕识别、数字人成片都在 **DouFlow 客户端** 本机执行。使用前请先 [下载并登录 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)。

## 你可以直接对 AI 说

```text
帮我把这个抖音链接下载到本地：https://v.douyin.com/xxxx
```

```text
帮我把这个视频的字幕提取出来：https://v.douyin.com/xxxx
```

```text
把这个链接做成数字人口播成片：https://v.douyin.com/xxxx
```

前两个是免费入口能力；数字人成片需要 DouFlow 创作者通行证。

## 从一个想法到数字人成片

你不一定要先准备好脚本。想到一个视频点子时，可以直接在手机上打开小龙虾、WorkBuddy、飞书入口或其他 Agent 聊天入口，先和 AI 聊选题、标题和脚本。

```text
我想做一个关于“普通人如何用 AI 做短视频副业”的数字人口播视频，先帮我想 5 个选题。
```

选定方向后，让 AI 写脚本：

```text
用第 2 个方向，写一版 60 秒口播脚本，语气像短视频运营博主，开头要有钩子。
```

脚本确认后，再让 AI 调用 DouFlow：

```text
脚本可以，就用 DouFlow 一键做成数字人口播视频。
```

AI 负责和你一起把想法聊成脚本；DouFlow Skills 负责把确认后的脚本交给 DouFlow；DouFlow 客户端在电脑本机完成配音、数字人画面、画面匹配和剪辑导出。详见 [从想法到成片](recipes/idea-to-video.md)。

## 国内用户推荐入口

| 入口 | 适合谁 | 典型玩法 |
|------|--------|----------|
| **WorkBuddy** | 希望少配置、用国内产品生态的用户 | 在 WorkBuddy 里接入 DouFlow MCP / Skill，让 AI 调用本机 DouFlow |
| **OpenClaw（小龙虾）** | 想用手机聊天遥控电脑的用户 | 飞书、企微、微信助手等入口 → 小龙虾 → 本机 DouFlow |
| **Codex** | 使用 Codex 做自动化和本机工作流的用户 | 在 Codex 中安装 `douflow-agent` Skill 并接入 MCP |
| **Cursor / Claude Code** | 开发者、AI 工具重度用户 | 在 IDE / 终端 Agent 中直接调用 DouFlow MCP |

第三方工具的可用地区、免费额度和收费策略以各自官方说明为准。DouFlow Skills 只负责告诉这些 Agent 如何调用你本机的 DouFlow。

## 手机远程玩法

![手机远程触发 DouFlow 场景示意](assets/mobile-remote-workflow-1600x900.png)

典型链路是：

```text
手机飞书 / 企微 / 微信助手
-> WorkBuddy 或 OpenClaw（小龙虾）
-> 本机 MCP
-> DouFlow 桌面客户端
-> 下载视频 / 提取字幕 / 数字人成片 / 准备发布草稿
```

DouFlow 仍然只在你的电脑本机执行任务；不要把 DouFlow Agent 直接暴露到公网。

## 能力概览

| 能力 | 可用性 | 输出 |
|------|--------|------|
| 下载抖音视频 | 免费入口，按客户端账号额度执行 | 本机 MP4 文件 |
| 提取字幕 | 免费入口，每日额度以客户端显示为准 | 字幕文本、SRT/TXT 文件 |
| 一句话数字人成片 | Pro | 脚本、配音、数字人画面、剪辑导出的 MP4 |
| 发布草稿 / 博主采集 | 需在客户端开启对应 Skill | 浏览器草稿页、采集结果 |

免费能力的额度与账号策略以 DouFlow 客户端内显示为准。字幕额度用尽时，纯下载能力不消耗字幕额度。

## 3 步开始

1. [安装并登录 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)
2. 在 DouFlow **设置 → Agent / Skills 接入** 开启侦听，复制 **MCP 配置**
3. 在 WorkBuddy / OpenClaw（小龙虾）/ Codex / Cursor / Claude Code 中安装本仓库的 [`skills/douflow-agent/SKILL.md`](skills/douflow-agent/SKILL.md)，然后让 AI 跑一次自检：

```text
请调用 douflow_health_check 和 douflow_list_skills 检查 DouFlow 是否就绪。
```

更完整的流程见 [快速开始](docs/getting-started.md)。

## 推荐安装方式

如果你已经打开 DouFlow 客户端，优先使用客户端设置页里的 **复制给 AI 的 Skill 说明**。它会带上你本机真实的 MCP 配置路径，比 GitHub 公开版更省步骤。

开发者工具也可以从本仓库手动安装公开版：

```bash
git clone https://github.com/ntierj/douflow-skills.git
cd douflow-skills

# Claude Code
mkdir -p ~/.claude/skills/douflow-agent
cp skills/douflow-agent/SKILL.md ~/.claude/skills/douflow-agent/

# Cursor
mkdir -p ~/.cursor/skills/douflow-agent
cp skills/douflow-agent/SKILL.md ~/.cursor/skills/douflow-agent/

# Codex
mkdir -p ~/.codex/skills/douflow-agent
cp skills/douflow-agent/SKILL.md ~/.codex/skills/douflow-agent/
```

或使用可选安装脚本：

```bash
./install.sh claude
./install.sh cursor
./install.sh codex
```

## 截图与场景示意

这里包含真实 DouFlow 客户端截图，也包含用于说明链路的 AI 场景示意图。WorkBuddy、OpenClaw（小龙虾）和手机远程入口的示意图不代表第三方产品真实界面，重点是帮助用户快速理解接入方式。

| 场景 | 图片 |
|------|------|
| DouFlow 设置页复制 MCP 配置 | ![DouFlow Agent 设置页截图](assets/douflow-agent-settings-1600x900.png) |
| 手机聊天入口远程触发 DouFlow | ![手机远程触发 DouFlow 场景示意](assets/mobile-remote-workflow-1600x900.png) |
| OpenClaw（小龙虾）远程出片链路 | ![OpenClaw 小龙虾远程出片场景示意](assets/openclaw-xiaolongxia-workflow-1600x900.png) |
| WorkBuddy 接入 DouFlow Skills | ![WorkBuddy 接入 DouFlow Skills 场景示意](assets/workbuddy-douflow-workflow-1600x900.png) |
| Pro 一句话数字人成片入口 | ![DouFlow 一句话数字人成片入口截图](assets/douflow-video-home-1600x900.png) |

## 文档

| 路径 | 说明 |
|------|------|
| [docs/getting-started.md](docs/getting-started.md) | 从零跑通第一个下载任务 |
| [docs/install-workbuddy.md](docs/install-workbuddy.md) | WorkBuddy 安装说明 |
| [docs/install-openclaw.md](docs/install-openclaw.md) | OpenClaw（小龙虾）与手机远程说明 |
| [docs/install-codex.md](docs/install-codex.md) | Codex 安装说明 |
| [docs/install-cursor.md](docs/install-cursor.md) | Cursor 安装说明 |
| [docs/install-claude.md](docs/install-claude.md) | Claude Code 安装说明 |
| [mcp/README.md](mcp/README.md) | MCP 配置说明 |
| [recipes/](recipes/) | 想法成片、下载、字幕、一键成片场景示例 |
| [examples/](examples/) | REST 高级调试示例，不是新手主路径 |

## 重要说明

- DouFlow Agent 只监听 `127.0.0.1`，默认关闭，需要用户主动开启。
- MCP 主路径无需把 Token 写进配置；REST/curl 调试才需要从客户端复制 Agent Token。
- 发布类能力只准备平台草稿页，不会替用户点击最终发布按钮。
- 请遵守平台规则和版权要求，只处理你有权使用的内容。

## 相关链接

- [DouFlow 官网](https://douflow.top)
- [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)
- [从想法到成片](recipes/idea-to-video.md)
- [一键成片说明](recipes/one-click-video.md)

## License

[MIT](LICENSE)
