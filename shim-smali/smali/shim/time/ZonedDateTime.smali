.class public final Lshim/time/ZonedDateTime;
.super Ljava/lang/Object;
.source "ZonedDateTime.java"

# interfaces
.implements Lshim/time/chrono/ChronoZonedDateTime;


# instance fields
.field private final milli:J


# direct methods
.method public constructor <init>(J)V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lshim/time/ZonedDateTime;->milli:J

    return-void
.end method


# virtual methods
.method public toInstant()Lshim/time/Instant;
    .locals 3

    .line 6
    new-instance v0, Lshim/time/Instant;

    iget-wide v1, p0, Lshim/time/ZonedDateTime;->milli:J

    invoke-direct {v0, v1, v2}, Lshim/time/Instant;-><init>(J)V

    return-object v0
.end method
