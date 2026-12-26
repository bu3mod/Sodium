.class public Landroid/credentials/CreateCredentialRequest$Builder;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/Bundle;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public setIsSystemProviderRequired(Z)Landroid/credentials/CreateCredentialRequest$Builder;
    .locals 2
    return-object p0
.end method

.method public setAlwaysSendAppInfoToProvider(Z)Landroid/credentials/CreateCredentialRequest$Builder;
    .locals 2
    return-object p0
.end method

.method public setOrigin(Ljava/lang/String;)Landroid/credentials/CreateCredentialRequest$Builder;
    .locals 2
    return-object p0
.end method

.method public build()Landroid/credentials/CreateCredentialRequest;
    .locals 2
    new-instance v0, Landroid/credentials/CreateCredentialRequest;
    invoke-direct {v0}, Landroid/credentials/CreateCredentialRequest;-><init>()V
    return-object v0
.end method
