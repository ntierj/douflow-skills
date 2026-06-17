# WorkBuddy 安装说明

WorkBuddy 适合作为国内用户的低门槛入口：用户不一定需要理解 Claude Code、Cursor 或终端配置，只要 WorkBuddy 当前环境支持 MCP / Skills，就可以把 DouFlow 接进去，让 AI 调用本机客户端。

> WorkBuddy 的可用地区、免费额度、收费策略和界面入口以 WorkBuddy 官方说明为准。本文只说明 DouFlow 侧需要准备什么。

## 适合谁

- 做短视频运营、直播、电商内容、矩阵号素材整理的用户
- 希望在国内产品生态里使用 AI Agent 的用户
- 不想从 Claude Code / Cursor 开始配置的非开发者用户

## 1. 安装 DouFlow

先 [下载 DouFlow](https://douflow.top/download?utm_source=github&utm_medium=skills)，打开客户端并登录。

## 2. 开启 DouFlow Agent

1. DouFlow → **设置 → Agent / Skills 接入**
2. 开启 **启用 Agent 侦听**
3. 勾选需要开放给 AI 的 Skill，例如 **下载视频**、**提取字幕**、**一键成片**
4. 点击 **复制 MCP 配置**
5. 点击 **复制给 AI 的 Skill 说明**

## 3. 在 WorkBuddy 中接入

在 WorkBuddy 当前的 MCP / Skills 设置入口中：

1. 粘贴 DouFlow 客户端复制的 **MCP 配置**
2. 添加或保存 `douflow-agent` Skill 说明
3. 重启或刷新 WorkBuddy Agent 会话

不要手动使用 GitHub 模板里的占位路径。DouFlow 客户端复制出的配置才包含本机真实路径。

## 4. 自检

对 WorkBuddy 说：

```text
请调用 douflow_health_check 和 douflow_list_skills 检查 DouFlow 是否就绪。
```

通过后即可试用：

```text
帮我把这个抖音链接下载到本地：https://v.douyin.com/xxxx
```

或者 Pro 用户：

```text
把这个链接做成数字人口播成片：https://v.douyin.com/xxxx
```

## 推荐展示文案

如果你把这个能力介绍给用户，可以这样说：

```text
在 WorkBuddy 里接入 DouFlow 后，你可以直接让 AI 调用电脑上的 DouFlow：下载抖音视频、提取口播字幕，或者一键制作数字人口播视频。
```

也可以突出“从想法到成片”的场景：

```text
想到一个视频点子时，先在 WorkBuddy 里和 AI 聊选题、标题和脚本；脚本确认后，让它调用 DouFlow 一键生成数字人口播视频。
```

## 注意

- DouFlow 任务仍在用户电脑本机执行。
- DouFlow Agent 默认只监听 `127.0.0.1`，不要直接暴露到公网。
- WorkBuddy 平台自身的能力、额度和收费以 WorkBuddy 官方为准。
