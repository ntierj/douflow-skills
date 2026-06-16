# DouFlow Skills

在 **Claude / Cursor / OpenClaw** 里用自然语言 **免费下载抖音视频、提取字幕**。

> **本仓库是 AI 接入说明，不是独立下载工具。**  
> 使用前请先 [安装 DouFlow 桌面客户端](https://douflow.top/download?utm_source=github&utm_medium=skills) 并登录。

DouFlow Skills 教 AI 如何调用本机 DouFlow App 的能力。真正的下载、字幕识别、成片制作均在 **DouFlow 客户端** 内执行。

## 免费能力

| 能力 | 说明 |
|------|------|
| **下载视频** | 抖音链接 → 本机无码 MP4 |
| **提取字幕** | AI 语音识别生成字幕（每日免费额度） |

## Pro 能力（需创作者通行证）

| 能力 | 说明 |
|------|------|
| **一键成片** | 抖音链接或口播稿 → 完整 MP4 成片 |

## 3 步开始

1. [安装并登录 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)
2. 在 App **设置 → Agent / Skills 接入** 开启侦听，复制 **MCP 配置**
3. 安装本仓库 [`skills/douflow-agent/SKILL.md`](skills/douflow-agent/SKILL.md)，对 AI 说：

   > 帮我把 https://v.douyin.com/xxxx 下载到本地

详细步骤见 [docs/getting-started.md](docs/getting-started.md)。

## 目录

| 路径 | 说明 |
|------|------|
| [skills/douflow-agent/](skills/douflow-agent/) | 主 Skill，安装到 AI 工具的 skills 目录 |
| [recipes/](recipes/) | 场景示例（对用户说什么、AI 会做什么） |
| [docs/](docs/) | 安装与排错 |
| [mcp/](mcp/) | MCP 配置说明（真实配置从 App 复制） |
| [examples/](examples/) | curl 调试示例 |

## 安装 Skill 到 AI 工具

```bash
# Claude Code
mkdir -p ~/.claude/skills/douflow-agent
cp skills/douflow-agent/SKILL.md ~/.claude/skills/douflow-agent/

# Cursor
mkdir -p ~/.cursor/skills/douflow-agent
cp skills/douflow-agent/SKILL.md ~/.cursor/skills/douflow-agent/
```

分工具说明：

- [Cursor](docs/install-cursor.md)
- [Claude Code](docs/install-claude.md)
- [OpenClaw](docs/install-openclaw.md)

## 场景示例

- [用 AI 下载抖音视频（免费）](recipes/download-video.md)
- [用 AI 提取字幕（免费）](recipes/extract-subtitle.md)
- [用 AI 一键成片（Pro）](recipes/one-click-video.md)

## 常见问题

见 [docs/troubleshooting.md](docs/troubleshooting.md)。

## 相关链接

- [DouFlow 官网](https://douflow.top)
- [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)

## License

[MIT](LICENSE)
