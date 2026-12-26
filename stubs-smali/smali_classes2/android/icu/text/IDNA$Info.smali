.class public Landroid/icu/text/IDNA$Info;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getErrors()Ljava/util/Set;
    .locals 2
    new-instance v0, Ljava/util/HashSet;
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V
    return-object v0
.end method

.method public hasErrors()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
