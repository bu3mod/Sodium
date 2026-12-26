.class public Landroid/view/contentcapture/ContentCaptureManager;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public isContentCaptureEnabled()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getContentCaptureConditions()Ljava/util/Set;
    .locals 2
    new-instance v0, Ljava/util/HashSet;
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V
    return-object v0
.end method

.method public removeData(Landroid/view/contentcapture/DataRemovalRequest;)V
    .locals 2
    return-void
.end method

.method public shareData(Landroid/view/contentcapture/DataShareRequest;Ljava/util/concurrent/Executor;Landroid/view/contentcapture/DataShareWriteAdapter;)V
    .locals 2
    return-void
.end method

.method public getServiceComponentName()Landroid/content/ComponentName;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method
