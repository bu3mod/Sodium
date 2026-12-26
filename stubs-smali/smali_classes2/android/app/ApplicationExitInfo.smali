.class public Landroid/app/ApplicationExitInfo;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getTraceInputStream()Ljava/io/InputStream;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getProcessStateSummary()[B
    .locals 2
    const/4 v0, 0x0
    new-array v0, v0, [B
    return-object v0
.end method

.method public getTimestamp()J
    .locals 2
    const-wide/16 v0, 0x0
    return-wide v0
.end method

.method public getPid()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getReason()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
