.class public Landroid/media/MediaCodec$LinearBlock;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public map()Ljava/nio/ByteBuffer;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public static obtain(I[Ljava/lang/String;)Landroid/media/MediaCodec$LinearBlock;
    .locals 2
    new-instance v0, Landroid/media/MediaCodec$LinearBlock;
    invoke-direct {v0}, Landroid/media/MediaCodec$LinearBlock;-><init>()V
    return-object v0
.end method

.method public recycle()V
    .locals 2
    return-void
.end method
