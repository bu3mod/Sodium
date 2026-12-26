.class public Landroid/os/LocaleList;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>([Ljava/util/Locale;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public isEmpty()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public hashCode()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public static getDefault()Landroid/os/LocaleList;
    .locals 2
    new-instance v0, Landroid/os/LocaleList;
    invoke-direct {v0}, Landroid/os/LocaleList;-><init>()V
    return-object v0
.end method

.method public static forLanguageTags(Ljava/lang/String;)Landroid/os/LocaleList;
    .locals 2
    new-instance v0, Landroid/os/LocaleList;
    invoke-direct {v0}, Landroid/os/LocaleList;-><init>()V
    return-object v0
.end method

.method public static getEmptyLocaleList()Landroid/os/LocaleList;
    .locals 2
    new-instance v0, Landroid/os/LocaleList;
    invoke-direct {v0}, Landroid/os/LocaleList;-><init>()V
    return-object v0
.end method

.method public get(I)Ljava/util/Locale;
    .locals 2
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v0
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public static getAdjustedDefault()Landroid/os/LocaleList;
    .locals 2
    new-instance v0, Landroid/os/LocaleList;
    invoke-direct {v0}, Landroid/os/LocaleList;-><init>()V
    return-object v0
.end method

.method public toLanguageTags()Ljava/lang/String;
    .locals 2
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v0
    invoke-virtual {v0}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static setDefault(Landroid/os/LocaleList;)V
    .locals 2
    return-void
.end method

.method public size()I
    .locals 2
    const/4 v0, 0x1
    return v0
.end method
