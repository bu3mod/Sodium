#!/usr/bin/env python3
"""Binary-patch ?attr references in color selector XMLs to concrete ARGB.

API22 layout inflation inflates drawables/color-state-lists without a theme,
so selector items like android:color="?attr/colorSurface" fall back to
Color.RED. Replacing TYPE_ATTRIBUTE values with TYPE_INT_COLOR_ARGB8 using
the theme-resolved light values (logs/themecolor-light.txt) fixes the
layout-inflation path. Only res/color and res/color-v23 (light/default
configs); night variants are left untouched.
"""
import pathlib, re, struct, sys

BASE = pathlib.Path(".")
log = (BASE / "logs/themecolor-light.txt").read_text()
colors = {}
for m in re.finditer(r"E/themecolor\(\d+\): ([0-9a-f]+) type=\d+ data=[0-9a-f]+ res=[0-9a-f]+ color=([0-9a-f]+)", log):
    colors[int(m.group(1), 16)] = int(m.group(2), 16)
print("theme colors:", len(colors))

patched_files = 0
patched_attrs = 0
skipped = {}
for sub in ["res/color", "res/color-v23"]:
    for f in sorted((BASE / "smali-out" / sub).glob("*.xml")):
        data = bytearray(f.read_bytes())
        if len(data) < 8:
            continue
        changed = False
        pos = 8
        while pos + 8 <= len(data):
            typ, hsize, size = struct.unpack_from("<HHI", data, pos)
            if size < 8:
                break
            if typ == 0x0102:  # start element
                base = pos + hsize
                ns, name, astart, asize, acount = struct.unpack_from("<IIHHH", data, base)
                for i in range(acount):
                    off = base + astart + i * asize
                    ans, aname, raw = struct.unpack_from("<III", data, off)
                    vsize, vzero, vtype, vdata = struct.unpack_from("<HBBI", data, off + 12)
                    if vtype == 0x02:  # TYPE_ATTRIBUTE
                        if vdata in colors:
                            struct.pack_into("<I", data, off + 8, 0xFFFFFFFF)  # rawValue = -1
                            struct.pack_into("<HBBI", data, off + 12, 8, 0, 0x1C, colors[vdata])
                            changed = True
                            patched_attrs += 1
                        else:
                            skipped[hex(vdata)] = skipped.get(hex(vdata), 0) + 1
            pos += size
        if changed:
            f.write_bytes(bytes(data))
            patched_files += 1
print("patched files:", patched_files, "attrs:", patched_attrs)
print("skipped (no resolved color):", skipped)
