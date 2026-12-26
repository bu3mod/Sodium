#!/bin/bash
# Per-device verification for Chromium 162 -> Android 5.1 (API22) port.
# Usage: bash tools/device-test.sh <adb-serial> <apk-path> [label]
# Captures: device props, install result, cold launch, NTP + example.com
# screenshots, logcat. Output dir: logs/device-<label>-<timestamp>/
set -u
SERIAL="${1:?adb serial required}"
APK="${2:?apk path required}"
LABEL="${3:-$SERIAL}"
cd "$(dirname "$0")/.." || exit 1
OUT="logs/device-${LABEL}-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$OUT"
ADB="adb -s $SERIAL"
echo "== props ==" | tee "$OUT/props.txt"
for p in ro.product.model ro.product.manufacturer ro.build.version.release \
         ro.build.version.sdk ro.product.cpu.abi ro.product.cpu.abilist \
         ro.hardware ro.board.platform ro.build.fingerprint; do
  echo "$p=$($ADB shell getprop $p | tr -d '\r')" | tee -a "$OUT/props.txt"
done
$ADB shell dumpsys SurfaceFlinger 2>/dev/null | grep -iE "GLES|GL_RENDERER|GL_VERSION" | head -3 | tee -a "$OUT/props.txt"
echo "== install =="
$ADB install -r "$APK" 2>&1 | tee "$OUT/install.txt"
$ADB shell am force-stop org.chromium.chrome
$ADB logcat -c
echo "== cold launch =="
$ADB shell monkey -p org.chromium.chrome -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
sleep 15
$ADB shell screencap -p /sdcard/shot.png && $ADB pull /sdcard/shot.png "$OUT/01-cold-launch.png" >/dev/null 2>&1
$ADB shell ps | grep chrom | tee "$OUT/ps-cold.txt"
echo "== NTP (home tap; coords assume 720x1280, adjust per device) =="
SIZE=$($ADB shell wm size | grep -oE '[0-9]+x[0-9]+' | tail -1)
W=${SIZE%x*}; H=${SIZE#*x}
$ADB shell input tap $((85*W/720)) $((1225*H/1280)); sleep 4
$ADB shell screencap -p /sdcard/shot.png && $ADB pull /sdcard/shot.png "$OUT/02-ntp.png" >/dev/null 2>&1
echo "== warm VIEW intent example.com =="
$ADB shell am start -a android.intent.action.VIEW -d https://example.com \
  -n org.chromium.chrome/com.google.android.apps.chrome.Main >/dev/null
sleep 10
$ADB shell screencap -p /sdcard/shot.png && $ADB pull /sdcard/shot.png "$OUT/03-example.png" >/dev/null 2>&1
echo "== warm VIEW intent wikipedia.org =="
$ADB shell am start -a android.intent.action.VIEW -d https://wikipedia.org \
  -n org.chromium.chrome/com.google.android.apps.chrome.Main >/dev/null
sleep 12
$ADB shell screencap -p /sdcard/shot.png && $ADB pull /sdcard/shot.png "$OUT/04-wiki.png" >/dev/null 2>&1
echo "== stability 60s =="
sleep 60
$ADB shell ps | grep chrom | tee "$OUT/ps-after60.txt"
$ADB logcat -d > "$OUT/logcat.txt"
echo "FATAL count: $(grep -c 'FATAL EXCEPTION' "$OUT/logcat.txt")"
grep -E "FATAL EXCEPTION|cr_JniAndroid.*(Exception|Error)" "$OUT/logcat.txt" | head -5
echo "done: $OUT"
echo "checklist: props(API/ABI/GPU) / install Success / cold launch UI / NTP no pure-red cards / example text / wiki text / pid stable 60s / FATAL=0"
