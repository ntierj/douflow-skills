# 用 AI 一键成片（Pro）

> **需要 DouFlow 创作者通行证。** 免费用户可使用 [下载视频](download-video.md) 和 [提取字幕](extract-subtitle.md)。

## 你能得到什么

- 一条可播放的 **MP4 成片**
- 文件保存在 DouFlow 本机 **成片库**

## 前提

- 已 [安装 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills) 并登录
- 账号为 **创作者通行证（Pro）**
- Agent 侦听已开启，**一键成片** Skill 已勾选
- 建议在 **设置 → 创作自动化** 中保存默认成片配置

## 对 AI 说

**从抖音链接：**

```
把这个抖音链接做成一条视频：https://v.douyin.com/xxxx
```

**从口播稿：**

```
用下面这段口播稿一键成片：

（粘贴完整脚本）
```

## AI 会做什么

1. 调用 `douflow_video_create_from_url`，`wait: true`（成片可能需数分钟）
2. 返回成片 MP4 路径

若未传 `production` 参数，使用 DouFlow **创作自动化** 中的默认配置（与 App 内「全自动制作」一致）。

## 免费用户尝试时

若返回 `subscription_required`，AI 应告知：

> 一键成片需要 DouFlow 创作者通行证。您仍可免费用 AI 下载视频和提取字幕；请在 DouFlow 客户端内升级后重试。

## 没有 DouFlow？

→ [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)

## 免费能力

- [下载视频](download-video.md)
- [提取字幕](extract-subtitle.md)
