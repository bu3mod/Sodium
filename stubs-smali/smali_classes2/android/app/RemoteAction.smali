.class public Landroid/app/RemoteAction;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getTitle()Ljava/lang/CharSequence;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public setEnabled(Z)V
    .locals 2
    return-void
.end method

.method public getActionIntent()Landroid/app/PendingIntent;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getIcon()Landroid/graphics/drawable/Icon;
    .locals 2
    new-instance v0, Landroid/graphics/drawable/Icon;
    invoke-direct {v0}, Landroid/graphics/drawable/Icon;-><init>()V
    return-object v0
.end method

.method public getContentDescription()Ljava/lang/CharSequence;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method
