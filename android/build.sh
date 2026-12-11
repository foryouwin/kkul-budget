#!/usr/bin/env bash
# 꿀꿀 가계부 APK 빌드 스크립트 (Gradle 없이 Android SDK 도구만 사용)
#   필요: ANDROID_HOME (platforms;android-34, build-tools;35.0.0), JDK 17+
#   서명 키: KEYSTORE (기본 ~/kkul-release.jks), KS_PASS 환경 변수
#   ⚠️ 서명 키는 절대 저장소에 올리지 마세요. 키를 잃어버리면 기존 앱 위에 업데이트 설치가 안 됩니다.
set -euo pipefail
cd "$(dirname "$0")"
SDK=${ANDROID_HOME:-/opt/android-sdk}
BT=$SDK/build-tools/35.0.0
JAR=$SDK/platforms/android-34/android.jar
KEYSTORE=${KEYSTORE:-$HOME/kkul-release.jks}
: "${KS_PASS:?KS_PASS(서명 키 비밀번호)를 설정해 주세요}"
OUT=build
rm -rf $OUT && mkdir -p $OUT/res $OUT/gen $OUT/classes

"$BT/aapt2" compile --dir res -o $OUT/res/
"$BT/aapt2" link -o $OUT/base.apk -I "$JAR" --manifest AndroidManifest.xml \
  --java $OUT/gen $OUT/res/*.flat --auto-add-overlay
javac -source 8 -target 8 -nowarn -encoding UTF-8 -bootclasspath "$JAR" -classpath "$JAR" \
  -Xlint:-options -d $OUT/classes $(find src $OUT/gen -name '*.java')
"$BT/d8" --min-api 24 --lib "$JAR" --output $OUT $(find $OUT/classes -name '*.class')
cp $OUT/base.apk $OUT/unsigned.apk
(cd $OUT && zip -q unsigned.apk classes.dex)
"$BT/zipalign" -f -p 4 $OUT/unsigned.apk $OUT/aligned.apk
"$BT/apksigner" sign --ks "$KEYSTORE" --ks-pass env:KS_PASS --ks-key-alias kkul \
  --out ../kkul-budget.apk $OUT/aligned.apk
"$BT/apksigner" verify ../kkul-budget.apk && echo "✅ ../kkul-budget.apk 생성 완료"
