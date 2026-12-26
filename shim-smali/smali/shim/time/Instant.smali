.class public final Lshim/time/Instant;
.super Ljava/lang/Object;
.source "Instant.java"


# instance fields
.field private final milli:J


# direct methods
.method public constructor <init>(J)V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lshim/time/Instant;->milli:J

    return-void
.end method


# virtual methods
.method public atOffset(Lshim/time/ZoneOffset;)Lshim/time/OffsetDateTime;
    .locals 2

    .line 6
    new-instance p1, Lshim/time/OffsetDateTime;

    iget-wide v0, p0, Lshim/time/Instant;->milli:J

    invoke-direct {p1, v0, v1}, Lshim/time/OffsetDateTime;-><init>(J)V

    return-object p1
.end method

.method public toEpochMilli()J
    .locals 2

    .line 5
    iget-wide v0, p0, Lshim/time/Instant;->milli:J

    return-wide v0
.end method
