.class public Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(J)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/security/identity/IdentityCredential;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/security/identity/PresentationSession;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljavax/crypto/KeyAgreement;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getMac()Ljavax/crypto/Mac;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getKeyAgreement()Ljavax/crypto/KeyAgreement;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getSignature()Ljava/security/Signature;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getCipher()Ljavax/crypto/Cipher;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getIdentityCredential()Landroid/security/identity/IdentityCredential;
    .locals 2
    new-instance v0, Landroid/security/identity/IdentityCredential;
    invoke-direct {v0}, Landroid/security/identity/IdentityCredential;-><init>()V
    return-object v0
.end method

.method public getPresentationSession()Landroid/security/identity/PresentationSession;
    .locals 2
    new-instance v0, Landroid/security/identity/PresentationSession;
    invoke-direct {v0}, Landroid/security/identity/PresentationSession;-><init>()V
    return-object v0
.end method

.method public getOperationHandle()J
    .locals 2
    const-wide/16 v0, 0x0
    return-wide v0
.end method
