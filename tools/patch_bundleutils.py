import pathlib, re
p = pathlib.Path("smali-out/smali/org/chromium/base/BundleUtils.smali")
s = p.read_text()
start = s.index(".method public static f(Landroid/content/Context;Ljava/lang/ClassLoader;)V")
end = s.index(".end method", start) + len(".end method")
new = """.method public static f(Landroid/content/Context;Ljava/lang/ClassLoader;)V
    .locals 2
    :try_start_bu
    invoke-static {p0}, Lcl3;->c(Landroid/content/Context;)Landroid/content/Context;
    move-result-object p0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const-string v1, "mClassLoader"
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v0
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_bu
    .catch Ljava/lang/Throwable; {:try_start_bu .. :try_end_bu} :catch_bu
    return-void
    :catch_bu
    move-exception v0
    return-void
.end method"""
s = s[:start] + new + s[end:]
p.write_text(s)
print("BundleUtils.f guarded")
