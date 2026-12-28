.class public Lshim/Shim;
.super Ljava/lang/Object;
.source "Shim.java"


# static fields
.field private static watchdogStarted:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I
    .locals 1

    .line 51
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static createDeviceProtectedStorageContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 0

    .line 50
    return-object p0
.end method

.method public static displayGetMode(Ljava/lang/Object;)Landroid/view/Display$Mode;
    .locals 0

    .line 72
    const/4 p0, 0x0

    return-object p0
.end method

.method public static displayGetSupportedModes(Ljava/lang/Object;)[Landroid/view/Display$Mode;
    .locals 0

    .line 73
    const/4 p0, 0x0

    return-object p0
.end method

.method public static displayIsHdr(Ljava/lang/Object;)Z
    .locals 0

    .line 74
    const/4 p0, 0x0

    return p0
.end method

.method public static displayIsWideColorGamut(Ljava/lang/Object;)Z
    .locals 0

    .line 71
    const/4 p0, 0x0

    return p0
.end method

.method public static fixEditableText(Ljava/lang/Object;)V
    .locals 4

    .line 6
    :try_start_0
    const-class v0, Landroid/widget/TextView;

    const-string v1, "mText"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 7
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 8
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 9
    instance-of v3, v2, Landroid/text/Editable;

    if-nez v3, :cond_1

    .line 10
    new-instance v3, Landroid/text/SpannableStringBuilder;

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    check-cast v2, Ljava/lang/CharSequence;

    :goto_0
    invoke-direct {v3, v2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 11
    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object v2, v3

    .line 14
    :cond_1
    :try_start_1
    const-class v0, Landroid/widget/TextView;

    const-string v3, "mTransformed"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 16
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 17
    :catch_0
    move-exception p0

    :cond_2
    :goto_1
    goto :goto_2

    .line 18
    :catch_1
    move-exception p0

    :goto_2
    nop

    .line 19
    return-void
.end method

.method public static getCodeCacheDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 49
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "code_cache"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    return-object v0
.end method

.method public static getColor(Landroid/content/Context;I)I
    .locals 2
    :try_start_gc
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    :try_end_gc
    .catch Ljava/lang/Exception; {:try_start_gc .. :try_end_gc} :catch_gc
    const v0, -0x10000
    if-ne v1, v0, :done_gc
    invoke-static {p0, p1}, Lshim/Shim;->resolveThemedColor(Landroid/content/Context;I)I
    move-result v1
    :done_gc
    return v1
    :catch_gc
    move-exception v0
    invoke-static {p0, p1}, Lshim/Shim;->resolveThemedColor(Landroid/content/Context;I)I
    move-result v1
    return v1
.end method

.method public static getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    .locals 2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v1
    const v0, -0x10000
    if-ne v1, v0, :done_csl
    invoke-static {p0, p1}, Lshim/Shim;->resolveThemedColor(Landroid/content/Context;I)I
    move-result v1
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
    :done_csl
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public static getDataDir(Landroid/content/Context;)Ljava/io/File;
    .locals 1

    .line 47
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 2
    :try_start_gd
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1, p1, v0}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
    :try_end_gd
    .catch Ljava/lang/Throwable; {:try_start_gd .. :try_end_gd} :catch_gd
    :catch_gd
    move-exception v0
    new-instance v0, Landroid/graphics/drawable/AnimationDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/AnimationDrawable;-><init>()V
    return-object v0
.end method

.method public static getEditableText(Ljava/lang/Object;)Landroid/text/Editable;
    .locals 3

    .line 22
    const-string v0, ""

    :try_start_0
    const-class v1, Landroid/widget/TextView;

    const-string v2, "mText"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 23
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 24
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 25
    instance-of v1, p0, Landroid/text/Editable;

    if-eqz v1, :cond_0

    check-cast p0, Landroid/text/Editable;

    return-object p0

    .line 26
    :cond_0
    new-instance v1, Landroid/text/SpannableStringBuilder;

    if-nez p0, :cond_1

    move-object p0, v0

    goto :goto_0

    :cond_1
    check-cast p0, Ljava/lang/CharSequence;

    :goto_0
    invoke-direct {v1, p0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 27
    :catch_0
    move-exception p0

    .line 28
    new-instance p0, Landroid/text/SpannableStringBuilder;

    invoke-direct {p0, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public static getLongVersionCode(Landroid/content/pm/PackageInfo;)J
    .locals 2

    .line 46
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v0, p0

    return-wide v0
.end method

.method public static getNoBackupFilesDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 48
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    const-string v1, "no_backup"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    return-object v0
.end method

.method public static getProcessName()Ljava/lang/String;
    .locals 5

    .line 33
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    const-string v1, "/proc/self/cmdline"

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 34
    const/16 v1, 0x100

    new-array v1, v1, [B

    .line 35
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    .line 36
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 37
    if-lez v2, :cond_1

    .line 38
    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 39
    :goto_0
    if-ge v3, v2, :cond_0

    aget-byte v4, v1, v3

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 40
    :cond_0
    new-instance v2, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v2, v1, v0, v3, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 42
    :catch_0
    move-exception v0

    :cond_1
    nop

    .line 43
    const-string v0, "org.chromium.chrome"

    return-object v0
.end method

.method public static is64Bit()Z
    .locals 1

    .line 55
    const/4 v0, 0x0

    return v0
.end method

.method public static log(Ljava/lang/String;)V
    .locals 2

    .line 56
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    const-string v1, "shimlog"

    nop

    invoke-static {}, Lshim/Shim;->startWatchdog()V

    return-void
.end method

.method public static logInt(Ljava/lang/String;I)V
    .locals 1

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "shimlog"

    nop

    return-void
.end method

.method public static logThrowable(Ljava/lang/Object;)V
    .locals 2

    .line 75
    const-string v0, "caught"

    check-cast p0, Ljava/lang/Throwable;

    const-string v1, "shimcatch"

    nop

    return-void
.end method

.method private static declared-synchronized startWatchdog()V
    .locals 3

    const-class v0, Lshim/Shim;

    monitor-enter v0

    .line 59
    :try_start_0
    sget-boolean v1, Lshim/Shim;->watchdogStarted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lshim/Shim;->watchdogStarted:Z

    .line 60
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lshim/Shim$1;

    invoke-direct {v2}, Lshim/Shim$1;-><init>()V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 68
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 69
    monitor-exit v0

    return-void

    .line 58
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static bakeArgs([Ljava/lang/String;)[Ljava/lang/String;
    .locals 4
    if-nez p0, :has_args
    const/4 v0, 0x5
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0x0
    const-string v2, "chrome"
    aput-object v2, v0, v1
    const/4 v1, 0x1
    const-string v2, "--disable-features=PartitionAllocAndroidFastTls"
    aput-object v2, v0, v1
    const/4 v1, 0x2
    const-string v2, "--renderer-process-limit=3"
    aput-object v2, v0, v1
    const/4 v1, 0x3
    const-string v2, "--disable-site-isolation-trials"
    aput-object v2, v0, v1
    const/4 v1, 0x4
    const-string v2, "--enable-low-end-device-mode"
    aput-object v2, v0, v1
    return-object v0
    :has_args
    array-length v0, p0
    const/4 v1, 0x0
    :loop
    if-ge v1, v0, :append
    aget-object v2, p0, v1
    if-eqz v2, :next
    const-string v3, "PartitionAllocAndroidFastTls"
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :next
    return-object p0
    :next
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :append
    add-int/lit8 v1, v0, 0x4
    new-array v1, v1, [Ljava/lang/String;
    const/4 v2, 0x0
    invoke-static {p0, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    const-string v2, "--disable-features=PartitionAllocAndroidFastTls"
    aput-object v2, v1, v0
    add-int/lit8 v3, v0, 0x1
    const-string v2, "--renderer-process-limit=3"
    aput-object v2, v1, v3
    add-int/lit8 v3, v0, 0x2
    const-string v2, "--disable-site-isolation-trials"
    aput-object v2, v1, v3
    add-int/lit8 v3, v0, 0x3
    const-string v2, "--enable-low-end-device-mode"
    aput-object v2, v1, v3
    return-object v1
.end method

.method public static resolveThemedColor(Landroid/content/Context;I)I
    .locals 8
    const v5, -0x10000
    :try_start_rt
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;
    move-result-object v1
    const/4 v2, 0x0
    :loop_rt
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    move-result v3
    const/4 v4, 0x1
    if-eq v3, v4, :done_parse_rt
    const/4 v4, 0x2
    if-ne v3, v4, :loop_rt
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;
    move-result-object v3
    const-string v4, "item"
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :loop_rt
    invoke-interface {v1}, Landroid/util/AttributeSet;->getAttributeCount()I
    move-result v6
    const/4 v7, 0x0
    :attr_loop_rt
    if-ge v7, v6, :loop_rt
    invoke-interface {v1, v7}, Landroid/util/AttributeSet;->getAttributeNameResource(I)I
    move-result v3
    const v4, 0x10101a5
    if-ne v3, v4, :attr_next_rt
    invoke-interface {v1, v7}, Landroid/util/AttributeSet;->getAttributeValue(I)Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :attr_next_rt
    const/4 v4, 0x1
    :try_parse_rt
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
    :try_parse_end_rt
    .catch Ljava/lang/Exception; {:try_parse_rt .. :try_parse_end_rt} :catch_parse_rt
    goto :attr_next_rt
    :catch_parse_rt
    move-exception v3
    :attr_next_rt
    add-int/lit8 v7, v7, 0x1
    goto :attr_loop_rt
    :done_parse_rt
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    if-eqz v2, :fail_rt
    new-instance v1, Landroid/util/TypedValue;
    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v0
    const/4 v3, 0x1
    invoke-virtual {v0, v2, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z
    move-result v0
    if-eqz v0, :fail_rt
    iget v0, v1, Landroid/util/TypedValue;->type:I
    const/16 v3, 0x10
    if-lt v0, v3, :check_ref_rt
    const/16 v3, 0x1f
    if-gt v0, v3, :check_ref_rt
    iget v5, v1, Landroid/util/TypedValue;->data:I
    return v5
    :check_ref_rt
    iget v0, v1, Landroid/util/TypedValue;->resourceId:I
    if-eqz v0, :fail_rt
    if-eq v0, p1, :fail_rt
    invoke-static {p0, v0}, Lshim/Shim;->getColor(Landroid/content/Context;I)I
    move-result v5
    return v5
    :try_end_rt
    .catch Ljava/lang/Throwable; {:try_start_rt .. :try_end_rt} :catch_rt
    :fail_rt
    return v5
    :catch_rt
    move-exception v0
    return v5
.end method

.method public static castOrThrow0(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/RuntimeException;
    if-nez v0, :cast_ok_castOrThrow0
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow0
    return-object p0
.end method

.method public static castOrThrow1(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/app/PendingIntent$CanceledException;
    if-nez v0, :cast_ok_castOrThrow1
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow1
    return-object p0
.end method

.method public static castOrThrow2(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/io/IOException;
    if-nez v0, :cast_ok_castOrThrow2
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow2
    return-object p0
.end method

.method public static castOrThrow3(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/content/pm/PackageManager$NameNotFoundException;
    if-nez v0, :cast_ok_castOrThrow3
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow3
    return-object p0
.end method

.method public static castOrThrow4(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/app/ForegroundServiceStartNotAllowedException;
    if-nez v0, :cast_ok_castOrThrow4
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow4
    return-object p0
.end method

.method public static castOrThrow5(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/NullPointerException;
    if-nez v0, :cast_ok_castOrThrow5
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow5
    return-object p0
.end method

.method public static castOrThrow6(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/view/InflateException;
    if-nez v0, :cast_ok_castOrThrow6
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow6
    return-object p0
.end method

.method public static castOrThrow7(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/Exception;
    if-nez v0, :cast_ok_castOrThrow7
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow7
    return-object p0
.end method

.method public static castOrThrow8(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/ClassNotFoundException;
    if-nez v0, :cast_ok_castOrThrow8
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow8
    return-object p0
.end method

.method public static castOrThrow9(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/os/RemoteException;
    if-nez v0, :cast_ok_castOrThrow9
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow9
    return-object p0
.end method

.method public static castOrThrow10(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/SecurityException;
    if-nez v0, :cast_ok_castOrThrow10
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow10
    return-object p0
.end method

.method public static castOrThrow11(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/NumberFormatException;
    if-nez v0, :cast_ok_castOrThrow11
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow11
    return-object p0
.end method

.method public static castOrThrow12(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/content/IntentSender$SendIntentException;
    if-nez v0, :cast_ok_castOrThrow12
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow12
    return-object p0
.end method

.method public static castOrThrow13(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/NoSuchFieldException;
    if-nez v0, :cast_ok_castOrThrow13
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow13
    return-object p0
.end method

.method public static castOrThrow14(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lorg/xmlpull/v1/XmlPullParserException;
    if-nez v0, :cast_ok_castOrThrow14
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow14
    return-object p0
.end method

.method public static castOrThrow15(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/ClassCastException;
    if-nez v0, :cast_ok_castOrThrow15
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow15
    return-object p0
.end method

.method public static castOrThrow16(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/os/BadParcelableException;
    if-nez v0, :cast_ok_castOrThrow16
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow16
    return-object p0
.end method

.method public static castOrThrow17(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/NoSuchMethodException;
    if-nez v0, :cast_ok_castOrThrow17
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow17
    return-object p0
.end method

.method public static castOrThrow18(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroidx/datastore/preferences/protobuf/InvalidProtocolBufferException;
    if-nez v0, :cast_ok_castOrThrow18
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow18
    return-object p0
.end method

.method public static castOrThrow19(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/util/IllegalFormatException;
    if-nez v0, :cast_ok_castOrThrow19
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow19
    return-object p0
.end method

.method public static castOrThrow20(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/IllegalStateException;
    if-nez v0, :cast_ok_castOrThrow20
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow20
    return-object p0
.end method

.method public static castOrThrow21(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/ArrayIndexOutOfBoundsException;
    if-nez v0, :cast_ok_castOrThrow21
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow21
    return-object p0
.end method

.method public static castOrThrow22(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/nio/file/AtomicMoveNotSupportedException;
    if-nez v0, :cast_ok_castOrThrow22
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow22
    return-object p0
.end method

.method public static castOrThrow23(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/UnsatisfiedLinkError;
    if-nez v0, :cast_ok_castOrThrow23
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow23
    return-object p0
.end method

.method public static castOrThrow24(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lorg/chromium/mojo/bindings/DeserializationException;
    if-nez v0, :cast_ok_castOrThrow24
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow24
    return-object p0
.end method

.method public static castOrThrow25(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/security/NoSuchAlgorithmException;
    if-nez v0, :cast_ok_castOrThrow25
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow25
    return-object p0
.end method

.method public static castOrThrow26(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/ReflectiveOperationException;
    if-nez v0, :cast_ok_castOrThrow26
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow26
    return-object p0
.end method

.method public static castOrThrow27(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/util/concurrent/CancellationException;
    if-nez v0, :cast_ok_castOrThrow27
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow27
    return-object p0
.end method

.method public static castOrThrow28(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/android/gms/cast/framework/ModuleUnavailableException;
    if-nez v0, :cast_ok_castOrThrow28
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow28
    return-object p0
.end method

.method public static castOrThrow29(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/IllegalArgumentException;
    if-nez v0, :cast_ok_castOrThrow29
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow29
    return-object p0
.end method

.method public static castOrThrow30(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/android/play/core/splitinstall/internal/zzbx;
    if-nez v0, :cast_ok_castOrThrow30
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow30
    return-object p0
.end method

.method public static castOrThrow31(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    if-nez v0, :cast_ok_castOrThrow31
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow31
    return-object p0
.end method

.method public static castOrThrow32(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/util/concurrent/ExecutionException;
    if-nez v0, :cast_ok_castOrThrow32
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow32
    return-object p0
.end method

.method public static castOrThrow33(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/net/UnknownHostException;
    if-nez v0, :cast_ok_castOrThrow33
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow33
    return-object p0
.end method

.method public static castOrThrow34(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/IllegalAccessException;
    if-nez v0, :cast_ok_castOrThrow34
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow34
    return-object p0
.end method

.method public static castOrThrow35(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lkotlinx/coroutines/TimeoutCancellationException;
    if-nez v0, :cast_ok_castOrThrow35
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow35
    return-object p0
.end method

.method public static castOrThrow36(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/mlkit/genai/common/GenAiException;
    if-nez v0, :cast_ok_castOrThrow36
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow36
    return-object p0
.end method

.method public static castOrThrow37(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/os/DeadObjectException;
    if-nez v0, :cast_ok_castOrThrow37
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow37
    return-object p0
.end method

.method public static castOrThrow38(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lorg/json/JSONException;
    if-nez v0, :cast_ok_castOrThrow38
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow38
    return-object p0
.end method

.method public static castOrThrow39(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/util/concurrent/RejectedExecutionException;
    if-nez v0, :cast_ok_castOrThrow39
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow39
    return-object p0
.end method

.method public static castOrThrow40(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroidx/pdf/PdfEditApplyException;
    if-nez v0, :cast_ok_castOrThrow40
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow40
    return-object p0
.end method

.method public static castOrThrow41(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lkotlinx/coroutines/flow/internal/AbortFlowException;
    if-nez v0, :cast_ok_castOrThrow41
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow41
    return-object p0
.end method

.method public static castOrThrow42(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/InstantiationException;
    if-nez v0, :cast_ok_castOrThrow42
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow42
    return-object p0
.end method

.method public static castOrThrow43(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/protobuf/InvalidProtocolBufferException;
    if-nez v0, :cast_ok_castOrThrow43
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow43
    return-object p0
.end method

.method public static castOrThrow44(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/android/gms/dynamite/DynamiteModule$LoadingException;
    if-nez v0, :cast_ok_castOrThrow44
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow44
    return-object p0
.end method

.method public static castOrThrow45(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/IndexOutOfBoundsException;
    if-nez v0, :cast_ok_castOrThrow45
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow45
    return-object p0
.end method

.method public static castOrThrow46(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/text/ParseException;
    if-nez v0, :cast_ok_castOrThrow46
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow46
    return-object p0
.end method

.method public static castOrThrow47(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/OutOfMemoryError;
    if-nez v0, :cast_ok_castOrThrow47
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow47
    return-object p0
.end method

.method public static castOrThrow48(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/content/ActivityNotFoundException;
    if-nez v0, :cast_ok_castOrThrow48
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow48
    return-object p0
.end method

.method public static castOrThrow49(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/AbstractMethodError;
    if-nez v0, :cast_ok_castOrThrow49
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow49
    return-object p0
.end method

.method public static castOrThrow50(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/InterruptedException;
    if-nez v0, :cast_ok_castOrThrow50
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow50
    return-object p0
.end method

.method public static castOrThrow51(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/android/gms/tasks/RuntimeExecutionException;
    if-nez v0, :cast_ok_castOrThrow51
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow51
    return-object p0
.end method

.method public static castOrThrow52(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroidx/datastore/preferences/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    if-nez v0, :cast_ok_castOrThrow52
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow52
    return-object p0
.end method

.method public static castOrThrow53(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/io/FileNotFoundException;
    if-nez v0, :cast_ok_castOrThrow53
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow53
    return-object p0
.end method

.method public static castOrThrow54(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/net/MalformedURLException;
    if-nez v0, :cast_ok_castOrThrow54
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow54
    return-object p0
.end method

.method public static castOrThrow55(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroidx/pdf/PdfDocument$DocumentClosedException;
    if-nez v0, :cast_ok_castOrThrow55
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow55
    return-object p0
.end method

.method public static castOrThrow56(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/android/gms/common/internal/zzak;
    if-nez v0, :cast_ok_castOrThrow56
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow56
    return-object p0
.end method

.method public static castOrThrow57(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/AssertionError;
    if-nez v0, :cast_ok_castOrThrow57
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow57
    return-object p0
.end method

.method public static castOrThrow58(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/security/PrivilegedActionException;
    if-nez v0, :cast_ok_castOrThrow58
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow58
    return-object p0
.end method

.method public static castOrThrow59(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/content/res/Resources$NotFoundException;
    if-nez v0, :cast_ok_castOrThrow59
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow59
    return-object p0
.end method

.method public static castOrThrow60(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/ArithmeticException;
    if-nez v0, :cast_ok_castOrThrow60
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow60
    return-object p0
.end method

.method public static castOrThrow61(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/util/NoSuchElementException;
    if-nez v0, :cast_ok_castOrThrow61
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow61
    return-object p0
.end method

.method public static castOrThrow62(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/security/cert/CertificateException;
    if-nez v0, :cast_ok_castOrThrow62
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow62
    return-object p0
.end method

.method public static castOrThrow63(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/firebase/components/InvalidRegistrarException;
    if-nez v0, :cast_ok_castOrThrow63
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow63
    return-object p0
.end method

.method public static castOrThrow64(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/common/io/BaseEncoding$DecodingException;
    if-nez v0, :cast_ok_castOrThrow64
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow64
    return-object p0
.end method

.method public static castOrThrow65(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/security/DigestException;
    if-nez v0, :cast_ok_castOrThrow65
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow65
    return-object p0
.end method

.method public static castOrThrow66(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/net/SocketTimeoutException;
    if-nez v0, :cast_ok_castOrThrow66
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow66
    return-object p0
.end method

.method public static castOrThrow67(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/NoClassDefFoundError;
    if-nez v0, :cast_ok_castOrThrow67
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow67
    return-object p0
.end method

.method public static castOrThrow68(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/net/ProtocolException;
    if-nez v0, :cast_ok_castOrThrow68
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow68
    return-object p0
.end method

.method public static castOrThrow69(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/vr/dynamite/client/d;
    if-nez v0, :cast_ok_castOrThrow69
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow69
    return-object p0
.end method

.method public static castOrThrow70(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/android/gms/internal/mlkit_genai_prompt/zzbfg;
    if-nez v0, :cast_ok_castOrThrow70
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow70
    return-object p0
.end method

.method public static castOrThrow71(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/io/UnsupportedEncodingException;
    if-nez v0, :cast_ok_castOrThrow71
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow71
    return-object p0
.end method

.method public static castOrThrow72(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/net/URISyntaxException;
    if-nez v0, :cast_ok_castOrThrow72
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow72
    return-object p0
.end method

.method public static castOrThrow73(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lorg/chromium/base/library_loader/ProcessInitException;
    if-nez v0, :cast_ok_castOrThrow73
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow73
    return-object p0
.end method

.method public static castOrThrow74(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/system/ErrnoException;
    if-nez v0, :cast_ok_castOrThrow74
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow74
    return-object p0
.end method

.method public static castOrThrow75(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lorg/chromium/mojo/system/MojoException;
    if-nez v0, :cast_ok_castOrThrow75
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow75
    return-object p0
.end method

.method public static castOrThrow76(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lorg/chromium/mojo/bindings/BadMessageException;
    if-nez v0, :cast_ok_castOrThrow76
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow76
    return-object p0
.end method

.method public static castOrThrow77(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/security/InvalidKeyException;
    if-nez v0, :cast_ok_castOrThrow77
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow77
    return-object p0
.end method

.method public static castOrThrow78(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroidx/credentials/exceptions/GetCredentialException;
    if-nez v0, :cast_ok_castOrThrow78
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow78
    return-object p0
.end method

.method public static castOrThrow79(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/security/cert/CertificateEncodingException;
    if-nez v0, :cast_ok_castOrThrow79
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow79
    return-object p0
.end method

.method public static castOrThrow80(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/media/NotProvisionedException;
    if-nez v0, :cast_ok_castOrThrow80
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow80
    return-object p0
.end method

.method public static castOrThrow81(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/hardware/camera2/CameraAccessException;
    if-nez v0, :cast_ok_castOrThrow81
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow81
    return-object p0
.end method

.method public static castOrThrow82(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/reflect/UndeclaredThrowableException;
    if-nez v0, :cast_ok_castOrThrow82
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow82
    return-object p0
.end method

.method public static castOrThrow83(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/nfc/TagLostException;
    if-nez v0, :cast_ok_castOrThrow83
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow83
    return-object p0
.end method

.method public static castOrThrow84(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lorg/chromium/components/signin/PatternMatcher$IllegalPatternException;
    if-nez v0, :cast_ok_castOrThrow84
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow84
    return-object p0
.end method

.method public static castOrThrow85(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/NoSuchMethodError;
    if-nez v0, :cast_ok_castOrThrow85
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow85
    return-object p0
.end method

.method public static castOrThrow86(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/media/UnsupportedSchemeException;
    if-nez v0, :cast_ok_castOrThrow86
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow86
    return-object p0
.end method

.method public static castOrThrow87(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/media/MediaCryptoException;
    if-nez v0, :cast_ok_castOrThrow87
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow87
    return-object p0
.end method

.method public static castOrThrow88(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/media/DeniedByServerException;
    if-nez v0, :cast_ok_castOrThrow88
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow88
    return-object p0
.end method

.method public static castOrThrow89(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/media/MediaDrm$MediaDrmStateException;
    if-nez v0, :cast_ok_castOrThrow89
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow89
    return-object p0
.end method

.method public static castOrThrow90(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/media/MediaDrm$SessionException;
    if-nez v0, :cast_ok_castOrThrow90
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow90
    return-object p0
.end method

.method public static castOrThrow91(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/media/MediaCodec$CodecException;
    if-nez v0, :cast_ok_castOrThrow91
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow91
    return-object p0
.end method

.method public static castOrThrow92(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/media/MediaCodec$CryptoException;
    if-nez v0, :cast_ok_castOrThrow92
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow92
    return-object p0
.end method

.method public static castOrThrow93(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/security/InvalidAlgorithmParameterException;
    if-nez v0, :cast_ok_castOrThrow93
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow93
    return-object p0
.end method

.method public static castOrThrow94(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/security/KeyStoreException;
    if-nez v0, :cast_ok_castOrThrow94
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow94
    return-object p0
.end method

.method public static castOrThrow95(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/ar/core/exceptions/UnavailableDeviceNotCompatibleException;
    if-nez v0, :cast_ok_castOrThrow95
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow95
    return-object p0
.end method

.method public static castOrThrow96(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lorg/chromium/components/webxr/ArCoreShim$UnavailableDeviceNotCompatibleException;
    if-nez v0, :cast_ok_castOrThrow96
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow96
    return-object p0
.end method

.method public static castOrThrow97(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lkotlinx/coroutines/DispatchException;
    if-nez v0, :cast_ok_castOrThrow97
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow97
    return-object p0
.end method

.method public static castOrThrow98(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/mlkit/common/MlKitException;
    if-nez v0, :cast_ok_castOrThrow98
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow98
    return-object p0
.end method

.method public static castOrThrow99(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/util/ConcurrentModificationException;
    if-nez v0, :cast_ok_castOrThrow99
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow99
    return-object p0
.end method

.method public static castOrThrow100(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/android/gms/iid/zzp;
    if-nez v0, :cast_ok_castOrThrow100
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow100
    return-object p0
.end method

.method public static castOrThrow101(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/security/GeneralSecurityException;
    if-nez v0, :cast_ok_castOrThrow101
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow101
    return-object p0
.end method

.method public static castOrThrow102(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroid/database/sqlite/SQLiteDatabaseLockedException;
    if-nez v0, :cast_ok_castOrThrow102
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow102
    return-object p0
.end method

.method public static castOrThrow103(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/reflect/InvocationTargetException;
    if-nez v0, :cast_ok_castOrThrow103
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow103
    return-object p0
.end method

.method public static castOrThrow104(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/firebase/installations/FirebaseInstallationsException;
    if-nez v0, :cast_ok_castOrThrow104
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow104
    return-object p0
.end method

.method public static castOrThrow105(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Lcom/google/ar/core/exceptions/FatalException;
    if-nez v0, :cast_ok_castOrThrow105
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow105
    return-object p0
.end method

.method public static castOrThrow106(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/util/MissingFormatArgumentException;
    if-nez v0, :cast_ok_castOrThrow106
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow106
    return-object p0
.end method

.method public static castOrThrow107(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/CloneNotSupportedException;
    if-nez v0, :cast_ok_castOrThrow107
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow107
    return-object p0
.end method

.method public static castOrThrow108(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Landroidx/datastore/core/CorruptionException;
    if-nez v0, :cast_ok_castOrThrow108
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow108
    return-object p0
.end method

.method public static castOrThrow109(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    instance-of v0, p0, Ljava/lang/Error;
    if-nez v0, :cast_ok_castOrThrow109
    check-cast p0, Ljava/lang/Throwable;
    throw p0
    :cast_ok_castOrThrow109
    return-object p0
.end method

.method public static getDefaultSharedPreferencesName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "_preferences"
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static createBitmap(IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    .locals 1
    invoke-static {p0, p1, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
    invoke-virtual {v0, p3}, Landroid/graphics/Bitmap;->setHasAlpha(Z)V
    return-object v0
.end method
