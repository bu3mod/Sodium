#!/bin/bash
set -e
cd 
OUT=$1; shift
python3 tools/repack.py chromium-1782418/chrome-android/apks/ChromePublic.apk /tmp/unsigned.apk AndroidManifest.xml=/tmp/manifest-patched.xml "$@"
tools/android-15/zipalign -f -p 4 /tmp/unsigned.apk /tmp/aligned.apk
if [ ! -f tools/test.keystore ]; then keytool -genkeypair -keystore tools/test.keystore -alias test -keyalg RSA -keysize 2048 -validity 10000 -storepass android -keypass android -dname "CN=ChromiumLollipopTest" >/dev/null 2>&1; fi
tools/android-15/apksigner sign --ks tools/test.keystore --ks-pass pass:android --key-pass pass:android --v1-signing-enabled true --v2-signing-enabled true --out "$OUT" /tmp/aligned.apk
ls -l "$OUT"; sha256sum "$OUT"
tools/android-15/aapt2 dump badging "$OUT" | head -4
