# open深楼市 (Open Shenzhen Real Estate) MCP Server

[![Official MCP Registry](https://img.shields.io/badge/MCP%20Registry-io.github.renzheng0415%2Fopen--shenloushi-10b981)](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.renzheng0415%2Fopen-shenloushi/versions/latest)
[![已列入 mcpservers.org](https://mcpservers.org/badge.svg)](https://mcpservers.org/servers/renzheng0415/open-shenloushi-mcp)
[![open深楼市 MCP connector](https://glama.ai/mcp/connectors/io.github.renzheng0415/open-shenloushi/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.renzheng0415/open-shenloushi)
[![Official Website](https://img.shields.io/badge/Website-www.openshenzhen.cn-blue)](https://www.openshenzhen.cn)
[![MCP Protocol](https://img.shields.io/badge/MCP-Streamable%20HTTP-purple)](https://www.openshenzhen.cn/research/agent)
[![Auth: None · Free](https://img.shields.io/badge/Auth-None%20%C2%B7%20Free-orange)](https://www.openshenzhen.cn/research/agent)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

**Official Website (官方网站)**: [https://www.openshenzhen.cn](https://www.openshenzhen.cn)

Public, anonymous, read-only **Model Context Protocol (MCP)** server and **OpenAPI 3.1** interface for **[open深楼市](https://www.openshenzhen.cn)** — an open-data terminal for the Shenzhen real estate market ([New-Home Unit Prices](https://www.openshenzhen.cn/research/projects) · [Resale Deals](https://www.openshenzhen.cn/research/resale-deals) · [Inventory Cycle](https://www.openshenzhen.cn/research/inventory) · [Buyer Q&A](https://www.openshenzhen.cn/research/qa)).

Query official daily new-home subscriptions & signed contracts, unit-by-unit price lists (一房一价), 200+ project evaluations, resale transaction samples, gross rental yields across 4,318 communities, affordable housing & residential land supply, and daily housing policy briefings directly inside Claude, Cursor, Codex, ChatGPT, Dify, ModelScope (魔搭), TRAE Lite (原扣子), or Tencent Cloud ADP.

---

## Live Public Endpoints (No Auth Required)

| Interface | URL | Description |
| :--- | :--- | :--- |
| **Research Data MCP (12 tools)** | `https://www.openshenzhen.cn/api/research/mcp` | Streamable HTTP (`POST`, JSON-RPC 2.0) — official market metrics, new-home inventory, unit prices, resale deals, rental yields, land supply, policy docs & feedback |
| **Real Estate News MCP (5 tools)** | `https://www.openshenzhen.cn/api/mcp` | Streamable HTTP (`POST`, JSON-RPC 2.0) — curated Shenzhen housing news, search, hot topics, timelines, daily briefings |
| **Official MCP Registry** | `io.github.renzheng0415/open-shenloushi` | Listed in the [Official Model Context Protocol Registry](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.renzheng0415%2Fopen-shenloushi/versions/latest) (`active`) |
| **MCP Server Card** | `https://www.openshenzhen.cn/.well-known/mcp/server-card.json` | Domain-level MCP auto-discovery metadata (`/.well-known/mcp.json` also served) |
| **OpenAPI 3.1 Spec** | `https://www.openshenzhen.cn/api/research/openapi.json` | Ready to import into TRAE Lite (原扣子), ModelScope (魔搭), Dify, Bailian (阿里云百炼), Tencent Cloud ADP (原腾讯元器), or Custom GPTs |
| **LLM Site Directory** | `https://www.openshenzhen.cn/llms.txt` | Concise AI-readable site map & data methodology (`llms-full.txt` also available) |
| **Official Website & Web Terminal** | [https://www.openshenzhen.cn](https://www.openshenzhen.cn) ([`/research`](https://www.openshenzhen.cn/research)) | Official Shenzhen real estate daily filings, unit-by-unit prices, resale deals, inventory cycle & 111-submarket data terminal |
| **MCP & Agent Integration Guide** | [https://www.openshenzhen.cn/research/agent](https://www.openshenzhen.cn/research/agent) | Human-readable MCP setup guide, tool catalog & rate-limit documentation |

> **Fair Use & Access Policy**: Both MCP endpoints are free, stateless, read-only, and work anonymously out of the box under standard public rate limits (`Accept: application/json, text/event-stream`).

---

## Quick Start

### 1. Claude Code

```bash
claude mcp add --transport http open-shenloushi https://www.openshenzhen.cn/api/research/mcp
```

Optional — also add the curated real estate news MCP:

```bash
claude mcp add --transport http open-shenloushi-news https://www.openshenzhen.cn/api/mcp
```

### 2. Cursor / Windsurf (`mcp.json`)

See [`examples/cursor-mcp.json`](examples/cursor-mcp.json):

```json
{
  "mcpServers": {
    "open-shenloushi": {
      "url": "https://www.openshenzhen.cn/api/research/mcp"
    },
    "open-shenloushi-news": {
      "url": "https://www.openshenzhen.cn/api/mcp"
    }
  }
}
```

### 3. Claude Desktop

See [`examples/claude-desktop-config.json`](examples/claude-desktop-config.json) (uses `mcp-remote` bridge for remote Streamable HTTP):

```json
{
  "mcpServers": {
    "open-shenloushi": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://www.openshenzhen.cn/api/research/mcp"]
    }
  }
}
```

### 4. cURL Verification

Run [`examples/quickstart.sh`](examples/quickstart.sh) or test directly:

```bash
curl -sS -X POST https://www.openshenzhen.cn/api/research/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}'
```

---

## Available Tools (17 Tools: 16 Read-Only + 1 Feedback)

### Research Data MCP (`/api/research/mcp` — 12 Tools)

| Tool | Arguments | Purpose |
| :--- | :--- | :--- |
| `sz_market_overview` | `—` | Shenzhen citywide daily, 7-day, and MTD new-home subscriptions, signed contracts, anomalies, resale signed contracts, 30d/12w/12m trends, & top project rankings |
| `sz_sales_daily_changes` | `period`, `q`, `day`, `kind`, `limit` | Single-project daily/weekly/monthly change rankings (T-1 business day, merged across all presale permits per project) |
| `sz_resale_deals` | `period`, `year`, `from`, `to`, `q`, `district`, `limit`, `offset` | Public brokerage resale transaction samples & active community rankings (distinct from Housing Bureau citywide totals) |
| `sz_stats_aggregate` | `dataset`, `group_by`, `metrics`, `filters`, `sort_by`, `order`, `top_n` | Server-side aggregation over `resale`, `new_home_deals`, or `inventory` grouped by community, area/plate, district, time, area band, or price band |
| `sz_project_evaluations` | `q`, `district`, `filter`, `limit` | In-depth pros/cons evaluations for 200+ major Shenzhen new-home projects, discounted unit/total prices, layouts, & metro/school/retail context |
| `sz_search_projects` | `q`, `district`, `limit` | Search on-sale Shenzhen residential projects and retrieve `entity_id`, permit count, total units, unsold off-plan stock, & active subscriptions |
| `sz_project_rooms` | `entity_id`, `batch`, `building`, `status` | Unit-by-unit official price list (一房一价) and real-time sale status for a specific project `entity_id` |
| `sz_community_yield_and_property` | `tab`, `q`, `district`, `sort`, `price_basis`, `limit` | Official reference rents, gross rental yields (租售比), property management ratings (`AAA/AA/A`), HOA status, & urban village rents |
| `sz_land_supply_and_affordable` | `tab`, `q`, `district`, `limit` | 527 residential land parcels, 1,158 talent/Anju/affordable housing projects, design change notices, & urban renewal records |
| `sz_search_documents` | `q`, `topic`, `limit` | Search Shenzhen housing policies, school catchment rules, high-school quota notices, & buyer guides |
| `sz_city_data` | `dataset`, `district`, `q`, `limit` | Query official Shenzhen city datasets: resident population, 351 metro stations, 1,350 parks, urban renewal approvals & flood points |
| `sz_feedback` | `category`, `content`, `tool_name`, `query_summary` | Submit data correction notes or product feedback directly to the open深楼市 maintainer and return a ticket ID |

### Real Estate News MCP (`/api/mcp` — 5 Tools)

| Tool | Arguments | Purpose |
| :--- | :--- | :--- |
| `szhouse_get_latest` | `window`, `mode`, `category`, `limit` | Latest curated Shenzhen housing briefings (24h or 7d) |
| `szhouse_search` | `q`, `window`, `category`, `limit` | Full-text search across the latest 7 days of real estate news & notices |
| `szhouse_get_hot_topics` | `limit` | Current Top 10 ranked Shenzhen housing events |
| `szhouse_get_story` | `public_id`, `report_limit` | Full evolving timeline and digest for a specific `public_id` |
| `szhouse_get_daily` | `date` | Edited daily housing overview (latest or specific `YYYY-MM-DD`) |

---

## Example Prompts

- *"Check Shenzhen's latest daily new-home subscriptions and resale signed contracts via `open-shenloushi`, plus the top 5 selling new projects this week."*
- *"Use `sz_stats_aggregate` to rank the top 10 areas in Nanshan District by resale median unit price in 2026."*
- *"Search for new-home projects in Guangming District and look up the unit-by-unit price list for the top match."*
- *"查一下深圳当前租售比最高的 10 个住宅小区，并附上所在区、官方参考租金和物业评级。"*
- *"对比一下南山后海和宝安中心区今年二手样本参考价和近期新房在售库存。"*

---

## Live Verified Examples (真实实测调用示例)

Below are actual responses returned anonymously by `https://www.openshenzhen.cn/api/research/mcp` (verified on 2026-11-30):

### 1. Citywide Market Overview (`sz_market_overview`)

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "method": "tools/call",
  "params": { "name": "sz_market_overview", "arguments": {} }
}
```

Sample output (abbreviated):

```text
深圳楼市全市成交统计（深圳市住建局，按各指标统计日）
- 新增签约：统计日 2026-11-29 当日 50 套 | 近7日（11-23 ~ 11-29）728 套 | 本月 2536 套
- 新增认购：统计日 2026-11-29 当日 25 套 | 近7日（11-23 ~ 11-29）220 套 | 本月 1405 套
- 网签异动：统计日 2026-11-29 当日 5 套 | 近7日（11-23 ~ 11-29）64 套 | 本月 448 套
- 二手网签：统计日 2026-11-29 当日 51 套 | 近7日（11-23 ~ 11-29）1084 套 | 本月 4044 套

新房单盘当日排行 Top 10（统计日 2026-11-29，由每日 00:00 快照逐套比对产出；同名多批次预售证已合并统计；另监测到直录合同 22 套，按全市认购口径未计入认购）：
  1. [龙岗] 方州瀚府（2证合并）：新增认购 +7，新增签约 +17，网签异动 0，待售 462套（entity_id=17835）
  2. [龙华] 叠映轩：新增认购 +1，新增签约 +10，网签异动 0，待售 302套（entity_id=17756）
```

### 2. Community Rental Yield & Property Rating (`sz_community_yield_and_property`)

```json
{
  "jsonrpc": "2.0",
  "id": 2,
  "method": "tools/call",
  "params": {
    "name": "sz_community_yield_and_property",
    "arguments": { "q": "诺德假日花园", "limit": 2 }
  }
}
```

Sample output:

```text
深圳住宅小区租售比与物业体检（匹配 1 个小区，全市租售比均值 2.18%）：
- [南山·南山街道] 诺德假日花园：参考租金 98元/㎡·月 | 房价基准 7.08万/㎡(成交均价20套) | 年化租售比 1.66% | 物业：深圳市诺德物业管理有限公司(AAA级 99.58分)
```

---

## Data Sources & Methodology

- **Shenzhen Housing and Construction Bureau (深圳市住建局)**: Daily new-home presale/existing subscriptions & signed contracts, unit-by-unit filing prices, official reference rents, property management ratings, affordable housing batches.
- **Shenzhen Planning and Natural Resources Bureau (深圳市规自局)**: Residential land supply and planning notices.
- **National Bureau of Statistics (国家统计局)**: 70-city commercial residential housing price index.
- **Shenzhen Government Open Data Platform & Public Brokerage Samples**: Clearly labeled and separated by scope (`全城网签口径` vs `公开中介样本口径`) so metrics are never mixed blindly.

See full documentation on [https://www.openshenzhen.cn/research/sources](https://www.openshenzhen.cn/research/sources) and [https://www.openshenzhen.cn/research/agent](https://www.openshenzhen.cn/research/agent).

---

## License

Documentation and integration examples in this repository are released under the [MIT License](LICENSE). Market data served by `openshenzhen.cn` follows its [Terms](https://www.openshenzhen.cn/terms) and [Data Sources Attribution](https://www.openshenzhen.cn/research/sources).
