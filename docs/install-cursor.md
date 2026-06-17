# Cursor 安装说明

## 1. 安装 DouFlow

先 [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)，打开客户端并登录。

## 2. 从 DouFlow 复制 MCP 配置

1. DouFlow → **设置 → Agent / Skills 接入**
2. 开启 **启用 Agent 侦听**
3. 勾选需要开放给 AI 的 Skill
4. 点击 **复制 MCP 配置**
5. Cursor → **Settings → MCP** → 添加或合并配置

DouFlow 复制出的配置会使用本机 `node` 启动内置 MCP 脚本，并自动读取 `agent_config.json`。正常使用 MCP 时不需要把 Token 写进配置。

## 3. 安装 Skill

推荐在 DouFlow 设置页点击 **复制给 AI 的 Skill 说明**，直接发给 Cursor Agent，让它保存为 Cursor Skill。

也可以从 GitHub 仓库手动复制：

```bash
mkdir -p ~/.cursor/skills/douflow-agent
cp /path/to/douflow-skills/skills/douflow-agent/SKILL.md ~/.cursor/skills/douflow-agent/
```

如只想在当前项目生效，可放到：

```text
.cursor/skills/douflow-agent/SKILL.md
```

## 4. 重启或新开对话

安装 Skill 或修改 MCP 后，建议重启 Cursor，或至少新开一个 Agent 对话。

## 5. 自检

对 Cursor Agent 说：

```text
请调用 douflow_health_check 和 douflow_list_skills 检查 DouFlow 是否就绪。
```

通过后即可试用：

```text
帮我把 https://v.douyin.com/xxxx 下载到本地
```

## 排错

见 [troubleshooting.md](troubleshooting.md)。
