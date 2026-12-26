.class public Landroid/credentials/GetCredentialResponse;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getCredential()Landroid/credentials/Credential;
    .locals 2
    new-instance v0, Landroid/credentials/Credential;
    invoke-direct {v0}, Landroid/credentials/Credential;-><init>()V
    return-object v0
.end method
