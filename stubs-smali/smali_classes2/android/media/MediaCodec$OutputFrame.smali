.class public Landroid/media/MediaCodec$OutputFrame;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getLinearBlock()Landroid/media/MediaCodec$LinearBlock;
    .locals 2
    new-instance v0, Landroid/media/MediaCodec$LinearBlock;
    invoke-direct {v0}, Landroid/media/MediaCodec$LinearBlock;-><init>()V
    return-object v0
.end method

.method public getHardwareBuffer()Landroid/hardware/HardwareBuffer;
    .locals 2
    new-instance v0, Landroid/hardware/HardwareBuffer;
    invoke-direct {v0}, Landroid/hardware/HardwareBuffer;-><init>()V
    return-object v0
.end method
