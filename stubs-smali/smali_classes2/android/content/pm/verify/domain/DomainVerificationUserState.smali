.class public Landroid/content/pm/verify/domain/DomainVerificationUserState;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public isLinkHandlingAllowed()Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getHostToStateMap()Ljava/util/Map;
    .locals 2
    new-instance v0, Ljava/util/HashMap;
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V
    return-object v0
.end method
