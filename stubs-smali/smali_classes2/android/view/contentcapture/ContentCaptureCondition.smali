.class public Landroid/view/contentcapture/ContentCaptureCondition;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getFlags()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getLocusId()Landroid/content/LocusId;
    .locals 2
    new-instance v0, Landroid/content/LocusId;
    invoke-direct {v0}, Landroid/content/LocusId;-><init>()V
    return-object v0
.end method
