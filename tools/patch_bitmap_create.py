#!/usr/bin/env python3
"""Bitmap.createBitmap(w,h,config,hasAlpha) is inaccessible on API 22
(IllegalAccessError on rotate/layout). Rewrite to Shim.createBitmap."""
import os
old = "Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;"
new = "Lshim/Shim;->createBitmap(IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;"
total = 0
for sub in ["smali", "smali_classes2", "smali_classes3"]:
    root = os.path.join("smali-out", sub)
    if not os.path.isdir(root):
        continue
    for dp, _, fs in os.walk(root):
        for fn in fs:
            if not fn.endswith(".smali"):
                continue
            p = os.path.join(dp, fn)
            s = open(p, errors="ignore").read()
            if old in s:
                total += s.count(old)
                open(p, "w").write(s.replace(old, new))
print("bitmap createBitmap rewritten", total)
