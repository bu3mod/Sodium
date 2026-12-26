.class public Landroid/app/BroadcastOptions;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public toBundle()Landroid/os/Bundle;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public static makeBasic()Landroid/app/BroadcastOptions;
    .locals 2
    new-instance v0, Landroid/app/BroadcastOptions;
    invoke-direct {v0}, Landroid/app/BroadcastOptions;-><init>()V
    return-object v0
.end method

.method public setShareIdentityEnabled(Z)Landroid/app/BroadcastOptions;
    .locals 2
    return-object p0
.end method
