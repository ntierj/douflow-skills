# Claude Code 安装说明

## 1. 安装 DouFlow

先 [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)，打开客户端并登录。

## 2. 从 DouFlow 复制 MCP 配置

1. DouFlow → **设置 → Agent / Skills 接入**
2. 开启 **启用 Agent 侦听**
3. 勾选需要开放给 AI 的 Skill
4. 点击 **复制 MCP 配置**
5. 粘贴到 Claude Code 的 MCP 设置

客户端复制出的配置包含本机 MCP 脚本路径和 `agent_config.json` 路径。不要直接使用 GitHub 模板里的占位路径。

## 3. 安装 Skill

推荐在 DouFlow 设置页点击 **复制给 AI 的 Skill 说明**，直接发给 Claude Code，让它持久化保存。

也可以从 GitHub 仓库手动复制：

```bash
mkdir -p ~/.claude/skills/douflow-agent
cp /path/to/douflow-skills/skills/douflow-agent/SKILL.md ~/.claude/skills/douflow-agent/
```

## 4. 自检

对 Claude Code 说：

```text
请调用 douflow_health_check 和 douflow_list_skills 检查 DouFlow 是否就绪。
```

通过后即可试用：

```text
帮我把 https://v.douyin.com/xxxx 下载到本地
```

## 排错

见 [troubleshooting.md](troubleshooting.md)。
