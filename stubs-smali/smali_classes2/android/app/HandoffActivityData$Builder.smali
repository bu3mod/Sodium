.class public Landroid/app/HandoffActivityData$Builder;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/content/ComponentName;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public build()Landroid/app/HandoffActivityData;
    .locals 2
    new-instance v0, Landroid/app/HandoffActivityData;
    invoke-direct {v0}, Landroid/app/HandoffActivityData;-><init>()V
    return-object v0
.end method

.method public setFallbackUri(Landroid/net/Uri;)Landroid/app/HandoffActivityData$Builder;
    .locals 2
    return-object p0
.end method

.method public setExtras(Landroid/os/PersistableBundle;)Landroid/app/HandoffActivityData$Builder;
    .locals 2
    return-object p0
.end method
