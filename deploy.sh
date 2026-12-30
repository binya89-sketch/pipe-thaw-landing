#!/usr/bin/env bash
# 동파 해빙 랜딩 배포 스크립트 — 저장소(pipe-thaw-landing)가 만들어진 뒤 실행
set -uo pipefail
REPO="binya89-sketch/pipe-thaw-landing"
URL="https://binya89-sketch.github.io/pipe-thaw-landing/"
cd "$(dirname "$0")"

git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/${REPO}.git"

echo "== 1) push =="
git push -u origin main || { echo "push 실패 — 저장소 존재/권한 확인"; exit 1; }

echo "== 2) Pages 활성화 시도 (API) =="
gh api -X POST "repos/${REPO}/pages" -f "source[branch]=main" -f "source[path]=/" 2>&1 | head -5 || true

echo "== 3) Pages 상태 =="
gh api "repos/${REPO}/pages" --jq '.status, .html_url' 2>&1 | head -5 || true

echo "== 4) 주소 확인 =="
for i in 1 2 3 4 5 6; do
  code=$(curl -s -o /dev/null -w "%{http_code}" "$URL" || true)
  echo "try $i: $URL -> $code"
  [ "$code" = "200" ] && break
  sleep 20
done

for f in "" og-image.png images/thaw-01.jpg images/thaw-02.jpg images/thaw-03.jpg images/thaw-04.jpg images/thaw-05.jpg images/thaw-06.jpg robots.txt sitemap.xml; do
  printf "%-24s " "/$f"
  curl -s -o /dev/null -w "%{http_code} %{content_type}\n" "${URL}${f}" || true
done
