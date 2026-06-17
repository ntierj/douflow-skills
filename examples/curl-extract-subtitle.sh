#!/usr/bin/env bash
# REST 高级调试：提取抖音字幕
# 普通用户优先使用 MCP 工具 douflow_douyin_extract_subtitle；curl 调试才需要 Token。
# 用法：export DOUFLOW_AGENT_TOKEN="从 DouFlow 高级设置复制" && ./curl-extract-subtitle.sh "https://v.douyin.com/xxxx/"

set -euo pipefail

URL="${1:?用法: $0 <douyin-url>}"
BASE="${DOUFLOW_AGENT_URL:-http://127.0.0.1:38767}"
TOKEN="${DOUFLOW_AGENT_TOKEN:?请设置 DOUFLOW_AGENT_TOKEN（DouFlow 设置 → 高级）}"

echo "Creating subtitle job for: $URL"

JOB=$(curl -s -X POST "$BASE/v1/jobs" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d "{\"skill\":\"douyin.extract_subtitle\",\"input\":{\"url\":\"$URL\"}}")

echo "$JOB" | jq .

JOB_ID=$(echo "$JOB" | jq -r '.id // empty')
if [ -z "$JOB_ID" ]; then
  echo "Failed to create job" >&2
  exit 1
fi

echo "Job ID: $JOB_ID — polling..."

for _ in $(seq 1 120); do
  STATUS=$(curl -s "$BASE/v1/jobs/$JOB_ID" -H "Authorization: Bearer $TOKEN")
  STATE=$(echo "$STATUS" | jq -r '.status')
  echo "Status: $STATE"
  if [ "$STATE" = "completed" ] || [ "$STATE" = "failed" ] || [ "$STATE" = "cancelled" ]; then
    echo "$STATUS" | jq .
    exit 0
  fi
  sleep 3
done

echo "Timeout waiting for job" >&2
exit 1
