#!/bin/bash
# usage: iterate.sh v6
set -e
cd 
V=$1
rm -rf smali-out/build; java -Xmx6g -jar tools/apktool.jar b -f -o tmp-build/$V-unsigned.apk smali-out > logs/$V-build.log 2>&1
tools/android-15/zipalign -f -p 4 tmp-build/$V-unsigned.apk tmp-build/$V-aligned.apk
tools/android-15/apksigner sign --ks tools/test.keystore --ks-pass pass:android --key-pass pass:android --v1-signing-enabled true --v2-signing-enabled true --out builds/chromium-$V.apk tmp-build/$V-aligned.apk
ls -l builds/chromium-$V.apk; sha256sum builds/chromium-$V.apk
adb -s  logcat -c
adb -s  install -r builds/chromium-$V.apk
adb -s  shell am force-stop org.chromium.chrome
adb -s  logcat -c
adb -s  shell monkey -p org.chromium.chrome -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
sleep 25
adb -s  shell ps | grep -i chrom || echo "no chromium process"
adb -s  logcat -d > logs/$V-launch-logcat.txt
grep -E "FATAL EXCEPTION|Process: org.chromium|java.lang.|Caused by|Fatal signal|linker|dlopen|UnsatisfiedLink|NoClassDef|NoSuchMethod|NoSuchField|VerifyError|AbstractMethod|IncompatibleClass" logs/$V-launch-logcat.txt | head -40
