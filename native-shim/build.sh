#!/bin/bash
set -e
cd 
clang --target=armv7a-linux-androideabi -fPIC -shared -nostdlib -fuse-ld=lld \
  -Wl,-soname,libshim.so -o native-shim/libshim.so native-shim/shim.c native-shim/stubs.c \
  device-libs/libc.so device-libs/libdl.so device-libs/liblog.so device-libs/libandroid.so device-libs/libm.so
for name in libaaudio libbinder_ndk; do
  echo "int __shim_dummy_;" > /tmp/dummy.c
  clang --target=armv7a-linux-androideabi -fPIC -shared -nostdlib -fuse-ld=lld -Wl,-soname,.so -o native-shim/.so /tmp/dummy.c device-libs/libc.so
done
ls -l native-shim/*.so
readelf -d native-shim/libshim.so | grep -E "NEEDED|SONAME"
nm -D native-shim/libshim.so | wc -l
