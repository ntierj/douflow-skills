# 跟 AI 说一句话，一键数字人成片（Pro）

> **需要 DouFlow 创作者通行证。** 免费用户可使用 [下载视频](download-video.md) 和 [提取字幕](extract-subtitle.md)。

## 核心体验：一句话就够

接入 DouFlow Skills 后，**你不需要在 AI 对话里选模板、配音色、写分镜参数**。  
只要用自然语言告诉 AI 你的目标，DouFlow 会在本机自动跑完「全自动制作」流程，输出一条 **MP4 成片**。

典型用法就是 **一句话**：

```
把这个抖音链接做成数字人视频：https://v.douyin.com/xxxx
```

或：

```
用下面这段口播稿一键成片：

（粘贴完整脚本）
```

AI 会调用 DouFlow，其余交给客户端：解析链接或脚本 → 改写（如需要）→ TTS 配音 → **数字人出镜** → 画面匹配 → 剪辑导出。

## 你能得到什么

- 一条可播放的 **MP4 成片**（数字人口播或你在 App 里配置的默认成片方式）
- 文件保存在 DouFlow 本机 **成片库**
- Client 内可看到进度（与手动点「全自动制作」类似）

## 和 App 里「全自动制作」的关系

| 你在 AI 里说 | DouFlow 做什么 |
|--------------|----------------|
| 一条抖音链接 | 解析对标内容，按默认配置洗稿 + 成片 |
| 一段口播稿 | 直接按脚本配音 + 数字人 + 画面，一键导出 |
| 更细的模板/音色需求 | 在 App **设置 → 创作自动化** 里设好默认值；对话里一般 **不用重复配置** |

默认成片方式（数字人模板、音色、AI 画面风格等）来自 **创作自动化** 中已保存的项，与 App 首页「全自动制作」一致。

## 前提

- 已 [安装 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills) 并登录
- 账号为 **创作者通行证（Pro）**
- Agent 侦听已开启，**一键成片** Skill 已勾选
- DouFlow **客户端保持打开**（成片在本机执行，约 10～30 分钟，视长度而定）
- 建议先在 **设置 → 创作自动化** 保存默认数字人模板与音色

## 对 AI 怎么说（复制即用）

**对标抖音，做数字人讲解视频：**

```
帮我把这个链接做成数字人口播成片：https://v.douyin.com/xxxx
```

**已有口播稿：**

```
帮我把下面这段口播稿一键做成视频，用 DouFlow 默认配置：

（粘贴脚本全文）
```

**想强调「全自动、不要一步步问」：**

```
不要分步确认，直接一键成片：https://v.douyin.com/xxxx
```

## AI 会做什么

1. （可选）`douflow_health_check` / `douflow_list_skills` 确认 Pro 与 Skill 已开通
2. 调用 `douflow_video_create_from_url`，传入链接或脚本文案，`wait: true`
3. 等待 Job 完成（可能数分钟到十几分钟）
4. 把 **成片 MP4 本机路径** 告诉你

你 **不用** 在对话里写 JSON、不用手填 `production`；除非用户明确要求换数字人模板或 AI 画面风格，才在参数里覆盖。

## 成片过程中你需要做什么？

- **通常不用操作**：DouFlow 全自动跑 Pipeline
- **保持 App 已打开且已登录**
- 若 Job 失败，按 AI 提示检查：Pro 是否有效、创作自动化默认项是否完整、Chrome/ffmpeg 等依赖是否就绪

## 免费用户尝试时

若返回 `subscription_required`，AI 应告知：

> 数字人一键成片需要 DouFlow 创作者通行证。您仍可免费用 AI **下载视频** 和 **提取字幕**；升级后在客户端开通 Pro，再对 AI 说同样一句话即可。

## 没有 DouFlow？

本能力由 **DouFlow 桌面客户端** 执行，GitHub 上的 Skill 只是让 AI 知道如何调用。

→ [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)

## 免费能力（先体验再升级）

- [下载视频](download-video.md)
- [提取字幕](extract-subtitle.md)
