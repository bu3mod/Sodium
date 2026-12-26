.class public final Lshim/util/Base64;
.super Ljava/lang/Object;
.source "Base64.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lshim/util/Base64$Encoder;,
        Lshim/util/Base64$Decoder;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDecoder()Lshim/util/Base64$Decoder;
    .locals 1

    .line 20
    new-instance v0, Lshim/util/Base64$Decoder;

    invoke-direct {v0}, Lshim/util/Base64$Decoder;-><init>()V

    return-object v0
.end method

.method public static getEncoder()Lshim/util/Base64$Encoder;
    .locals 1

    .line 19
    new-instance v0, Lshim/util/Base64$Encoder;

    invoke-direct {v0}, Lshim/util/Base64$Encoder;-><init>()V

    return-object v0
.end method

.method public static getUrlDecoder()Lshim/util/Base64$Decoder;
    .locals 1

    .line 18
    new-instance v0, Lshim/util/Base64$Decoder;

    invoke-direct {v0}, Lshim/util/Base64$Decoder;-><init>()V

    return-object v0
.end method

.method public static getUrlEncoder()Lshim/util/Base64$Encoder;
    .locals 1

    .line 17
    new-instance v0, Lshim/util/Base64$Encoder;

    invoke-direct {v0}, Lshim/util/Base64$Encoder;-><init>()V

    return-object v0
.end method
