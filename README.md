# TA Search (TA 搜) Remote MCP Server

Official integration guide, client configuration templates, and examples for the **TA Search (TA 搜)** hosted Remote MCP server & Open Search REST API.

> **[中文文档 (README.zh-CN.md)](./README.zh-CN.md)** · **[Web Search](https://so.ataw.top/)** · **[Open Platform Docs](https://so.ataw.top/developers/search)** · **[MCP Client Guides](https://so.ataw.top/developers/mcp)** · **[llms.txt](https://so.ataw.top/llms.txt)**

## What is TA Search (TA 搜) MCP?

**TA Search (TA 搜)** provides a read-only hosted **Streamable HTTP** Remote MCP server (`POST https://so.ataw.top/api/open/v1/mcp`) for AI coding assistants and desktop agents to search public cloud-drive resources across **Quark Drive (夸克网盘)**, **Aliyun Drive (阿里云盘)**, **Baidu Netdisk (百度网盘)**, **Xunlei Cloud (迅雷云盘)**, **UC Drive (UC 网盘)**, and **123 Cloud Drive (123 云盘)**, and inspect file trees before saving.

- **No local process or runtime required** — connect directly over HTTPS Streamable HTTP.
- **Read-only & stateless** — supports MCP protocol versions `2026-07-28`, `2025-11-25`, `2025-06-18`, and `2025-03-26`.
- **Two tools included**:
  - `search_resources` — search public cloud-drive shares with optional `platform`, `rankMode`, `page`, `pageSize`, and incremental `updatedAfter` filters, automatic query-relaxation fallback, and cross-platform hints (`alternativePlatforms`).
  - `get_resource_files` — inspect the indexed file directory tree of a resource before saving (does not consume search-page quota).
- **Shared key & quota** — REST API (`POST https://so.ataw.top/api/open/v1/search`) and Remote MCP share the same API key and weekly quota. Handshakes, `tools/list`, and zero-result queries consume **0 pages**.

## Prerequisites

1. Sign in to [TA Search (TA 搜)](https://so.ataw.top/) and open the [Open Platform Console](https://so.ataw.top/me/open-search).
2. Create an API key (shown once at creation; rotate or revoke anytime).
3. Pass it via the HTTP header `Authorization: Bearer YOUR_API_KEY`.

## Quick Setup by Client

All copy-ready templates are also in [`./examples/`](./examples/).

### Claude Code

```bash
claude mcp add --transport http ta-search 'https://so.ataw.top/api/open/v1/mcp' \
  --header 'Authorization: Bearer YOUR_API_KEY'
```

### Cursor (`~/.cursor/mcp.json` or `.cursor/mcp.json`)

```json
{
  "mcpServers": {
    "ta-search": {
      "type": "http",
      "url": "https://so.ataw.top/api/open/v1/mcp",
      "headers": {
        "Authorization": "Bearer YOUR_API_KEY"
      }
    }
  }
}
```

### Codex (`~/.codex/config.toml`)

```toml
[mcp_servers.ta-search]
url = "https://so.ataw.top/api/open/v1/mcp"
http_headers = { Authorization = "Bearer YOUR_API_KEY" }
```

### Antigravity (`~/.gemini/config/mcp_config.json`)

```json
{
  "mcpServers": {
    "ta-search": {
      "serverUrl": "https://so.ataw.top/api/open/v1/mcp",
      "headers": {
        "Authorization": "Bearer YOUR_API_KEY"
      }
    }
  }
}
```

### Cherry Studio (Import JSON / Streamable HTTP)

```json
{
  "mcpServers": {
    "ta-search": {
      "type": "streamableHttp",
      "url": "https://so.ataw.top/api/open/v1/mcp",
      "headers": {
        "Authorization": "Bearer YOUR_API_KEY"
      }
    }
  }
}
```

### WorkBuddy (`~/.workbuddy/mcp.json`)

```json
{
  "mcpServers": {
    "ta-search": {
      "type": "http",
      "url": "https://so.ataw.top/api/open/v1/mcp",
      "headers": {
        "Authorization": "Bearer YOUR_API_KEY"
      }
    }
  }
}
```

### OpenClaw (`~/.openclaw/openclaw.json`)

```json
{
  "mcp": {
    "servers": {
      "ta-search": {
        "url": "https://so.ataw.top/api/open/v1/mcp",
        "transport": "streamable-http",
        "headers": {
          "Authorization": "Bearer YOUR_API_KEY"
        }
      }
    }
  }
}
```

## REST API Equivalent

If you prefer calling from scripts or backend services:

```bash
curl -sS 'https://so.ataw.top/api/open/v1/search' \
  -H 'Authorization: Bearer YOUR_API_KEY' \
  -H 'Content-Type: application/json' \
  --data '{"q":"公开课","platform":"quark","page":1}'
```

- File directory endpoint: `GET https://so.ataw.top/api/open/v1/resources/:id/files`
- Full Markdown docs for agents: `https://so.ataw.top/developers/search.md`
- OpenAPI 3.1 spec: `https://so.ataw.top/developers/openapi.json`

## Troubleshooting

- **`405 Method Not Allowed` on `GET`**: The endpoint is stateless Streamable HTTP (`POST` only) and does not open legacy SSE `GET` streams. Switch your client transport from SSE to Streamable HTTP / HTTP.
- **`401 Unauthorized`**: Ensure the `Authorization` header includes the `Bearer ` prefix with a single space and that the key has not been rotated or revoked in the [console](https://so.ataw.top/me/open-search).
- **Rate limiting**: Default free tier allows 5 requests/min (concurrency 1); Pro tier allows 20 requests/min (concurrency 2). Honor `retryAfterSec` if rate-limited.

## Links & Support

- TA Search Web: [https://so.ataw.top/](https://so.ataw.top/)
- Open Platform & API Docs: [https://so.ataw.top/developers/search](https://so.ataw.top/developers/search)
- Client Integration Guides: [https://so.ataw.top/developers/mcp](https://so.ataw.top/developers/mcp)
- Multi-Cloud-Drive Usage Guides: [https://so.ataw.top/guides](https://so.ataw.top/guides)
- Agent Index (`llms.txt` / `llms-full.txt`): [llms.txt](https://so.ataw.top/llms.txt) · [llms-full.txt](https://so.ataw.top/llms-full.txt)
- Content Correction, Takedown & Feedback: [https://so.ataw.top/sponsor#support](https://so.ataw.top/sponsor#support)
