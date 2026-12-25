# TA 搜（TA Search）Remote MCP 接入模板与指南

本仓库收录 **TA 搜** 官方托管 Remote MCP（Streamable HTTP）的公开接入说明与主流 AI 客户端配置模板，帮助开发者与 AI 助手快速启用多网盘只读搜索与文件目录预览能力。

> **[English README](./README.md)** · **[TA 搜主站](https://so.ataw.top/)** · **[开放平台文档](https://so.ataw.top/developers/search)** · **[客户端专题指南](https://so.ataw.top/developers/mcp)** · **[多网盘使用指南](https://so.ataw.top/guides)**

## 服务概览

- **MCP 端点**：`POST https://so.ataw.top/api/open/v1/mcp`（Streamable HTTP，无状态 JSON 响应，无需本地安装进程）
- **支持协议版本**：`2026-07-28`、`2025-11-25`、`2025-06-18`、`2025-03-26`
- **覆盖网盘**：夸克网盘（`quark`）、阿里云盘（`ali`）、百度网盘（`baidu`）、迅雷云盘（`xunlei`）、UC 网盘（`uc`）、123 云盘（`123`）等（覆盖阿里、夸克、汇盘业务范围）
- **提供工具**：
  - `search_resources`：按关键词搜索在架公开分享，支持 `platform`、`rankMode`、`page`、`pageSize`、`updatedAfter`，支持首页面向零结果的宽松回退与跨网盘候选提示（`alternativePlatforms`）。
  - `get_resource_files`：转存前查看资源已采集的文件目录树（不消耗搜索页额度）。
- **计费说明**：与 REST API（`POST https://so.ataw.top/api/open/v1/search`）共用同一个 API Key 和周额度；仅返回非空结果页时计 1 页，握手、`tools/list` 与零结果查询计 0 页。

## 获取 API Key

1. 登录 [TA 搜](https://so.ataw.top/)，进入 [开放平台控制台](https://so.ataw.top/me/open-search)。
2. 创建 API Key（明文仅展示一次，支持随时轮换或撤销）。
3. 在客户端配置请求头 `Authorization: Bearer YOUR_API_KEY`。

## 各客户端接入速查

所有可直接复制的模板均位于 [`./examples/`](./examples/) 目录：

| 客户端 | 配置文件 / 方式 | 示例文件 | 专题排障文档 |
| --- | --- | --- | --- |
| Claude Code | `claude mcp add --transport http` | [`examples/claude-code.sh`](./examples/claude-code.sh) | [Claude Code 指南](https://so.ataw.top/developers/mcp/claude-code) |
| Cursor | `~/.cursor/mcp.json` | [`examples/cursor.json`](./examples/cursor.json) | [Cursor 指南](https://so.ataw.top/developers/mcp/cursor) |
| Codex | `~/.codex/config.toml` | [`examples/codex.toml`](./examples/codex.toml) | [Codex 指南](https://so.ataw.top/developers/mcp/codex) |
| Antigravity | `~/.gemini/config/mcp_config.json`（`serverUrl`） | [`examples/antigravity.json`](./examples/antigravity.json) | [Antigravity 指南](https://so.ataw.top/developers/mcp/antigravity) |
| WorkBuddy | `~/.workbuddy/mcp.json`（`type: "http"`） | [`examples/workbuddy.json`](./examples/workbuddy.json) | [中文客户端指南](https://so.ataw.top/developers/mcp/cn-agents) |
| Cherry Studio | 设置 → MCP 服务器（`streamableHttp`） | [`examples/cherry-studio.json`](./examples/cherry-studio.json) | [中文客户端指南](https://so.ataw.top/developers/mcp/cn-agents) |
| OpenClaw | `~/.openclaw/openclaw.json`（`streamable-http`） | [`examples/openclaw.json`](./examples/openclaw.json) | [中文客户端指南](https://so.ataw.top/developers/mcp/cn-agents) |

## 常见排障

- **返回 `405 Method Not Allowed`**：本端点为无状态 `POST` Streamable HTTP，不支持旧版 SSE `GET` 长连接；请将客户端传输类型切换为 Streamable HTTP / HTTP。
- **返回 `401 Unauthorized`**：请确认请求头保留 `Bearer ` 前缀及空格，并检查 Key 是否已在 [控制台](https://so.ataw.top/me/open-search) 轮换或撤销。
- **机器可读文档**：Agent 可直接拉取 [search.md](https://so.ataw.top/developers/search.md)、[llms.txt](https://so.ataw.top/llms.txt) 或 [llms-full.txt](https://so.ataw.top/llms-full.txt)。

## 反馈与纠错

如需反馈接入问题、内容纠错或下架沟通，请前往 [TA 搜支持与反馈](https://so.ataw.top/sponsor#support)。
