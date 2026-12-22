# 배포 절차 · 재개 메모 (2026-12-23)

## 현재 상태

- 페이지 완성, `work/pipe-thaw-landing/`에 로컬 git 저장소(`main`)로 커밋 완료.
- **남은 일: 사용자가 GitHub에 빈 공개 저장소 `pipe-thaw-landing`을 만든 뒤 아래 1~4 실행.**

## 왜 멈췄나

- 연결된 GitHub 토큰(@binya89-sketch)으로 새 저장소 생성이 막힘 → 403 `Resource not accessible by integration`
  (`gh repo create`, `POST /user/repos` 둘 다 동일).
- 기존 저장소(`ai-office-relay`, `ai-office-web`, `Parkkkk`)는 건드리지 않았음.
- 참고: 2026-12-15·18 기록에서도 GitHub App 토큰은 Pages 스위치(API)가 403이었고,
  2026-12-18 `ai-office-web`에서 사용자가 Settings → Pages 저장 시 500 오류가 났었음.

## 재개 절차

**0. 전제 — 사용자 동작(약 1분)**
`https://github.com/new` → Repository name `pipe-thaw-landing` → Public → README 등 아무것도 추가하지 말고 빈 상태로 → Create repository.
완료되면 "만들었어" 한마디.

**1. 푸시**

```bash
cd work/pipe-thaw-landing
git remote add origin https://github.com/binya89-sketch/pipe-thaw-landing.git   # 없을 때만
git push -u origin main
```

**2. GitHub Pages 켜기** (아래 순서대로)

```bash
gh api -X POST repos/binya89-sketch/pipe-thaw-landing/pages \
  -f "source[branch]=main" -f "source[path]=/"
```

- 403이면(앱 토큰에 Pages 권한 없음) → 사용자가 저장소 → Settings → Pages →
  Source: **Deploy from a branch** → Branch **main** / **/(root)** → Save.
- 500 오류가 또 나면 → 아래 "Render 우회".

**3. 상태 확인**

```bash
gh api repos/binya89-sketch/pipe-thaw-landing/pages --jq '.status'      # built 기대
curl -sI https://binya89-sketch.github.io/pipe-thaw-landing/ | head -1    # HTTP/2 200 기대
curl -s -o /dev/null -w "%{http_code}\n" https://binya89-sketch.github.io/pipe-thaw-landing/images/thaw-01.jpg
```

- Pages 반영은 푸시 후 1~3분 걸릴 수 있음. `status: built` 뒤에 본문 HTML과 사진 5장 + og-image.png이 모두 200인지 확인.
- 확인되면 파워링크 랜딩 URL로 `https://binya89-sketch.github.io/pipe-thaw-landing/` 사용.

## Render 우회 (Pages가 500으로 막힐 때) — 한 줄

- 금고 `RENDER_API_KEY`로 Render 무료 정적 사이트 생성: `POST https://api.render.com/v1/services` (type=`static_site`, repo=`https://github.com/binya89-sketch/pipe-thaw-landing`, branch=`main`, buildCommand 없음, publishPath=`.`, plan=`free`) → 주소 `https://pipe-thaw-landing.onrender.com` (Render GitHub 앱이 새 저장소에 접근 가능한지 먼저 확인). API가 막히면 사용자가 Render 대시보드 → New → Static Site → 저장소 연결 → Publish Directory `.` → Create.

## 파일 목록

```
index.html       랜딩 본문 (44KB, 인라인 CSS/JS)
og-image.png     공유 미리보기 (1200×630)
images/thaw-01.jpg  강동구 동파 해빙 배관 작업 사진 (800×800, 원본 그대로)
images/thaw-02.jpg  송파구 수도 동파 해빙 배관 작업 사진
images/thaw-03.jpg  강동구 수도 해빙 배관 작업 사진
images/thaw-04.jpg  송파구 동파 해빙 계량기함 주변 현장 사진
images/thaw-05.jpg  하남시 수도 계량기 동파 해빙 사례 사진
images/README.md 사진 교체 안내
robots.txt       검색 허용 + sitemap 위치
sitemap.xml      공개 URL 1개
.nojekyll        Jekyll 처리 끄기
README.md        파일 구조·수정 안내
DEPLOY.md        이 파일
deploy.sh        푸시 + Pages 활성화 + 확인 스크립트
```
