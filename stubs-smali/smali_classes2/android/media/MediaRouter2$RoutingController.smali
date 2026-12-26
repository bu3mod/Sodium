.class public Landroid/media/MediaRouter2$RoutingController;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getDeselectableRoutes()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public getRoutingSessionInfo()Landroid/media/RoutingSessionInfo;
    .locals 2
    new-instance v0, Landroid/media/RoutingSessionInfo;
    invoke-direct {v0}, Landroid/media/RoutingSessionInfo;-><init>()V
    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public release()V
    .locals 2
    return-void
.end method

.method public setVolume(I)V
    .locals 2
    return-void
.end method

.method public getSelectedRoutes()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public getControlHints()Landroid/os/Bundle;
    .locals 2
    const/4 v0, 0x0
    return-object v0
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

.method public getSelectableRoutes()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public isReleased()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
