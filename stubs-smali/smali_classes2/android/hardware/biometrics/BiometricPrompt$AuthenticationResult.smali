.class public Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getCryptoObject()Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;
    .locals 2
    new-instance v0, Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;
    invoke-direct {v0}, Landroid/hardware/biometrics/BiometricPrompt$CryptoObject;-><init>()V
    return-object v0
.end method

.method public getAuthenticationType()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
