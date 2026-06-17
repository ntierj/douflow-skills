# 快速开始

从零到让 AI 下载第一个抖音视频，通常需要 5 到 10 分钟。

## 你需要准备

- macOS 或 Windows 电脑
- 已安装并登录 [DouFlow 桌面客户端](https://douflow.top/download?utm_source=github&utm_medium=skills)
- 一个支持 MCP / Skills 的 AI Agent 工具，例如 WorkBuddy、OpenClaw（小龙虾）、Codex、Cursor、Claude Code

## 推荐路径 A：国内低门槛入口

如果你的客户主要在中国，建议优先从这两个入口开始：

| 入口 | 适合场景 | 说明 |
|------|----------|------|
| WorkBuddy | 希望少配置、使用国内产品生态 | 将 DouFlow MCP / Skill 接入 WorkBuddy，让 AI 调用本机 DouFlow |
| OpenClaw（小龙虾） | 想用手机聊天遥控电脑 | 飞书、企微、微信助手等聊天入口连接小龙虾，再由小龙虾调用本机 DouFlow |

典型远程链路：

```text
手机聊天入口
-> WorkBuddy 或 OpenClaw（小龙虾）
-> 本机 DouFlow MCP
-> DouFlow 桌面客户端执行任务
```

这种方式适合运营、直播、电商、短视频团队：人在手机上发一句话，电脑上的 DouFlow 执行下载、字幕、成片或草稿准备。

## 典型玩法：想到点子，手机上聊完脚本，再让 DouFlow 成片

你可以先不准备脚本，直接在手机上的小龙虾、WorkBuddy 或飞书入口里和 AI 聊：

```text
我想做一个关于“普通人如何用 AI 做短视频副业”的数字人口播视频，先帮我想 5 个选题。
```

选题确定后：

```text
用第 2 个方向，写一版 60 秒口播脚本，语气像短视频运营博主。
```

脚本确认后：

```text
脚本可以，就用 DouFlow 一键做成数字人口播视频。
```

这时 AI 会调用 DouFlow Skills，把确认后的脚本交给电脑上的 DouFlow 客户端执行成片。完整示例见 [从想法到成片](../recipes/idea-to-video.md)。

## 推荐路径 B：从 DouFlow 客户端复制配置

这是最省事的方式，因为客户端会给出你本机真实路径。

1. 打开 DouFlow 客户端并登录
2. 进入 **设置 → Agent / Skills 接入**
3. 打开 **启用 Agent 侦听**
4. 勾选你要开放给 AI 的能力，例如 **下载视频**、**提取字幕**
5. 点击 **复制 MCP 配置**，粘贴到 AI 工具的 MCP 设置
6. 点击 **复制给 AI 的 Skill 说明**，发给 AI，让它持久化安装

如果你使用 WorkBuddy 或 OpenClaw（小龙虾），就把 MCP 配置和 Skill 说明粘贴到它们对应的 MCP / Skill 设置中。第三方平台的入口名称可能会变化，以它们当前界面为准。

安装完成后，对 AI 说：

```text
请调用 douflow_health_check 和 douflow_list_skills 检查 DouFlow 是否就绪。
```

应看到 `agent_enabled=true`，且目标能力为 `enabled=true`。

## GitHub 手动安装

如果你从 GitHub 安装公开版 Skill，可以这样做：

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

然后仍然需要回到 DouFlow 客户端，复制 **MCP 配置** 到你的 AI 工具。Skill 文件只告诉 AI 怎么用 DouFlow；MCP 配置才让 AI 真正拥有可调用工具。

## 第一次下载

自检通过后，对 AI 说：

```text
帮我把 https://v.douyin.com/xxxx 下载到本地
```

成功后，AI 会返回本机 MP4 路径。你也可以继续让 AI 提取字幕：

```text
帮我把刚才那个视频的字幕也提取出来。
```

## MCP 配置位置

| 工具 | 常见位置 |
|------|----------|
| WorkBuddy | MCP / Skills 设置入口，按当前 WorkBuddy 界面添加 |
| OpenClaw（小龙虾） | OpenClaw MCP / Skill 设置 |
| Codex | 按当前 Codex MCP 配置方式添加 |
| Cursor | Settings → MCP |
| Claude Code | Claude Code MCP 配置文件 |

分工具说明：

- [WorkBuddy 安装说明](install-workbuddy.md)
- [OpenClaw（小龙虾）安装说明](install-openclaw.md)
- [Codex 安装说明](install-codex.md)
- [Cursor 安装说明](install-cursor.md)
- [Claude Code 安装说明](install-claude.md)

## 下一步

- [用 AI 下载抖音视频](../recipes/download-video.md)
- [用 AI 提取字幕](../recipes/extract-subtitle.md)
- [从想法到数字人成片](../recipes/idea-to-video.md)
- [一句话数字人成片](../recipes/one-click-video.md)
- [排错](troubleshooting.md)
