#!/usr/bin/env python3
"""Apply data/smali-v127.patch.gz.b64: the accumulated manual smali edits that
took the transform pipeline output to the device-verified v127 tree
(getProcessName rewrite, java.util.function -> shim/function, Shim2 method
rewrites, castOrThrow, logThrowable, bakeArgs call site, SandboxedProcess
service classes, XR stubs, ...). Base is pinned (snapshot rev 1782418 +
the transform scripts in ci/build.sh), so hunks apply by line number with
context verification; any mismatch is a hard error.
"""
import base64, gzip, io, os, re, sys

ROOT = "smali-out"
SUBS = ["smali", "smali_classes2", "smali_classes3", "smali_assets"]

def find(rel):
    for sub in SUBS:
        p = os.path.join(ROOT, sub, rel)
        if os.path.exists(p):
            return p
    return None

def main():
    patch_path = sys.argv[1] if len(sys.argv) > 1 else "data/smali-v127.patch.gz.b64"
    raw = open(patch_path, "rb").read()
    if patch_path.endswith(".b64"):
        raw = base64.b64decode(raw)
    text = gzip.GzipFile(fileobj=io.BytesIO(raw)).read().decode(errors="ignore").splitlines()
    files = []  # (rel, [hunks])  hunk = (old_start, old_lines, new_lines)
    cur = None
    i = 0
    while i < len(text):
        line = text[i]
        if line.startswith("--- a/"):
            rel = text[i + 1][len("+++ b/"):]
            cur = (rel, [])
            files.append(cur)
            i += 2
            continue
        m = re.match(r"@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@", line)
        if m and cur is not None:
            old_start = int(m.group(1))
            old_count = int(m.group(2)) if m.group(2) is not None else 1
            new_count = int(m.group(4)) if m.group(4) is not None else 1
            old_lines, new_lines = [], []
            i += 1
            while len(old_lines) < old_count or len(new_lines) < new_count:
                l = text[i]; i += 1
                if l.startswith("-"):
                    old_lines.append(l[1:])
                elif l.startswith("+"):
                    new_lines.append(l[1:])
                elif l.startswith(" "):
                    old_lines.append(l[1:]); new_lines.append(l[1:])
                elif l.startswith("\\"):
                    pass
                else:
                    raise SystemExit(f"patch parse error at {cur[0]}: {l!r}")
            cur[1].append((old_start, old_lines, new_lines))
            continue
        i += 1

    applied = created = 0
    for rel, hunks in files:
        path = find(rel)
        if path is None:
            # new file: hunks must be pure additions
            lines = []
            for _, old_lines, new_lines in hunks:
                if old_lines:
                    raise SystemExit(f"{rel}: missing base file for non-add hunk")
                lines.extend(new_lines)
            path = os.path.join(ROOT, "smali", rel)
            os.makedirs(os.path.dirname(path), exist_ok=True)
            open(path, "w").write("\n".join(lines) + "\n")
            created += 1
            continue
        lines = open(path, errors="ignore").read().splitlines()
        # transforms are not perfectly deterministic (method order can vary),
        # so locate each hunk by its context, nearest the recorded line
        for old_start, old_lines, new_lines in hunks:
            if not old_lines:
                pos = min(old_start, len(lines))
                lines[pos:pos] = new_lines
                continue
            cands = [i for i in range(len(lines) - len(old_lines) + 1)
                     if lines[i:i + len(old_lines)] == old_lines]
            if not cands:
                raise SystemExit(
                    f"{rel}: context not found near line {old_start}: {old_lines[:2]}")
            pos = min(cands, key=lambda i: abs(i - (old_start - 1)))
            lines[pos:pos + len(old_lines)] = new_lines
        open(path, "w").write("\n".join(lines) + "\n")
        applied += 1
    print(f"smali patch: {applied} files patched, {created} created")

if __name__ == "__main__":
    main()
