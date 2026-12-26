.class public Landroid/app/LocaleManager;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getApplicationLocales()Landroid/os/LocaleList;
    .locals 2
    new-instance v0, Landroid/os/LocaleList;
    invoke-direct {v0}, Landroid/os/LocaleList;-><init>()V
    return-object v0
.end method

.method public setApplicationLocales(Landroid/os/LocaleList;)V
    .locals 2
    return-void
.end method

.method public getSystemLocales()Landroid/os/LocaleList;
    .locals 2
    new-instance v0, Landroid/os/LocaleList;
    invoke-direct {v0}, Landroid/os/LocaleList;-><init>()V
    return-object v0
.end method
