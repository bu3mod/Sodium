#!/bin/bash
# Build the Android 5.1 port from the pinned official Chromium snapshot.
# Env: APKTOOL_JAR (default: download), BUILD_TOOLS (dir with zipalign/apksigner),
#      SNAPSHOT_ZIP (local zip instead of download), OUT_APK
set -euo pipefail
export PYTHONHASHSEED=0  # transform scripts iterate sets; keep output deterministic
cd "$(dirname "$0")/.."
ROOT=$PWD; WORK=$ROOT/.ci-work; mkdir -p "$WORK" builds
REV=1782418
URL="https://commondatastorage.googleapis.com/chromium-browser-snapshots/Android/$REV/chrome-android.zip"
SHA=76620886977af1d51526ff8732fe6170cd7434a14fef4e6e3ea972418cbd4766
ZIP="${SNAPSHOT_ZIP:-$WORK/chrome-android.zip}"
if [ ! -f "$ZIP" ]; then curl -fL "$URL" -o "$ZIP"; fi
echo "$SHA  $ZIP" | sha256sum -c -
rm -rf "$WORK/snap" smali-out logs
mkdir -p "$WORK/snap"; unzip -q "$ZIP" -d "$WORK/snap"
APK=$(find "$WORK/snap" -name ChromePublic.apk | head -1); echo "APK: $APK"
APKTOOL_JAR="${APKTOOL_JAR:-$WORK/apktool.jar}"
if [ ! -f "$APKTOOL_JAR" ]; then
  curl -fL https://github.com/iBotPeaches/Apktool/releases/download/v2.11.1/apktool_2.11.1.jar -o "$APKTOOL_JAR"
