.class public Landroid/app/ApplicationStartInfo;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getStartComponent()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getStartupTimestamps()Ljava/util/Map;
    .locals 2
    new-instance v0, Ljava/util/HashMap;
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V
    return-object v0
.end method

.method public getStartType()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
