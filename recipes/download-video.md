# 用 AI 下载抖音视频

这个场景适合把一个抖音链接保存成本机 MP4，后续再做字幕、拆解、二创素材整理或成片制作。

## 对 AI 说

```text
帮我把这个抖音链接下载到本地：https://v.douyin.com/xxxx
```

也可以直接粘贴完整分享文案，DouFlow 会尝试解析其中的短链。

## 你会得到

- 本机 MP4 文件路径
- 可选的视频标题、作者等元信息，具体以 DouFlow 返回为准

## 前提

- 已 [安装并登录 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)
- DouFlow **设置 → Agent / Skills 接入** 已开启 Agent 侦听
- **下载视频** Skill 已勾选
- AI 工具已配置 DouFlow MCP，并安装 `douflow-agent` Skill

## AI 会做什么

1. 必要时先调用 `douflow_health_check` 和 `douflow_list_skills`
2. 调用 `douflow_douyin_download_video`，传入链接，`wait: true`
3. 等待任务完成
4. 返回本机 MP4 路径

## 额度说明

下载属于免费入口能力，具体额度和账号策略以 DouFlow 客户端显示为准。字幕额度用尽不会影响纯下载能力。

## 没有 DouFlow？

本能力由 DouFlow 桌面客户端在本机执行，GitHub Skill 只负责告诉 AI 如何调用。

→ [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)

## 下一步

- [提取字幕](extract-subtitle.md)
- [一句话数字人成片](one-click-video.md)
