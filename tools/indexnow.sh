#!/usr/bin/env sh
# Submit the DemilVim site to IndexNow (Bing, Yandex, Seznam, Naver).
# Usage: sh tools_indexnow.sh
set -eu
HOST="ichikaren644-art.github.io"
KEY="9387d53b78795055d45102ff8c57018f"
KEY_LOCATION="https://ichikaren644-art.github.io/DemilVim-site/${KEY}.txt"
curl -fsS "$KEY_LOCATION" >/dev/null
curl -fsS -X POST "https://api.indexnow.org/indexnow" \
  -H "Content-Type: application/json; charset=utf-8" \
  -d "{\"host\":\"${HOST}\",\"key\":\"${KEY}\",\"keyLocation\":\"${KEY_LOCATION}\",\"urlList\":[\"https://ichikaren644-art.github.io/DemilVim-site/\"]}"
echo "IndexNow submission sent."
