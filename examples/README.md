# REST 调试示例

这里的脚本用于高级调试 DouFlow Agent REST API，不是普通用户的推荐安装路径。

普通用户请优先使用：

1. DouFlow 客户端复制 **MCP 配置**
2. 安装 [`skills/douflow-agent/SKILL.md`](../skills/douflow-agent/SKILL.md)
3. 让 AI 调用 `douflow_*` MCP 工具

## 使用 REST/curl 前提

- DouFlow 客户端已打开并登录
- **设置 → Agent / Skills 接入** 已开启 Agent 侦听
- 已从 DouFlow 高级设置复制 Agent Token
- 本机安装了 `curl` 和 `jq`

```bash
export DOUFLOW_AGENT_TOKEN="从 DouFlow 高级设置复制"
./curl-download.sh "https://v.douyin.com/xxxx/"
```

REST 调试使用 `douyin.download_video`、`douyin.extract_subtitle` 这类 Skill ID；MCP 正常调用时使用 `douflow_douyin_download_video`、`douflow_douyin_extract_subtitle` 这类工具名。
