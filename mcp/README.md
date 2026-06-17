# MCP 配置说明

DouFlow 的 MCP 服务器内置在 DouFlow 桌面客户端里。本仓库提供 Skill 文档和配置说明，不提供一个可单独运行的 MCP 包。

## 最推荐的配置方式

1. 打开 DouFlow 并登录
2. 进入 **设置 → Agent / Skills 接入**
3. 开启 **启用 Agent 侦听**
4. 勾选需要开放给 AI 的 Skill
5. 点击 **复制 MCP 配置**
6. 粘贴到 WorkBuddy、OpenClaw（小龙虾）、Codex、Cursor、Claude Code 等 AI 工具的 MCP 设置中

客户端复制出的配置包含你本机真实的 `douflow-mcp-server.mjs` 路径和 `agent_config.json` 路径。

如果你通过飞书、企微、微信助手等手机聊天入口使用 OpenClaw（小龙虾）或 WorkBuddy，MCP 仍然配置在承接任务的电脑端 Agent 环境中。手机只是发送指令，DouFlow 任务仍在电脑本机执行。

## 模板文件

[`config.template.json`](config.template.json) 只展示结构，不能直接使用：

```json
{
  "mcpServers": {
    "douflow": {
      "command": "node",
      "args": [
        "<从 DouFlow 设置页复制的 douflow-mcp-server.mjs 绝对路径>"
      ],
      "env": {
        "DOUFLOW_AGENT_URL": "http://127.0.0.1:38767",
        "DOUFLOW_AGENT_CONFIG_PATH": "<本机 agent_config.json 绝对路径>"
      }
    }
  }
}
```

不要手动猜路径。路径会随系统、安装方式和 App 版本不同而变化。

## Token 说明

- MCP 正常使用时不需要把 Token 写入配置。
- MCP 脚本会读取 `DOUFLOW_AGENT_CONFIG_PATH` 指向的 `agent_config.json`。
- 只有直接用 REST/curl 调试时，才需要从 DouFlow 高级设置复制 Agent Token。

## 自检

配置完成后，让 AI 依次调用：

1. `douflow_health_check`
2. `douflow_list_skills`

看到 `agent_enabled=true` 且目标能力 `enabled=true` 后，再执行下载、字幕或成片任务。

## 常用工具

| 类型 | Tool |
|------|------|
| 状态 | `douflow_health_check`、`douflow_list_skills` |
| 免费入口 | `douflow_douyin_download_video`、`douflow_douyin_extract_subtitle` |
| Pro | `douflow_video_create_from_url`、`douflow_video_session_*` |
| 交互式 | `douflow_publish_prepare_draft`、`douflow_blogger_crawl` |

完整说明见 [`../skills/douflow-agent/SKILL.md`](../skills/douflow-agent/SKILL.md)。
