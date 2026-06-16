# MCP 配置说明

DouFlow 的 MCP 服务器**内置于 DouFlow 桌面客户端**，本仓库不提供可独立运行的 MCP 包。

## 获取真实配置

1. 打开 DouFlow 并登录
2. 进入 **设置 → Agent / Skills 接入**
3. 开启 **Agent 侦听**
4. 点击 **复制 MCP 配置**
5. 粘贴到你的 AI 工具（Cursor、Claude Code、OpenClaw 等）的 MCP 设置中

## 模板文件

[`config.template.json`](config.template.json) 仅展示结构，**不能直接使用**。路径占位符必须替换为 DouFlow 设置页复制出的本机路径。

## 要求

- Node.js 18+
- DouFlow 客户端已打开且 Agent 侦听已开启
- MCP 会自动读取 `agent_config.json`，**无需**在配置中写入 Token

## Tool 列表

完整 MCP Tool 说明见 [`../skills/douflow-agent/SKILL.md`](../skills/douflow-agent/SKILL.md) 中的「MCP 工具清单」。

| 等级 | 代表 Tool |
|------|-----------|
| 免费 | `douflow_douyin_download_video`、`douflow_douyin_extract_subtitle` |
| Pro | `douflow_video_create_from_url` |
| 交互式 | `douflow_publish_prepare_draft`（需浏览器扫码） |
