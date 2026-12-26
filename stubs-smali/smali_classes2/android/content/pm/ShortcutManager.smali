.class public Landroid/content/pm/ShortcutManager;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public disableShortcuts(Ljava/util/List;)V
    .locals 2
    return-void
.end method

.method public removeDynamicShortcuts(Ljava/util/List;)V
    .locals 2
    return-void
.end method

.method public removeLongLivedShortcuts(Ljava/util/List;)V
    .locals 2
    return-void
.end method

.method public getDynamicShortcuts()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public requestPinShortcut(Landroid/content/pm/ShortcutInfo;Landroid/content/IntentSender;)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public reportShortcutUsed(Ljava/lang/String;)V
    .locals 2
    return-void
.end method

.method public getShortcuts(I)Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public pushDynamicShortcut(Landroid/content/pm/ShortcutInfo;)V
    .locals 2
    return-void
.end method

.method public isRequestPinShortcutSupported()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public addDynamicShortcuts(Ljava/util/List;)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
