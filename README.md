# DouFlow Skills

在 **Claude / Cursor / OpenClaw** 里用自然语言 **免费下载抖音视频、提取字幕**；Pro 用户 **跟 AI 说一句话，即可一键出数字人成片**。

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
| **一句话一键成片** | 对 AI 说一句话 → DouFlow 自动完成脚本、配音、数字人画面、剪辑导出 |
| **数字人口播成片** | 虚拟数字人出镜讲解，默认走 App「创作自动化」里的成片配置 |

**无需在对话里配置模板、音色或分镜**——跟 AI 说清楚链接或口播稿即可；DouFlow 会在本机跑完与 App「全自动制作」相同的 Pipeline，成片保存到本机成片库。

示例（Pro 用户，对 AI 说其中一句即可）：

> 把这个抖音链接做成数字人视频：https://v.douyin.com/xxxx

> 用下面这段口播稿一键成片：（粘贴脚本）

详见 [一键成片说明（Pro）](recipes/one-click-video.md)。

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
- [跟 AI 说一句话，一键数字人成片（Pro）](recipes/one-click-video.md)

## 常见问题

见 [docs/troubleshooting.md](docs/troubleshooting.md)。

## 相关链接

- [DouFlow 官网](https://douflow.top)
- [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)

## License

[MIT](LICENSE)
