#!/bin/bash
# Usage: collect-crash.sh <serial> <label>
# Pulls crash evidence from a device into logs/crash-<label>-<timestamp>/
set -u
S="${1:?serial required}"
LABEL="${2:-device}"
cd "$(dirname "$0")/.." || exit 1
TS=$(date +%Y%m%d-%H%M%S)
D="logs/crash-${LABEL}-${TS}"
mkdir -p "$D"
echo "collecting from $S -> $D"
adb -s "$S" shell getprop ro.product.model > "$D/device.txt" 2>&1
adb -s "$S" shell getprop ro.build.version.release >> "$D/device.txt" 2>&1
adb -s "$S" shell dumpsys package org.chromium.chrome 2>/dev/null | grep -E "versionName|lastUpdateTime" >> "$D/device.txt"
adb -s "$S" logcat -d -v threadtime > "$D/logcat-full.txt" 2>/dev/null
grep -n -B5 -A25 "FATAL EXCEPTION" "$D/logcat-full.txt" > "$D/fatal-blocks.txt" || true
grep -n -i -E "lowmemorykiller|Kill 'org.chromium|signal [0-9]+ \(SIG|Fatal signal|GPU.*context.*lost|EGL_BAD" "$D/logcat-full.txt" > "$D/kill-signal-lines.txt" || true
adb -s "$S" shell dumpsys dropbox --print 2>/dev/null | head -c 2000000 > "$D/dropbox-head.txt"
adb -s "$S" shell "ls -la /data/tombstones/ 2>&1" > "$D/tombstones.txt"
adb -s "$S" shell dumpsys meminfo org.chromium.chrome > "$D/meminfo.txt" 2>/dev/null
adb -s "$S" shell "ps | grep chromium" > "$D/ps.txt" 2>/dev/null
echo "FATAL count: $(grep -c 'FATAL EXCEPTION' "$D/logcat-full.txt" || true)"
ls -la "$D"
echo "saved: $D"
