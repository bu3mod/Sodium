.class public Landroid/icu/text/ListFormatter;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public format(Ljava/util/Collection;)Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public static getInstance(Ljava/util/Locale;)Landroid/icu/text/ListFormatter;
    .locals 2
    new-instance v0, Landroid/icu/text/ListFormatter;
    invoke-direct {v0}, Landroid/icu/text/ListFormatter;-><init>()V
    return-object v0
.end method
