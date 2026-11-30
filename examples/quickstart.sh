#!/usr/bin/env bash
set -euo pipefail

echo "=== 1. List tools from Research Data MCP ==="
curl -sS -X POST "https://www.openshenzhen.cn/api/research/mcp" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}'
echo ""

echo "=== 2. Call sz_market_overview ==="
curl -sS -X POST "https://www.openshenzhen.cn/api/research/mcp" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"sz_market_overview","arguments":{}}}'
echo ""
