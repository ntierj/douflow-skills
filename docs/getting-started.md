# 快速开始

从零到用 AI 下载第一个抖音视频，约 10 分钟。

## 前提

- macOS 或 Windows 电脑
- 已安装 [DouFlow 桌面客户端](https://douflow.top/download?utm_source=github&utm_medium=skills)
- 使用 Cursor、Claude Code 或 OpenClaw 等 AI Agent 工具

## 步骤

### 1. 安装并登录 DouFlow

从 [douflow.top/download](https://douflow.top/download?utm_source=github&utm_medium=skills) 下载安装包，打开 App 并登录账号。

> 本 Skills 仓库**不包含** App 安装包，只提供 AI 接入说明。

### 2. 开启 Agent 侦听

1. 打开 DouFlow **设置**
2. 进入 **Agent / Skills 接入**
3. 打开 **启用 Agent 侦听**
4. 勾选 **下载视频**、**提取字幕**（按需勾选其他 Skill）

### 3. 复制 MCP 配置

在同一页面点击 **复制 MCP 配置**，粘贴到你的 AI 工具：

| 工具 | MCP 配置位置 |
|------|--------------|
| Cursor | Settings → MCP |
| Claude Code | MCP 配置文件 |
| OpenClaw | MCP 设置 |

详见分工具文档：

- [install-cursor.md](install-cursor.md)
- [install-claude.md](install-claude.md)
- [install-openclaw.md](install-openclaw.md)

### 4. 安装 Skill 文件

从本仓库复制主 Skill 到 AI 工具的 skills 目录：

```bash
git clone https://github.com/ntierj/douflow-skills.git
cd douflow-skills

# Claude Code
mkdir -p ~/.claude/skills/douflow-agent
cp skills/douflow-agent/SKILL.md ~/.claude/skills/douflow-agent/

# Cursor
mkdir -p ~/.cursor/skills/douflow-agent
cp skills/douflow-agent/SKILL.md ~/.cursor/skills/douflow-agent/
```

或让 AI 读取 GitHub 上的 `skills/douflow-agent/SKILL.md` 并自行安装。

### 5. 自检

对 AI 说：

> 请调用 douflow_health_check 和 douflow_list_skills 检查 DouFlow 是否就绪。

应看到 `agent_enabled=true`，且下载/字幕 Skill 为 `enabled=true`。

### 6. 第一次下载

对 AI 说：

> 帮我把 https://v.douyin.com/xxxx 下载到本地

成功后会返回本机 MP4 路径。

## 下一步

- [下载视频场景](../recipes/download-video.md)
- [提取字幕场景](../recipes/extract-subtitle.md)
- [一键成片（Pro）](../recipes/one-click-video.md) — 跟 AI 说一句话，数字人自动成片
- [排错](troubleshooting.md)
