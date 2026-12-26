.class public Landroid/app/HandoffActivityParams$Builder;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public setAllowHandoffWithoutPackageInstalled(Z)Landroid/app/HandoffActivityParams$Builder;
    .locals 2
    return-object p0
.end method

.method public build()Landroid/app/HandoffActivityParams;
    .locals 2
    new-instance v0, Landroid/app/HandoffActivityParams;
    invoke-direct {v0}, Landroid/app/HandoffActivityParams;-><init>()V
    return-object v0
.end method
