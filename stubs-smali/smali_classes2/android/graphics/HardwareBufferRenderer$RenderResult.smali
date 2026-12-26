.class public Landroid/graphics/HardwareBufferRenderer$RenderResult;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getFence()Landroid/hardware/SyncFence;
    .locals 2
    new-instance v0, Landroid/hardware/SyncFence;
    invoke-direct {v0}, Landroid/hardware/SyncFence;-><init>()V
    return-object v0
.end method

.method public getStatus()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
