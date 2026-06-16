# 常见问题与排错

## 未安装 DouFlow

**现象**：AI 说无法下载，或找不到 MCP 工具。

**解决**：本 Skill 不能独立工作。请先 [安装 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills) 并登录。

## Agent 未开启

**现象**：`douflow_health_check` 返回 `agent_enabled=false` 或连接失败。

**解决**：

1. 打开 DouFlow
2. **设置 → Agent / Skills 接入**
3. 开启 **启用 Agent 侦听**

## Skill 未勾选

**现象**：`skill_disabled` 错误。

**解决**：在 **开通 Skills** 区域勾选 **下载视频** 或 **提取字幕**。

## MCP 配置错误

**现象**：MCP 工具列表中没有 `douflow_*` 工具。

**解决**：

1. 从 DouFlow 设置页 **重新复制 MCP 配置**（不要用 GitHub 模板里的占位符路径）
2. 确认 Node.js 18+ 已安装：`node -v`
3. 重启 AI 工具

## 字幕额度用尽

**现象**：`quota_exceeded`

**说明**：免费用户每日字幕次数有限。今日用尽后，**下载仍免费**，字幕明天 00:00 恢复。

## 一键成片需要 Pro

**现象**：`subscription_required`

**说明**：一键成片需要 **创作者通行证**。请在 DouFlow 客户端内升级。

免费用户仍可使用：下载视频、提取字幕（有额度）。

## 需要浏览器操作

**现象**：Job 状态 `waiting_user`

**说明**：发布草稿等操作需要用户在 **电脑浏览器** 扫码或确认。DouFlow 不会自动点击「发布」。

## 仍无法解决？

1. 确认 DouFlow 客户端已打开且已登录
2. 对 AI 说：「请运行 douflow_health_check 和 douflow_list_skills，把结果告诉我」
3. 访问 [DouFlow 官网](https://douflow.top) 获取支持
