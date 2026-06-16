# Cursor 安装说明

## 1. 安装 DouFlow

[下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills) 并登录。

## 2. 配置 MCP

1. DouFlow → **设置 → Agent / Skills 接入** → 开启侦听
2. 复制 **MCP 配置**
3. Cursor → **Settings → MCP** → 添加或合并配置

确保本机 Node.js 18+ 可用。

## 3. 安装 Skill

```bash
mkdir -p ~/.cursor/skills/douflow-agent
cp /path/to/douflow-skills/skills/douflow-agent/SKILL.md ~/.cursor/skills/douflow-agent/
```

或在项目内使用：`.cursor/skills/douflow-agent/SKILL.md`（仅当前项目生效）。

## 4. 重启 Cursor

安装 Skill 或修改 MCP 后，建议重启 Cursor 或新开 Agent 对话。

## 5. 试用

```
帮我把 https://v.douyin.com/xxxx 下载到本地
```

## 排错

见 [troubleshooting.md](troubleshooting.md)。
