.class public Landroid/security/keystore/KeyGenParameterSpec$Builder;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public build()Landroid/security/keystore/KeyGenParameterSpec;
    .locals 2
    new-instance v0, Landroid/security/keystore/KeyGenParameterSpec;
    invoke-direct {v0}, Landroid/security/keystore/KeyGenParameterSpec;-><init>()V
    return-object v0
.end method

.method public setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;
    .locals 2
    return-object p0
.end method

.method public setIsStrongBoxBacked(Z)Landroid/security/keystore/KeyGenParameterSpec$Builder;
    .locals 2
    return-object p0
.end method
