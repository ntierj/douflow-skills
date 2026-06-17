# 一句话数字人成片

> 需要 DouFlow 创作者通行证。免费用户可以先使用 [下载视频](download-video.md) 和 [提取字幕](extract-subtitle.md) 跑通 AI 接入。

这个场景适合把对标链接或口播稿直接变成数字人口播视频。你不需要在 AI 对话里一步步配置模板、音色或分镜；默认配置来自 DouFlow 客户端 **设置 → 创作自动化**。

## 对 AI 说

```text
把这个抖音链接做成数字人口播成片：https://v.douyin.com/xxxx
```

或者：

```text
用下面这段口播稿一键成片，使用 DouFlow 默认配置：

（粘贴完整脚本）
```

如果你想避免 AI 反复确认，可以这样说：

```text
不要分步确认，直接用 DouFlow 一键成片：https://v.douyin.com/xxxx
```

## 你会得到

- 一条本机 MP4 成片
- DouFlow 成片库中的任务记录
- 客户端内可见的制作进度

## DouFlow 会做什么

当 AI 调用 `douflow_video_create_from_url` 后，DouFlow 会在本机跑完整 Pipeline：

```text
解析链接或脚本 -> 生成/整理口播稿 -> TTS 配音 -> 数字人画面 -> 画面匹配 -> 剪辑导出
```

未传 `production` 参数时，会使用你在客户端 **创作自动化** 中保存的默认模板、音色和画面配置。

## 前提

- 已 [安装并登录 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)
- 账号已开通 **创作者通行证**
- DouFlow **设置 → Agent / Skills 接入** 已开启 Agent 侦听
- **一键成片** Skill 已勾选
- 客户端保持打开，成片任务通常需要数分钟到十几分钟
- 建议先在 **设置 → 创作自动化** 保存默认数字人模板与音色

## AI 会做什么

1. 必要时先调用 `douflow_health_check` 和 `douflow_list_skills`
2. 调用 `douflow_video_create_from_url`
3. 传入用户给出的链接、分享文案或口播稿，`wait: true`
4. 等待任务完成
5. 返回成片 MP4 本机路径

示例参数：

```json
{
  "tool": "douflow_video_create_from_url",
  "arguments": {
    "rawInput": "https://v.douyin.com/xxxx/ 或用户提供的完整口播稿",
    "wait": true,
    "timeoutMs": 900000
  }
}
```

## 免费用户尝试时

若返回 `subscription_required`，AI 应直接说明：

```text
数字人一键成片需要 DouFlow 创作者通行证。你仍可免费使用 AI 下载视频和提取字幕；升级后再对 AI 说同样一句话即可成片。
```

## 没有 DouFlow？

本能力由 DouFlow 桌面客户端执行，GitHub Skill 只负责告诉 AI 如何调用。

→ [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)
