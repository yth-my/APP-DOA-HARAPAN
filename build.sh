#!/bin/bash
# Build APK Doa dan Harapan tanpa Gradle: aapt2 + javac + d8 + zipalign + apksigner
set -euo pipefail
cd "$(dirname "$0")"
if [ -z "${KS_PASS:-}" ] && [ -f .keystore-pass ]; then
  KS_PASS="$(cat .keystore-pass)"
fi
: "${KS_PASS:?Set KS_PASS atau buat .keystore-pass lokal}"
export JAVA_HOME="$PWD/tools/jdk"
export PATH="$JAVA_HOME/bin:$PATH"
BT="$PWD/tools/sdk/build-tools/34.0.0"
ANDROID_JAR="$PWD/tools/sdk/platforms/android-34/android.jar"
OUT="$PWD/build"
rm -rf "$OUT"; mkdir -p "$OUT/classes" "$OUT/dex" "$OUT/compiled"
"$BT/aapt2" compile --dir res -o "$OUT/compiled/res.zip"
"$BT/aapt2" link -o "$OUT/unsigned.apk" -I "$ANDROID_JAR" \
  --manifest AndroidManifest.xml -A assets "$OUT/compiled/res.zip" \
  --min-sdk-version 24 --target-sdk-version 34 --version-code 13 --version-name 1.12
"$JAVA_HOME/bin/javac" -source 8 -target 8 -bootclasspath "$ANDROID_JAR" \
  -d "$OUT/classes" src/id/edunusa/doaharapan/MainActivity.java
"$BT/d8" --lib "$ANDROID_JAR" --min-api 24 --output "$OUT/dex" \
  $(find "$OUT/classes" -name '*.class')
cd "$OUT/dex" && zip -q ../unsigned.apk classes.dex && cd "$OLDPWD"
"$BT/zipalign" -f 4 "$OUT/unsigned.apk" "$OUT/aligned.apk"
if [ ! -f keystore-baru.jks ]; then
  "$JAVA_HOME/bin/keytool" -genkeypair -keystore keystore-baru.jks -alias doaharapan \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass "$KS_PASS" -keypass "$KS_PASS" \
    -dname "CN=Doa dan Harapan, O=Edunusa, C=ID"
fi
"$BT/apksigner" sign --ks keystore-baru.jks --ks-pass pass:"$KS_PASS" \
  --key-pass pass:"$KS_PASS" --out "$OUT/doa-dan-harapan.apk" "$OUT/aligned.apk"
"$BT/apksigner" verify --verbose "$OUT/doa-dan-harapan.apk"
mkdir -p "$HOME/workspace/your_files"
cp "$OUT/doa-dan-harapan.apk" "$HOME/workspace/your_files/doa-dan-harapan-v1.12.apk"
ls -la "$HOME/workspace/your_files/doa-dan-harapan-v1.12.apk"
