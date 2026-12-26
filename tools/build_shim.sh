#!/bin/bash
set -e
cd 
rm -rf shim-classes shim-dex; mkdir -p shim-classes shim-dex
javac -source 8 -target 8 -d shim-classes $(find shim-stubs -name "*.java") shim-src/shim/*.java shim-src/shim/function/*.java shim-src/shim/time/*.java shim-src/shim/time/temporal/*.java shim-src/shim/time/format/*.java shim-src/shim/time/chrono/*.java shim-src/shim/util/*.java shim-src/shim/util/concurrent/*.java 2>/dev/null || javac --release 8 -d shim-classes shim-src/shim/*.java
tools/android-15/d8 --min-api 22 --output shim-dex $(find shim-classes/shim -name '*.class')
cd shim-dex && zip -q shim.apk classes.dex && cd ..
rm -rf shim-smali
java -jar tools/apktool.jar d -r -f -o shim-smali shim-dex/shim.apk >/dev/null 2>&1
mkdir -p smali-out/smali_classes2/shim
cp shim-smali/smali/shim/*.smali smali-out/smali_classes2/shim/
ls -l smali-out/smali_classes2/shim/
mkdir -p smali-out/smali_classes2/shim/function
cp shim-smali/smali/shim/function/*.smali smali-out/smali_classes2/shim/function/
for d in time time/temporal time/format time/chrono util util/concurrent; do mkdir -p smali-out/smali_classes2/shim/$d; cp shim-smali/smali/shim/$d/*.smali smali-out/smali_classes2/shim/$d/; done
