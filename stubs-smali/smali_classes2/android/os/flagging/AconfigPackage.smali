.class public Landroid/os/flagging/AconfigPackage;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getBooleanFlagValue(Ljava/lang/String;Z)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public static load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;
    .locals 2
    new-instance v0, Landroid/os/flagging/AconfigPackage;
    invoke-direct {v0}, Landroid/os/flagging/AconfigPackage;-><init>()V
    return-object v0
.end method
