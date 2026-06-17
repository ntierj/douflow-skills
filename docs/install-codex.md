# Codex 安装说明

Codex 适合开发者、自动化重度用户，以及希望把 DouFlow 接入本机工作流的人。

## 1. 安装 DouFlow

先 [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)，打开客户端并登录。

## 2. 从 DouFlow 复制 MCP 配置

1. DouFlow → **设置 → Agent / Skills 接入**
2. 开启 **启用 Agent 侦听**
3. 勾选需要开放给 AI 的 Skill
4. 点击 **复制 MCP 配置**
5. 按当前 Codex 的 MCP 配置方式添加 `douflow` MCP Server

MCP 配置会使用本机 `node` 启动 DouFlow 客户端内置脚本，并自动读取 `agent_config.json`。正常 MCP 调用不需要手动配置 Token。

## 3. 安装 Skill

```bash
mkdir -p ~/.codex/skills/douflow-agent
cp /path/to/douflow-skills/skills/douflow-agent/SKILL.md ~/.codex/skills/douflow-agent/
```

或者使用本仓库脚本：

```bash
./install.sh codex
```

如果你是从 DouFlow 设置页复制的 **给 AI 的 Skill 说明**，也可以直接让 Codex 保存为 `douflow-agent` Skill。

## 4. 自检

对 Codex 说：

```text
请调用 douflow_health_check 和 douflow_list_skills 检查 DouFlow 是否就绪。
```

通过后即可试用：

```text
帮我把 https://v.douyin.com/xxxx 下载到本地
```

## 排错

见 [troubleshooting.md](troubleshooting.md)。
