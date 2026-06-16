# Claude Code 安装说明

## 1. 安装 DouFlow

[下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills) 并登录。

## 2. 配置 MCP

1. DouFlow → **设置 → Agent / Skills 接入** → 开启侦听
2. 复制 **MCP 配置**
3. 粘贴到 Claude Code 的 MCP 设置（具体位置见 Claude Code 文档）

## 3. 安装 Skill

```bash
mkdir -p ~/.claude/skills/douflow-agent
cp /path/to/douflow-skills/skills/douflow-agent/SKILL.md ~/.claude/skills/douflow-agent/
```

也可在 DouFlow 设置页 **复制给 AI 的 Skill 说明**（含本机 MCP 路径，比 GitHub 版更完整）。

## 4. 试用

```
帮我把 https://v.douyin.com/xxxx 下载到本地
```

## 排错

见 [troubleshooting.md](troubleshooting.md)。
