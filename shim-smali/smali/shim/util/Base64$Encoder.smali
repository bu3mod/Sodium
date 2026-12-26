.class public final Lshim/util/Base64$Encoder;
.super Ljava/lang/Object;
.source "Base64.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lshim/util/Base64;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Encoder"
.end annotation


# instance fields
.field private pad:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    const/4 v0, 0x1

    iput-boolean v0, p0, Lshim/util/Base64$Encoder;->pad:Z

    return-void
.end method


# virtual methods
.method public encode([B)[B
    .locals 0

    .line 11
    invoke-virtual {p0, p1}, Lshim/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    return-object p1
.end method

.method public encodeToString([B)Ljava/lang/String;
    .locals 1

    .line 7
    nop

    .line 8
    iget-boolean v0, p0, Lshim/util/Base64$Encoder;->pad:Z

    if-nez v0, :cond_0

    const/16 v0, 0xb

    goto :goto_0

    :cond_0
    const/16 v0, 0xa

    .line 9
    :goto_0
    invoke-static {p1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public withoutPadding()Lshim/util/Base64$Encoder;
    .locals 1

    .line 5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lshim/util/Base64$Encoder;->pad:Z

    return-object p0
.end method
