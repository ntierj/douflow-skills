# 用 AI 提取抖音字幕

这个场景适合把视频里的口播内容转成文本，用于拆解爆款脚本、整理笔记、改写口播稿或进入 DouFlow 成片流程。

## 对 AI 说

```text
帮我把这个抖音视频的字幕提取出来：https://v.douyin.com/xxxx
```

或者：

```text
下载这个链接，并识别里面的口播字幕：https://v.douyin.com/xxxx
```

## 你会得到

- 字幕文本
- 本机 `.srt` / `.txt` 文件路径
- 如果接口返回额度信息，AI 会告诉你剩余次数

## 前提

- 已 [安装并登录 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)
- DouFlow **设置 → Agent / Skills 接入** 已开启 Agent 侦听
- **提取字幕** Skill 已勾选
- AI 工具已配置 DouFlow MCP，并安装 `douflow-agent` Skill

## AI 会做什么

1. 必要时先调用 `douflow_health_check` 和 `douflow_list_skills`
2. 调用 `douflow_douyin_extract_subtitle`，传入链接，`wait: true`
3. 返回字幕文本与本机文件路径

## 额度说明

字幕识别是免费入口能力，通常有每日免费额度。若返回 `quota_exceeded`，说明今日字幕额度已用完，明天恢复；纯下载能力不消耗字幕额度。

## 没有 DouFlow？

→ [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)

## 下一步

- [下载视频](download-video.md)
- [一句话数字人成片](one-click-video.md)
