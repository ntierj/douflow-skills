# 常见问题与排错

## AI 找不到 `douflow_*` 工具

**现象**：AI 说没有 `douflow_health_check`、`douflow_douyin_download_video` 等工具。

**解决**：

1. 打开 DouFlow 客户端并登录
2. 进入 **设置 → Agent / Skills 接入**
3. 开启 **启用 Agent 侦听**
4. 点击 **复制 MCP 配置**
5. 粘贴到你的 AI 工具 MCP 设置
6. 重启 AI 工具，或新开 Agent 对话

只安装 Skill 文件还不够。Skill 负责告诉 AI 怎么用，MCP 配置负责提供可调用工具。

如果你是通过飞书、企微、微信助手等手机入口发送任务，请检查电脑端的 WorkBuddy / OpenClaw（小龙虾）是否已经接入 DouFlow MCP。手机入口本身不会直接提供 `douflow_*` 工具。

## 未安装 DouFlow

**现象**：AI 无法连接本机 Agent，或提示本 Skill 不能独立工作。

**解决**：先 [安装 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)，打开客户端并登录。

## Agent 未开启

**现象**：`douflow_health_check` 返回 `agent_enabled=false`，或连接 `127.0.0.1:38767` 失败。

**解决**：

1. 打开 DouFlow
2. 进入 **设置 → Agent / Skills 接入**
3. 开启 **启用 Agent 侦听**
4. 保持 DouFlow 客户端打开

## Skill 未勾选

**现象**：返回 `skill_disabled`。

**解决**：在 DouFlow **Agent / Skills 接入** 中勾选对应能力，例如 **下载视频**、**提取字幕**、**一键成片**。

## MCP 配置路径错误

**现象**：MCP 启动失败，或工具列表为空。

**解决**：

1. 不要手动改 GitHub 模板里的占位路径
2. 从 DouFlow 设置页重新复制 **MCP 配置**
3. 确认本机 Node.js 18+ 可用：`node -v`
4. 重启 AI 工具

## 字幕额度用尽

**现象**：返回 `quota_exceeded`。

**说明**：字幕识别有免费额度，额度与恢复规则以客户端显示为准。额度用尽后，纯下载能力不消耗字幕额度。

## 一键成片需要 Pro

**现象**：返回 `subscription_required`。

**说明**：数字人一键成片需要 DouFlow 创作者通行证。免费用户仍可使用 AI 下载视频和提取字幕；升级后再对 AI 说同样一句话即可成片。

## 需要浏览器操作

**现象**：Job 状态为 `waiting_user`。

**说明**：发布草稿、扫码登录等操作需要用户在电脑浏览器中确认。DouFlow 不会自动点击最终发布按钮。

## REST/curl 提示 Token 错误

**现象**：运行 `examples/curl-*.sh` 返回 `auth_required` 或 401。

**解决**：

1. 确认你正在走 REST 高级调试路径；普通用户不需要 curl
2. 从 DouFlow 高级设置重新复制 Agent Token
3. 执行：

```bash
export DOUFLOW_AGENT_TOKEN="复制到的 Token"
```

MCP 正常使用时不需要手动配置 Token。

## 仍无法解决

对 AI 说：

```text
请调用 douflow_health_check 和 douflow_list_skills，把完整结果告诉我。
```

然后根据返回结果检查：客户端是否打开、账号是否登录、Agent 是否开启、目标 Skill 是否勾选、MCP 配置是否来自客户端设置页。
