#!/bin/bash
set -e
cd 
V=$1; S=${2:-}
rm -rf smali-out/build
java -Xmx6g -jar tools/apktool.jar b -f -o tmp-build/$V-unsigned.apk smali-out > logs/$V-build.log 2>&1
tools/android-15/zipalign -f -p 4 tmp-build/$V-unsigned.apk tmp-build/$V-aligned.apk
tools/android-15/apksigner sign --ks tools/test.keystore --ks-pass pass:android --key-pass pass:android --v1-signing-enabled true --v2-signing-enabled true --out builds/chromium-$V.apk tmp-build/$V-aligned.apk
sha256sum builds/chromium-$V.apk; ls -l builds/chromium-$V.apk
adb -s $S install -r builds/chromium-$V.apk 2>&1 | tail -1
adb -s $S shell am force-stop org.chromium.chrome
adb -s $S logcat -c
adb -s $S shell monkey -p org.chromium.chrome -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
sleep 25
adb -s $S shell ps | grep chrom || echo NO_PROCESS
adb -s $S logcat -d > logs/$V-launch-sh01j.txt
grep -E "FATAL EXCEPTION|VerifyError" logs/$V-launch-sh01j.txt | head -5 || true
adb -s $S shell screencap -p /sdcard/shot.png && adb -s $S pull /sdcard/shot.png logs/sh01j-$V-cold.png 2>&1 | tail -1
