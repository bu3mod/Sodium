#!/bin/bash
set -e
cd 
SRC=chromium-1782418/x/lib/armeabi-v7a
DST=smali-out/lib/armeabi-v7a
for f in libchrome.so libchromium_android_linker.so libcrashpad_handler_trampoline.so; do
  cp $SRC/$f $DST/$f
  tools/bin/patchelf --add-needed libshim.so $DST/$f
done
python3 tools/patch_tls.py $DST/libchrome.so
python3 tools/elf_fix.py $DST/libchrome.so
python3 tools/elf_fix.py $DST/libcrashpad_handler_trampoline.so
ls -la $DST
