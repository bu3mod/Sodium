.class public final Lshim/time/ZoneOffset;
.super Lshim/time/ZoneId;
.source "ZoneOffset.java"


# static fields
.field public static final UTC:Lshim/time/ZoneOffset;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 3
    new-instance v0, Lshim/time/ZoneOffset;

    const-string v1, "Z"

    invoke-direct {v0, v1}, Lshim/time/ZoneOffset;-><init>(Ljava/lang/String;)V

    sput-object v0, Lshim/time/ZoneOffset;->UTC:Lshim/time/ZoneOffset;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 4
    invoke-direct {p0, p1}, Lshim/time/ZoneId;-><init>(Ljava/lang/String;)V

    return-void
.end method