fi
BT="${BUILD_TOOLS:-}"
if [ ! -x "$BT/zipalign" ]; then
  for sdk in "${ANDROID_HOME:-}" "${ANDROID_SDK_ROOT:-}" "$HOME/Android/Sdk" /usr/local/lib/android/sdk; do
    [ -n "$sdk" ] || continue
    cand=$(ls -d "$sdk"/build-tools/* 2>/dev/null | sort -V | tail -1)
    if [ -n "$cand" ] && [ -x "$cand/zipalign" ]; then BT="$cand"; break; fi
  done
fi
echo "build-tools: ${BT:-none}"
[ -x "$BT/zipalign" ] || { echo "ERROR: zipalign not found (BUILD_TOOLS=$BT)"; exit 1; }
ln -sfn "$ROOT/data" logs
java -Xmx6g -jar "$APKTOOL_JAR" d -r -f -o smali-out "$APK" > "$WORK/decompile.log" 2>&1
python3 tools/patch_manifest.py smali-out/AndroidManifest.xml smali-out/AndroidManifest.xml 22 0
# manifest: minSdk 22 (apktool.yml)
python3 - <<'PY'
import re
p='smali-out/apktool.yml'; s=open(p).read()
s=re.sub(r'(sdkInfo:\n)(?:  minSdkVersion: \d+\n)?(?:  targetSdkVersion: \d+\n)?',r'\g<1>  minSdkVersion: 22\n  targetSdkVersion: 37\n',s); open(p,'w').write(s)
PY
mkdir -p smali-out/smali_classes2/shim
cp -r shim-smali/smali/shim/* smali-out/smali_classes2/shim/
cp -r stubs-smali/smali/* smali-out/smali/ 2>/dev/null || true
cp -r stubs-smali/smali_classes2/* smali-out/smali_classes2/ 2>/dev/null || true
# smali transformations (order as developed; each is idempotent-ish)
for s in catchall dedupe_catchall desugar_iface desugar_iface2 rewrite rewrite_java \
         fix_catchall_casts fix_catchall_casts2 fix_verifier_v114 \
         patch_bundleutils patch_ime_thread_assert patch_mediasession_ctor \
         add_sandboxed_services patch_color_selectors; do
  echo "== tools/$s.py"; python3 "tools/$s.py" || echo "WARN: $s failed (continuing)"
done
# inject shims + generated stubs
mkdir -p smali-out/smali_classes2/shim
cp -r shim-smali/smali/shim/* smali-out/smali_classes2/shim/
cp -r stubs-smali/smali/* smali-out/smali/ 2>/dev/null || true
cp -r stubs-smali/smali_classes2/* smali-out/smali_classes2/ 2>/dev/null || true
# accumulated manual smali edits to the device-verified v127 tree
# (without this the APK crashes at launch: Application.getProcessName etc.)
python3 tools/apply_smali_patch.py data/smali-v127.patch.gz.b64
python3 tools/patch_asserts.py
python3 tools/patch_bitmap_create.py
python3 tools/patch_asynctask_cancel.py
python3 tools/patch_textclassifier_null.py
# native shim
mkdir -p smali-out/lib/armeabi-v7a
SYSROOT="${NDK_SYSROOT:-}"
# workflow may pass a bogus sysroot if ANDROID_HOME was empty at env-expansion time;
# recover by locating the NDK under the SDK root ourselves
if [ ! -d "$SYSROOT/usr/lib" ]; then
  for sdk in "${ANDROID_HOME:-}" "${ANDROID_SDK_ROOT:-}" "$HOME/Android/Sdk" /usr/local/lib/android/sdk; do
    [ -n "$sdk" ] || continue
    cand=$(ls -d "$sdk"/ndk/*/toolchains/llvm/prebuilt/*/sysroot 2>/dev/null | sort -V | tail -1)
    if [ -n "$cand" ]; then SYSROOT="$cand"; break; fi
  done
fi
echo "NDK sysroot: ${SYSROOT:-none}"
if [ -n "$SYSROOT" ] && [ -d "$SYSROOT/usr/lib" ]; then
  NDK_CLANG="$(dirname "$SYSROOT")/bin/clang"
  [ -x "$NDK_CLANG" ] || NDK_CLANG=clang
  "$NDK_CLANG" --target=armv7a-linux-androideabi22 --sysroot="$SYSROOT" -fPIC -shared \
    -Wl,-soname,libshim.so -o smali-out/lib/armeabi-v7a/libshim.so \
    native-shim/shim.c native-shim/stubs.c -llog -landroid -ldl
else
  clang --target=armv7a-linux-androideabi -fPIC -shared -nostdlib -fuse-ld=lld \
    -Wl,-soname,libshim.so -o smali-out/lib/armeabi-v7a/libshim.so \
    native-shim/shim.c native-shim/stubs.c \
    "$BT/../platforms/android-22/arch-arm/usr/lib/libc.so" \
    "$BT/../platforms/android-22/arch-arm/usr/lib/libdl.so" \
    "$BT/../platforms/android-22/arch-arm/usr/lib/liblog.so" \
    "$BT/../platforms/android-22/arch-arm/usr/lib/libandroid.so" \
    "$BT/../platforms/android-22/arch-arm/usr/lib/libm.so" || \
  clang --target=armv7a-linux-androideabi -fPIC -shared -nostdlib -fuse-ld=lld \
    -Wl,-soname,libshim.so -o smali-out/lib/armeabi-v7a/libshim.so \
    native-shim/shim.c native-shim/stubs.c ${SHIM_STUB_LIBS:?set NDK_SYSROOT or SHIM_STUB_LIBS}
fi
# stub libs: libchrome DT_NEEDED includes libaaudio/libbinder_ndk (API 26+);
# without bundled stubs the loader fails on API 22
echo "int __shim_dummy_;" > "$WORK/dummy.c"
for name in libaaudio libbinder_ndk; do
  if [ -n "$SYSROOT" ] && [ -d "$SYSROOT/usr/lib" ]; then
    "${NDK_CLANG:-clang}" --target=armv7a-linux-androideabi22 --sysroot="$SYSROOT" -fPIC -shared \
      -nostdlib -Wl,-soname,$name.so -o "smali-out/lib/armeabi-v7a/$name.so" "$WORK/dummy.c"
  else
    clang --target=armv7a-linux-androideabi -fPIC -shared -nostdlib -fuse-ld=lld \
      -Wl,-soname,$name.so -o "smali-out/lib/armeabi-v7a/$name.so" "$WORK/dummy.c" \
      "$BT/../platforms/android-22/arch-arm/usr/lib/libc.so" || \
    clang --target=armv7a-linux-androideabi -fPIC -shared -nostdlib -fuse-ld=lld \
      -Wl,-soname,$name.so -o "smali-out/lib/armeabi-v7a/$name.so" "$WORK/dummy.c" ${SHIM_STUB_LIBS:?}
  fi
done
ls -l smali-out/lib/armeabi-v7a/
# native libs from snapshot + patches
mkdir -p "$WORK/apklib" && unzip -q -o "$APK" "lib/armeabi-v7a/*" -d "$WORK/apklib" && SRC="$WORK/apklib/lib/armeabi-v7a"
for f in libchrome.so libchromium_android_linker.so libcrashpad_handler_trampoline.so; do
  cp "$SRC/$f" "smali-out/lib/armeabi-v7a/$f"
  ${PATCHELF:-patchelf} --add-needed libshim.so "smali-out/lib/armeabi-v7a/$f"
done
python3 tools/patch_tls.py smali-out/lib/armeabi-v7a/libchrome.so
python3 tools/elf_fix.py smali-out/lib/armeabi-v7a/libchrome.so smali-out/lib/armeabi-v7a/libcrashpad_handler_trampoline.so
python3 tools/patch_libchrome.py smali-out/lib/armeabi-v7a/libchrome.so
python3 tools/patch_linker_libandroid.py smali-out/lib/armeabi-v7a/libchromium_android_linker.so
python3 tools/patch_gpu_null_guard.py || echo "WARN: gpu guard failed"
# split classes.dex overflow into classes3 (64k method/string limit on old ART)
mkdir -p smali-out/smali_classes3
for f in smali-out/smali/[n-z]*.smali; do mv "$f" smali-out/smali_classes3/; done
# build + align + sign (ephemeral key)
rm -rf smali-out/build
java -Xmx6g -jar "$APKTOOL_JAR" b -f -o "$WORK/unsigned.apk" smali-out > "$WORK/build.log" 2>&1 || { tail -30 "$WORK/build.log"; exit 1; }
"$BT/zipalign" -f -p 4 "$WORK/unsigned.apk" "$WORK/aligned.apk"
KS="${KEYSTORE:-$WORK/ci.keystore}"; KS_PASS="${KEYSTORE_PASS:-android}"; KS_ALIAS="${KEY_ALIAS:-ci}"
if [ ! -f "$KS" ]; then
  keytool -genkeypair -keystore "$KS" -alias "$KS_ALIAS" -keyalg RSA -keysize 2048 \
    -validity 3650 -storepass "$KS_PASS" -keypass "$KS_PASS" -dname "CN=sodium" >/dev/null 2>&1
fi
OUT="${OUT_APK:-builds/chromium-lollipop.apk}"
"$BT/apksigner" sign --ks "$KS" --ks-key-alias "$KS_ALIAS" --ks-pass "pass:$KS_PASS" --key-pass "pass:$KS_PASS" \
  --v1-signing-enabled true --v2-signing-enabled true --out "$OUT" "$WORK/aligned.apk"
ls -l "$OUT"; sha256sum "$OUT"
"$BT/aapt2" dump badging "$OUT" 2>/dev/null | head -4 || true
