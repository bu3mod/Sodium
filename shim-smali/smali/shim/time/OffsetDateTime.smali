.class public final Lshim/time/OffsetDateTime;
.super Ljava/lang/Object;
.source "OffsetDateTime.java"


# instance fields
.field private final milli:J


# direct methods
.method public constructor <init>(J)V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lshim/time/OffsetDateTime;->milli:J

    return-void
.end method


# virtual methods
.method public toLocalDateTime()Lshim/time/LocalDateTime;
    .locals 3

    .line 5
    new-instance v0, Lshim/time/LocalDateTime;

    iget-wide v1, p0, Lshim/time/OffsetDateTime;->milli:J

    invoke-direct {v0, v1, v2}, Lshim/time/LocalDateTime;-><init>(J)V

    return-object v0
.end method
