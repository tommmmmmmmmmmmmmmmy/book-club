# 독서 모임 책장 (정식 웹 배포 가이드)

피클 앱 없이 친구들 5명(`예본 · 미소 · 동민 · 수연 · 다은`)이 각자 폰 브라우저에서 바로 접속해 기록하고 실시간으로 공유할 수 있는 정적 웹페이지입니다.

## 1. GitHub Pages로 주소 만들기
1. GitHub(`@tommmmmmmmmmmmmmmmy`)에서 새 공개(Public) 저장소 생성 (예: `book-club`)
2. 아래 링크에서 Pickle GitHub 앱에 해당 저장소 접근 권한 추가:
   https://github.com/apps/pickle/installations/new
3. 저장소가 보이면 제가 `index.html`을 그대로 올려 드리고 **Settings → Pages → `main` / `/ (root)`**만 켜면 됩니다.
   - 주소: `https://tommmmmmmmmmmmmmmmy.github.io/book-club/`

## 2. 5명 실시간 공유 저장소 연결 (Supabase, 무료)
1. https://supabase.com 가입 → **New Project** 생성 (지역: `Northeast Asia (Seoul)` 추천)
2. **SQL Editor** → `supabase-setup.sql` 내용 전체 복사 후 **Run**
3. **Settings → API** 에서 아래 두 값만 복사해서 저에게 주시면 `index.html`에 바로 넣어 푸시해 드립니다.
   - **Project URL** (`https://xxxxx.supabase.co`)
   - **anon / public key** (클라이언트 공개 키)
