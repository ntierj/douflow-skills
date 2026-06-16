# OpenClaw 安装说明

## 1. 安装 DouFlow

[下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills) 并登录。

## 2. 配置 MCP

1. DouFlow → **设置 → Agent / Skills 接入** → 开启侦听
2. 点击 **复制 MCP 配置**
3. 粘贴到 OpenClaw 的 MCP 设置

DouFlow 复制的配置使用本机 `node` 启动内置 MCP 脚本，并自动读取 `agent_config.json`，无需手动配置 Token。

## 3. 安装 Skill

将 [`skills/douflow-agent/SKILL.md`](../skills/douflow-agent/SKILL.md) 复制到 OpenClaw 约定的 skills 目录，或直接把 Skill 说明发给 AI 让它持久化安装。

DouFlow 设置页的 **复制给 AI 的 Skill 说明** 已包含本机 MCP JSON，通常比 GitHub 版更方便。

## 4. 试用

```
帮我把 https://v.douyin.com/xxxx 下载到本地
```

## 排错

见 [troubleshooting.md](troubleshooting.md)。
