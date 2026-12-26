.class public abstract Lshim/time/Clock;
.super Ljava/lang/Object;
.source "Clock.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static systemUTC()Lshim/time/Clock;
    .locals 1

    .line 3
    new-instance v0, Lshim/time/Clock$1;

    invoke-direct {v0}, Lshim/time/Clock$1;-><init>()V

    return-object v0
.end method


# virtual methods
.method public abstract millis()J
.end method
