.class public Landroid/view/SurfaceControlViewHost;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/Display;Landroid/os/IBinder;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public setView(Landroid/view/View;II)V
    .locals 2
    return-void
.end method

.method public release()V
    .locals 2
    return-void
.end method

.method public relayout(II)V
    .locals 2
    return-void
.end method

.method public getSurfacePackage()Landroid/view/SurfaceControlViewHost$SurfacePackage;
    .locals 2
    new-instance v0, Landroid/view/SurfaceControlViewHost$SurfacePackage;
    invoke-direct {v0}, Landroid/view/SurfaceControlViewHost$SurfacePackage;-><init>()V
    return-object v0
.end method
