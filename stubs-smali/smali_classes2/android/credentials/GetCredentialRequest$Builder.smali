.class public Landroid/credentials/GetCredentialRequest$Builder;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/os/Bundle;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public setOrigin(Ljava/lang/String;)Landroid/credentials/GetCredentialRequest$Builder;
    .locals 2
    return-object p0
.end method

.method public addCredentialOption(Landroid/credentials/CredentialOption;)Landroid/credentials/GetCredentialRequest$Builder;
    .locals 2
    return-object p0
.end method

.method public build()Landroid/credentials/GetCredentialRequest;
    .locals 2
    new-instance v0, Landroid/credentials/GetCredentialRequest;
    invoke-direct {v0}, Landroid/credentials/GetCredentialRequest;-><init>()V
    return-object v0
.end method
