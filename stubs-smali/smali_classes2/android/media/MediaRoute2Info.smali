.class public Landroid/media/MediaRoute2Info;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getDescription()Ljava/lang/CharSequence;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getIconUri()Landroid/net/Uri;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getDeduplicationIds()Ljava/util/Set;
    .locals 2
    new-instance v0, Ljava/util/HashSet;
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V
    return-object v0
.end method

.method public getRequiredPermissions()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public getExtras()Landroid/os/Bundle;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getName()Ljava/lang/CharSequence;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getConnectionState()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getType()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getFeatures()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public isSystemRoute()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getVolumeMax()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getVolumeHandling()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getVolume()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
