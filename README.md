# 🐷 꿀꿀 가계부 (PWA)

## 폰에 설치하기
1. 이 폴더를 HTTPS 웹 호스팅에 올리기 (GitHub Pages / Netlify Drop / Cloudflare Pages 등)
2. 폰 브라우저로 주소 열기
   - 아이폰(Safari): 공유 버튼 → "홈 화면에 추가"
   - 안드로이드(Chrome): ⋮ 메뉴 → "홈 화면에 추가" / "앱 설치"
3. 바탕화면의 🐷 아이콘으로 실행 (오프라인에서도 동작)

## 업데이트 배포 방법
1. 파일 수정
2. `sw.js`의 `VERSION`과 `index.html`의 `APP_VERSION`을 같은 값으로 올리기 (예: 1.0.0 → 1.0.1)
3. 호스팅에 다시 업로드
4. 앱을 열면 상단에 "새 버전이 나왔어요! [업데이트]" 배너가 뜸 (설정 → 업데이트 확인으로도 가능)

## 데이터
- 모든 데이터는 폰 안에만 저장돼요 (서버 전송 없음). 설정 → 💾 데이터에서 백업/CSV 내보내기.
- PIN은 다른 사람이 쉽게 못 보게 막는 잠금이고, 데이터 자체를 암호화하지는 않아요.

## 안드로이드 앱 (APK)
- 다운로드 페이지: https://foryouwin.github.io/kkul-budget/download.html
- `kkul-budget.apk` 는 웹앱(GitHub Pages)을 화면 가득 띄우는 얇은 앱이에요. 기능 업데이트는 웹만 고치면 앱에도 반영돼요.
- 다시 빌드: `KS_PASS=비밀번호 KEYSTORE=서명키.jks android/build.sh` (Android SDK build-tools 35, platform 34 필요)
- ⚠️ 서명 키(`kkul-release.jks`)와 비밀번호는 저장소에 올리지 말고 따로 보관하세요. 키가 바뀌면 기존 앱 위에 업데이트 설치가 안 돼요.
