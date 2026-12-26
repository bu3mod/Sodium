#!/bin/bash
set -e
cd 
V=$1
rm -rf smali-out/build
java -Xmx6g -jar tools/apktool.jar b -f -o tmp-build/$V-unsigned.apk smali-out > logs/$V-build.log 2>&1
tools/android-15/zipalign -f -p 4 tmp-build/$V-unsigned.apk tmp-build/$V-aligned.apk
tools/android-15/apksigner sign --ks tools/test.keystore --ks-pass pass:android --key-pass pass:android --v1-signing-enabled true --v2-signing-enabled true --out builds/chromium-$V.apk tmp-build/$V-aligned.apk
sha256sum builds/chromium-$V.apk
adb -s  install -r builds/chromium-$V.apk | tail -1
