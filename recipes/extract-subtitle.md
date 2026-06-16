# 用 AI 提取抖音字幕（免费）

## 你能得到什么

- 视频 **字幕文本**（AI 语音识别）
- 本机 **.srt** / **.txt** 文件（与视频同名，保存在 DouFlow 工作区）

## 前提

- 已 [安装 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills) 并登录
- Agent 侦听已开启，**提取字幕** Skill 已勾选
- AI 工具已配置 DouFlow MCP

## 对 AI 说

```
帮我把这个抖音视频的字幕提取出来：https://v.douyin.com/xxxx
```

或：

```
下载这个链接并识别字幕：https://v.douyin.com/xxxx
```

## AI 会做什么

1. 调用 `douflow_douyin_extract_subtitle`，`wait: true`
2. 返回字幕文本与本地文件路径
3. 若有额度信息，告知剩余次数

## 额度说明

免费用户 **每日字幕次数有限**。若返回 `quota_exceeded`：

- 今日额度已用完，明天 00:00 恢复
- **视频下载仍免费**，不受字幕额度影响

## 没有 DouFlow？

→ [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)

## 还想做什么？

- [下载视频（免费）](download-video.md)
- [一键成片（Pro）](one-click-video.md)
