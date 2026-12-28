#!/usr/bin/env python3
"""Long-press selection crash: getSystemService("textclassification")
returns null before API 26 (KYV41 7.1.1), SelectionPopupControllerImpl
calls createTextClassificationSession on it -> NPE. Null-guard it."""
import os
rel = "org/chromium/content/browser/selection/SelectionPopupControllerImpl.smali"
for sub in ["smali", "smali_classes2", "smali_classes3"]:
    p = os.path.join("smali-out", sub, rel)
    if not os.path.exists(p):
        continue
    s = open(p).read()
    old = """    check-cast v4, Landroid/view/textclassifier/TextClassificationManager;

    .line 131
    .line 132
    invoke-virtual {v4, v0}, Landroid/view/textclassifier/TextClassificationManager;->createTextClassificationSession(Landroid/view/textclassifier/TextClassificationContext;)Landroid/view/textclassifier/TextClassifier;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    iput-object v0, p1, Lute;->b:Landroid/view/textclassifier/TextClassifier;"""
    new = """    check-cast v4, Landroid/view/textclassifier/TextClassificationManager;
    if-eqz v4, :tcm_null
    invoke-virtual {v4, v0}, Landroid/view/textclassifier/TextClassificationManager;->createTextClassificationSession(Landroid/view/textclassifier/TextClassificationContext;)Landroid/view/textclassifier/TextClassifier;
    move-result-object v0
    goto :tcm_done
    :tcm_null
    sget-object v0, Landroid/view/textclassifier/TextClassifier;->NO_OP:Landroid/view/textclassifier/TextClassifier;
    :tcm_done
    iput-object v0, p1, Lute;->b:Landroid/view/textclassifier/TextClassifier;"""
    if old in s:
        open(p, "w").write(s.replace(old, new))
        print("textclassifier null guard patched", p)
    else:
        print("WARN pattern not found", p)
