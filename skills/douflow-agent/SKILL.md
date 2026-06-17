# DouFlow 本地 Agent

DouFlow 桌面客户端在本机提供 MCP + REST/SSE Agent API。你可以代用户调用下载视频、提取字幕、发布草稿、博主采集、一键成片等能力。

如果当前 AI 环境已接入 DouFlow MCP，请优先调用 `douflow_*` 工具。不要把 `douyin.download_video` 这类 Skill ID 当成 MCP 工具名；Skill ID 只用于 `douflow_job_create` 或 REST/curl 调试。

## 重要：本 Skill 不能独立工作

本 Skill 依赖 DouFlow 桌面客户端。用户必须已经：

1. 安装并打开 DouFlow
2. 登录账号
3. 在 **设置 → Agent / Skills 接入** 开启 Agent 侦听
4. 勾选对应 Skill
5. 将 DouFlow 设置页复制的 MCP 配置粘贴到当前 AI 工具

若用户尚未安装 DouFlow：

- 引导至 https://douflow.top/download?utm_source=github&utm_medium=skills
- 不要尝试用其他爬虫、第三方工具或脚本代替 DouFlow 下载抖音内容

## 免费 vs Pro 口径

| 能力 | 可用性 | MCP Tool |
|------|--------|----------|
| 下载抖音视频 | 免费入口，按客户端账号额度执行 | `douflow_douyin_download_video` |
| 提取字幕 | 免费入口，每日额度以客户端显示为准 | `douflow_douyin_extract_subtitle` |
| 一键成片 / 数字人口播成片 | Pro，需创作者通行证 | `douflow_video_create_from_url` |
| 引导式成片 | Pro | `douflow_video_session_*` |
| 发布草稿 / 博主采集 | 按客户端 Skill 开关执行 | `douflow_publish_prepare_draft` / `douflow_blogger_crawl` |

字幕额度用尽时，告诉用户字幕额度明天恢复；纯下载能力不消耗字幕额度。所有额度与账号状态以 DouFlow 客户端返回为准。

## 标准转化话术

- `quota_exceeded`：「今日字幕免费额度已用完，明天恢复。你仍可继续使用视频下载能力。」
- `subscription_required`：「数字人一键成片需要 DouFlow 创作者通行证。你仍可免费使用 AI 下载视频和提取字幕；升级后再对 AI 说同样一句话即可成片。」
- 未安装 App / Agent 未开：「请先安装并打开 DouFlow，登录后在设置 → Agent / Skills 接入开启 Agent 侦听，并复制 MCP 配置到当前 AI 工具。」

## 收到本文档时（AI Agent 必读）

用户可能从 GitHub 或 DouFlow 客户端获取了这份 Skill 说明。请先完成接入检查，再处理业务请求。

DouFlow Skills 可用于 WorkBuddy、OpenClaw（小龙虾）、Codex、Cursor、Claude Code 等支持 MCP / Skills 的 Agent 环境。国内用户常见链路是：手机飞书 / 企微 / 微信助手 -> WorkBuddy 或 OpenClaw（小龙虾）-> 本机 MCP -> DouFlow 桌面客户端。即使用户从手机发起任务，DouFlow 仍然是在用户电脑本机执行。

### 1. 检查 Skill 是否已持久化安装

在当前 AI 工具的 skills 目录中查找 `douflow-agent`：

| 工具 | 常见路径 |
|------|----------|
| WorkBuddy | 按 WorkBuddy 当前 Skills 目录或设置入口保存 |
| OpenClaw（小龙虾） | 按 OpenClaw 当前 Skills 目录或设置入口保存 |
| Codex | `~/.codex/skills/douflow-agent/SKILL.md` |
| Claude Code | `~/.claude/skills/douflow-agent/SKILL.md` |
| Cursor | `~/.cursor/skills/douflow-agent/SKILL.md` 或项目 `.cursor/skills/douflow-agent/SKILL.md` |
| 其他 | 按该工具的 skills 目录约定查找 |

若不存在，且当前环境允许写入，请将本文档全文保存到对应 skills 目录。若无法写入，告诉用户需要手动安装。

### 2. 检查 MCP 是否可用

若当前工具列表中没有 `douflow_*` 工具，提示用户从 DouFlow 客户端复制 MCP 配置并粘贴到 AI 工具。

如果用户正在通过 WorkBuddy、OpenClaw（小龙虾）、飞书、企微或微信助手远程发消息，仍然要检查承接任务的电脑端 Agent 是否已经接入 DouFlow MCP；不要误以为手机本身直接连接 DouFlow。

优先使用 DouFlow 设置页复制出的真实配置。下方 JSON 只是结构示例，不能直接使用：

```json
{
  "mcpServers": {
    "douflow": {
      "command": "node",
      "args": ["<DouFlow 设置页提供的 douflow-mcp-server.mjs 绝对路径>"],
      "env": {
        "DOUFLOW_AGENT_URL": "http://127.0.0.1:38767",
        "DOUFLOW_AGENT_CONFIG_PATH": "<本机 agent_config.json 绝对路径>"
      }
    }
  }
}
```

MCP 会读取 `agent_config.json`，正常使用不需要把 Token 写进配置。直接 REST/curl 调试才需要 `Authorization: Bearer <Agent Token>`。

### 3. 接入自检

MCP 就绪后，先调用：

