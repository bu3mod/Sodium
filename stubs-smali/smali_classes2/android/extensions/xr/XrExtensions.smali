.class public Landroid/extensions/xr/XrExtensions;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getSpatialApiVersion()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public static getPreviewApiVersion()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public setSpatialContinuityHint(Landroid/app/Activity;Landroid/extensions/xr/node/Vec3;Landroid/extensions/xr/node/Quatf;)V
    .locals 2
    return-void
.end method

.method public clearSpatialContinuityHint(Landroid/app/Activity;)V
    .locals 2
    return-void
.end method

.method public getConfig()Landroid/extensions/xr/Config;
    .locals 2
    new-instance v0, Landroid/extensions/xr/Config;
    invoke-direct {v0}, Landroid/extensions/xr/Config;-><init>()V
    return-object v0
.end method
