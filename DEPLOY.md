# 배포 절차 · 재개 메모 (2026-12-30 갱신)

## 현재 상태

- 페이지 라이브: https://binya89-sketch.github.io/pipe-thaw-landing/ (GitHub Pages `main /`, `built`)
- 저장소: `binya89-sketch/pipe-thaw-landing` (공개)
- 2026-12-30 간결화 개편(3가지 선택 접수 폼, 질문 코너·지역 안내 삭제, 현장 사진 6장 세탁 교체, 번호 `010-8259-3478`, 브랜드 `두배로 배관 설비`).
- 2026-12-30 문자 접수 중심 전환: 최상단 전화 링크 삭제, Hero 가격 카드(`온수 15만 원` · `온·냉수 20만 원` · `미해결 시 0원`), 폼·하단 고정 바·최종 CTA 모두 문자 접수 중심으로 변경(`tel:` 링크 0건).
- 2026-12-31 전화 연결 버튼 추가: 히어로(`📞 바로 전화하기 010-8259-3478` + `문자 접수` 나란히), 접수 폼(문자 버튼 아래), 최종 CTA, 하단 고정 바(`문자 접수` + `전화 연결`)에 `tel:01082593478` 링크 4곳. 안내 문구 `작업 중엔 통화가 어려울 수 있습니다. 문자 남겨 주시면 15분 내 1차 답변드립니다.`

## 수정 후 배포

```bash
cd work/pipe-thaw-landing
git add . && git commit -m "변경 내용"
git push origin main
```

```bash
gh api repos/binya89-sketch/pipe-thaw-landing/pages --jq '.status'      # built 기대
curl -s -o /dev/null -w "%{http_code}\n" https://binya89-sketch.github.io/pipe-thaw-landing/
for f in og-image.png images/thaw-01.jpg images/thaw-02.jpg images/thaw-03.jpg images/thaw-04.jpg images/thaw-05.jpg images/thaw-06.jpg robots.txt sitemap.xml; do
  printf "%-24s " "/$f"; curl -s -o /dev/null -w "%{http_code}\n" "https://binya89-sketch.github.io/pipe-thaw-landing/$f"
done
```

- Pages 반영은 푸시 후 1~3분 걸릴 수 있음. `status: built` 뒤에 본문 HTML과 사진 6장 + og-image.png이 모두 200인지 확인.

## 참고 (최초 활성화 때 막혔던 것)

- `POST .../pages` API 활성화는 403(`Resource not accessible by integration`)이었고, 사용자가 Settings → Pages에서 `Deploy from a branch / main / /(root)`를 저장해 활성화했다.

## 파일 목록

```
index.html          랜딩 본문 (인라인 CSS/JS)
og-image.png        공유 미리보기 (1200×630)
images/thaw-01~06.jpg  현장 작업 사진 6장 (800×800)
images/README.md    사진 목록·교체 안내
robots.txt          검색 허용 + sitemap 위치
sitemap.xml         공개 URL 1개
.nojekyll           Jekyll 처리 끄기
README.md           파일 구조·수정 안내
DEPLOY.md           이 파일
deploy.sh           푸시 + Pages 상태/주소 확인 스크립트
```