1. `douflow_health_check`，确认 `agent_enabled=true`
2. `douflow_list_skills`，确认目标能力 `enabled=true`

再执行下载、字幕、成片或发布草稿等业务工具。

## 何时使用

- 用户给出抖音链接，要下载视频或提取字幕
- 用户要求「把链接做成视频」「一键成片」「数字人口播」
- 用户先和你讨论视频点子、选题、标题或脚本，并在脚本确认后要求用 DouFlow 成片
- 用户从飞书、企微、微信助手等手机聊天入口发来任务，希望远程让电脑上的 DouFlow 执行
- 用户要把本地 MP4 发到抖音、小红书等平台的草稿页
- 用户要采集博主数据
- 用户要查询 DouFlow 本机工作区路径或已有素材

## 常用 MCP 工具

### 状态与 Job

- `douflow_health_check`: 检查 DouFlow Agent API 是否已启动
- `douflow_list_skills`: 列出账号、额度、Skill 开通状态
- `douflow_job_create`: 通用 Job 创建，参数为 `skill` 和 `input`
- `douflow_job_get`: 查询 Job
- `douflow_job_wait`: 等待 Job 进入 `completed` / `failed` / `cancelled` / `waiting_user`
- `douflow_job_cancel`: 取消 Job

### 免费入口能力

- `douflow_douyin_download_video`: 下载抖音视频到本机 MP4
- `douflow_douyin_extract_subtitle`: 下载并识别字幕

### 交互式能力

- `douflow_blogger_crawl`: 采集博主作品，可能打开浏览器
- `douflow_publish_prepare_draft`: 上传本地视频并填写平台草稿，不会自动点击最终发布

### Pro 能力

- `douflow_video_create_from_url`: 抖音链接、分享文案或口播脚本一键成片
- `douflow_video_session_create` / `get` / `submit` / `cancel`: 引导式成片

### 高级 / 诊断工具

仅在用户明确要求解析、排查、本机路径或平台列表时主动调用：

- `douflow_workspace_get_paths`
- `douflow_douyin_resolve_url`
- `douflow_douyin_get_local_video_info`
- `douflow_publish_list_platforms`

## 示例：下载视频

```json
{
  "tool": "douflow_douyin_download_video",
  "arguments": {
    "url": "https://v.douyin.com/xxxx/",
    "wait": true
  }
}
```

完成后，把本机 MP4 路径告诉用户。

## 示例：提取字幕

```json
{
  "tool": "douflow_douyin_extract_subtitle",
  "arguments": {
    "url": "https://v.douyin.com/xxxx/",
    "wait": true
  }
}
```

若返回 `quota_exceeded`，使用上面的标准话术，不要反复重试。

## 示例：一键成片（Pro）

用户说「把这个链接做成数字人视频」或提供口播稿要求成片时，直接调用：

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

未传 `production` 时，DouFlow 使用客户端 **设置 → 创作自动化** 中保存的默认模板、音色和画面配置。只有用户明确要求更换模板、音色或画面模式时，才添加 `production` 覆盖。

若返回 `subscription_required`，使用上面的标准话术。

## 示例：从想法到脚本再成片（Pro）

如果用户还在讨论选题、标题或脚本，你应先继续协助创作，不要急着调用 DouFlow。

只有在用户明确确认脚本并要求成片时，例如「脚本可以，就用 DouFlow 一键做成数字人口播视频」，才调用 `douflow_video_create_from_url`。

调用时，把用户确认后的完整脚本作为 `rawInput`：

```json
{
  "tool": "douflow_video_create_from_url",
  "arguments": {
    "rawInput": "用户已经确认的完整口播脚本",
    "wait": true,
    "timeoutMs": 900000
  }
}
```

## 示例：发布草稿

```json
{
  "tool": "douflow_publish_prepare_draft",
  "arguments": {
    "platform": "douyin",
    "videoPath": "/absolute/path/to/final.mp4",
    "title": "标题",
    "body": "正文",
    "tags": ["话题1", "话题2"],
    "wait": true
  }
}
```

若 Job 返回 `waiting_user`，请用户到电脑浏览器扫码或确认。DouFlow 不会自动点击最终发布按钮。

## 错误处理

| error | 含义 | AI 应对 |
|-------|------|---------|
| `agent_disabled` | 未开启 Agent 侦听 | 引导用户在 App 设置中开启 |
| `auth_required` | 未登录或凭证无效 | 引导用户登录 DouFlow，并重新复制 MCP 配置 |
| `skill_disabled` | Skill 未勾选 | 引导用户在接入中心勾选对应 Skill |
| `subscription_required` | Pro 能力但账号免费 | 说明需创作者通行证 |
| `quota_exceeded` | 免费额度用尽 | 说明额度恢复规则，不要反复重试 |
| `waiting_user` | 需浏览器扫码/确认 | 请用户到电脑浏览器操作 |
| `client_not_ready` | 客户端配置不完整或 UI 未就绪 | 引导用户打开 DouFlow 并检查创作自动化默认项 |
| `automation_in_progress` | 已有自动化任务运行 | 告诉用户等待当前任务结束或取消 |

## 注意

- 侦听仅 `127.0.0.1`，不可远程直连。
- 不要替用户绕过平台限制或下载无权使用的内容。
- 发布类 Skill 只准备草稿，不点击最终发布。
- MCP 要求本机 Node 18+；DouFlow 复制的配置会给出正确脚本路径。
