# OpenClaw（小龙虾）安装说明

OpenClaw 在国内很多用户会直接叫 **小龙虾**。它最适合包装成“手机远程遥控电脑里的 DouFlow”：你可以从飞书、企微、微信助手等聊天入口发消息，让小龙虾把任务交给本机 DouFlow 执行。

## 推荐场景

```text
手机飞书 / 企微 / 微信助手
-> OpenClaw（小龙虾）
-> 本机 MCP
-> DouFlow 桌面客户端
-> 下载视频 / 提取字幕 / 数字人成片 / 准备发布草稿
```

这条链路对内容团队更容易理解：不需要一直坐在电脑前，只要电脑上的 DouFlow 打开，手机上发一句话就可以安排任务。

## 重点玩法：手机上聊想法，确认后让 DouFlow 出片

你可以把小龙虾当成一个随身视频助理。想到一个点子时，先在手机上和 AI 聊：

```text
我想做一个关于“普通人如何用 AI 做短视频副业”的数字人口播视频，先帮我想 5 个选题。
```

选题确定后让它写脚本：

```text
用第 2 个方向，写一版 60 秒口播脚本，语气像短视频运营博主，开头要有钩子。
```

脚本确认后再发：

```text
脚本可以，就用 DouFlow 一键做成数字人口播视频。
```

这时小龙虾里的 AI 会调用 DouFlow Skills，把脚本交给电脑上的 DouFlow 客户端执行成片。完整示例见 [从一个想法到数字人成片](../recipes/idea-to-video.md)。

## 1. 安装 DouFlow

先 [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)，打开客户端并登录。

## 2. 从 DouFlow 复制 MCP 配置

1. DouFlow → **设置 → Agent / Skills 接入**
2. 开启 **启用 Agent 侦听**
3. 勾选需要开放给 AI 的 Skill，例如 **下载视频**、**提取字幕**、**一键成片**
4. 点击 **复制 MCP 配置**
5. 粘贴到 OpenClaw（小龙虾）的 MCP 设置

DouFlow 复制的配置使用本机 `node` 启动内置 MCP 脚本，并自动读取 `agent_config.json`。正常使用时无需手动配置 Token。

## 3. 安装 Skill

推荐在 DouFlow 设置页点击 **复制给 AI 的 Skill 说明**，直接发给 OpenClaw，让它保存为可复用 Skill。

也可以将 [`skills/douflow-agent/SKILL.md`](../skills/douflow-agent/SKILL.md) 复制到 OpenClaw 约定的 skills 目录。

## 4. 连接手机聊天入口

按 OpenClaw 当前文档，将飞书、企微、微信助手或其他聊天入口连接到小龙虾。

连接后，可以在手机上发送：

```text
帮我把这个抖音链接下载到电脑本地：https://v.douyin.com/xxxx
```

```text
提取这个视频的口播字幕：https://v.douyin.com/xxxx
```

Pro 用户可以发送：

```text
把这个链接做成数字人口播成片，完成后告诉我本机文件路径：https://v.douyin.com/xxxx
```

或者先聊脚本再成片：

```text
我有一个视频想法，先帮我写口播脚本，确认后再用 DouFlow 成片。
```

## 5. 自检

对 OpenClaw 说：

```text
请调用 douflow_health_check 和 douflow_list_skills 检查 DouFlow 是否就绪。
```

通过后再执行下载、字幕、成片或草稿发布任务。

## 注意

- DouFlow 仍在电脑本机执行任务；手机只是远程发指令。
- DouFlow Agent 只监听 `127.0.0.1`，不要直接暴露公网。
- 飞书、企微、微信助手等聊天入口的可用性与配置方式以 OpenClaw 当前文档为准。
- 发布类能力只准备草稿页，不会自动点击最终发布按钮。

## 排错

见 [troubleshooting.md](troubleshooting.md)。
