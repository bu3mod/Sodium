#!/bin/bash
# usage: fastshim.sh vNN [extra apk entries name=path ...]
set -e
cd 
V=$1; shift
clang --target=armv7a-linux-androideabi -fPIC -shared -nostdlib -fuse-ld=lld \
  -Wl,-soname,libshim.so -o native-shim/libshim.so native-shim/shim.c native-shim/stubs.c \
  device-libs/libc.so device-libs/libdl.so device-libs/liblog.so device-libs/libandroid.so device-libs/libm.so 2>/dev/null
cp native-shim/libshim.so smali-out/lib/armeabi-v7a/libshim.so
PREV=$(ls -t builds/chromium-v*.apk | head -1)
python3 tools/repack.py $PREV tmp-build/$V-unsigned.apk lib/armeabi-v7a/libshim.so=native-shim/libshim.so "$@"
tools/android-15/zipalign -f -p 4 tmp-build/$V-unsigned.apk tmp-build/$V-aligned.apk
tools/android-15/apksigner sign --ks tools/test.keystore --ks-pass pass:android --key-pass pass:android --v1-signing-enabled true --v2-signing-enabled true --out builds/chromium-$V.apk tmp-build/$V-aligned.apk
sha256sum builds/chromium-$V.apk
adb install -r builds/chromium-$V.apk | tail -1
