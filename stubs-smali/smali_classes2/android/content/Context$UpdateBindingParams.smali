.class public Landroid/content/Context$UpdateBindingParams;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public setRebind(Landroid/content/Context$BindServiceFlags;)V
    .locals 2
    return-void
.end method

.method public setUnbind()V
    .locals 2
    return-void
.end method

.method public getConnection()Landroid/content/ServiceConnection;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public isUnbind()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public isRebind()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getFlags()Landroid/content/Context$BindServiceFlags;
    .locals 2
    new-instance v0, Landroid/content/Context$BindServiceFlags;
    invoke-direct {v0}, Landroid/content/Context$BindServiceFlags;-><init>()V
    return-object v0
.end method
