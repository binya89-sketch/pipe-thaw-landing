# 두배로인테리어 — 동파 해빙 랜딩 페이지

네이버 검색광고 파워링크 랜딩용 모바일 한 장 페이지. 단일 HTML + 인라인 CSS/JS, 외부 라이브러리 없음.

## 파일 구조

```
index.html            랜딩 페이지 (전체 내용·스타일·스크립트 포함)
og-image.png          카카오톡·검색 미리보기 이미지 (1200×630)
images/thaw-01~05.jpg  현장 작업 사진 5장 (800×800, 원본 그대로)
images/README.md      사진 목록·교체 안내
robots.txt            검색 로봇 허용 + 사이트맵 위치
sitemap.xml           사이트맵 (공개 URL 1개)
.nojekyll             GitHub Pages Jekyll 처리 끄기
DEPLOY.md             배포 절차·재개 메모 (저장소 생성 대기 중)
deploy.sh             푸시 + Pages 활성화 + 확인 스크립트
```

## 공개 주소 (예정)

https://binya89-sketch.github.io/pipe-thaw-landing/

상태: 로컬 git 저장소(`main`) 커밋 완료. GitHub에 빈 공개 저장소 `pipe-thaw-landing`이 만들어지면 `DEPLOY.md` 절차대로 푸시·Pages 활성화.

## 수정할 때

- 전화번호: `index.html`에서 `+821038035803`(tel: 링크), `01038035803`(문자 링크·복사), 화면에 보이는 `010-3803-5803`
- 사진: `images/README.md` 참고 — 같은 파일명으로 덮어쓰면 됩니다.
- 다른 주소(도메인)로 옮기면 `index.html`의 `canonical`, `og:url`, `og:image`, JSON-LD의 URL과
  `sitemap.xml`, `robots.txt`의 URL을 함께 바꿉니다.
