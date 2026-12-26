.class public final Lshim/time/LocalDateTime;
.super Ljava/lang/Object;
.source "LocalDateTime.java"

# interfaces
.implements Lshim/time/temporal/TemporalAccessor;


# instance fields
.field private final milli:J


# direct methods
.method public constructor <init>(J)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lshim/time/LocalDateTime;->milli:J

    return-void
.end method


# virtual methods
.method public format(Lshim/time/format/DateTimeFormatter;)Ljava/lang/String;
    .locals 0

    .line 7
    invoke-virtual {p1, p0}, Lshim/time/format/DateTimeFormatter;->format(Lshim/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 8
    new-instance v0, Ljava/util/Date;

    iget-wide v1, p0, Lshim/time/LocalDateTime;->milli:J

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
