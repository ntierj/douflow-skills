# 用 AI 下载抖音视频（免费）

## 你能得到什么

- 本机 **MP4 文件**（无水印）
- 可选：视频元信息（标题、作者等，视 DouFlow 返回而定）

## 前提

- 已 [安装 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills) 并登录
- Agent 侦听已开启，**下载视频** Skill 已勾选
- AI 工具已配置 DouFlow MCP 并安装 `douflow-agent` Skill

## 对 AI 说

```
帮我把 https://v.douyin.com/xxxx 下载到本地
```

也支持完整抖音链接或分享文案中的短链。

## AI 会做什么

1. 调用 `douflow_health_check`（若尚未自检）
2. 调用 `douflow_douyin_download_video`，`wait: true`
3. 返回本机 MP4 路径

## 没有 DouFlow？

本能力由 **DouFlow 桌面客户端** 提供，GitHub 上的 Skill 只是接入说明。

→ [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)

## 还想做什么？

- [提取字幕（免费）](extract-subtitle.md)
- [一键成片（Pro）](one-click-video.md) — 需 Pro；免费用户可先体验下载与字幕
