.class public final Lshim/time/Duration;
.super Ljava/lang/Object;
.source "Duration.java"


# static fields
.field public static final ZERO:Lshim/time/Duration;


# instance fields
.field private final nanos:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 4
    new-instance v0, Lshim/time/Duration;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lshim/time/Duration;-><init>(J)V

    sput-object v0, Lshim/time/Duration;->ZERO:Lshim/time/Duration;

    return-void
.end method

.method private constructor <init>(J)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lshim/time/Duration;->nanos:J

    return-void
.end method

.method public static of(JLshim/time/temporal/TemporalUnit;)Lshim/time/Duration;
    .locals 3

    .line 14
    new-instance v0, Lshim/time/Duration;

    invoke-interface {p2}, Lshim/time/temporal/TemporalUnit;->getDuration()Lshim/time/Duration;

    move-result-object p2

    iget-wide v1, p2, Lshim/time/Duration;->nanos:J

    mul-long p0, p0, v1

    invoke-direct {v0, p0, p1}, Lshim/time/Duration;-><init>(J)V

    return-object v0
.end method

.method public static ofDays(J)Lshim/time/Duration;
    .locals 2

    .line 13
    const-wide/32 v0, 0x15180

    mul-long p0, p0, v0

    invoke-static {p0, p1}, Lshim/time/Duration;->ofSeconds(J)Lshim/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static ofHours(J)Lshim/time/Duration;
    .locals 2

    .line 12
    const-wide/16 v0, 0xe10

    mul-long p0, p0, v0

    invoke-static {p0, p1}, Lshim/time/Duration;->ofSeconds(J)Lshim/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static ofMillis(J)Lshim/time/Duration;
    .locals 3

    .line 8
    new-instance v0, Lshim/time/Duration;

    const-wide/32 v1, 0xf4240

    mul-long p0, p0, v1

    invoke-direct {v0, p0, p1}, Lshim/time/Duration;-><init>(J)V

    return-object v0
.end method

.method public static ofMinutes(J)Lshim/time/Duration;
    .locals 2

    .line 11
    const-wide/16 v0, 0x3c

    mul-long p0, p0, v0

    invoke-static {p0, p1}, Lshim/time/Duration;->ofSeconds(J)Lshim/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static ofNanos(J)Lshim/time/Duration;
    .locals 1

    .line 7
    new-instance v0, Lshim/time/Duration;

    invoke-direct {v0, p0, p1}, Lshim/time/Duration;-><init>(J)V

    return-object v0
.end method

.method public static ofSeconds(J)Lshim/time/Duration;
    .locals 3

    .line 9
    new-instance v0, Lshim/time/Duration;

    const-wide/32 v1, 0x3b9aca00

    mul-long p0, p0, v1

    invoke-direct {v0, p0, p1}, Lshim/time/Duration;-><init>(J)V

    return-object v0
.end method

.method public static ofSeconds(JJ)Lshim/time/Duration;
    .locals 3

    .line 10
    new-instance v0, Lshim/time/Duration;

    const-wide/32 v1, 0x3b9aca00

    mul-long p0, p0, v1

    add-long/2addr p0, p2

    invoke-direct {v0, p0, p1}, Lshim/time/Duration;-><init>(J)V

    return-object v0
.end method


# virtual methods
.method public getSeconds()J
    .locals 4

    .line 16
    iget-wide v0, p0, Lshim/time/Duration;->nanos:J

    const-wide/32 v2, 0x3b9aca00

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public plusNanos(J)Lshim/time/Duration;
    .locals 3

    .line 18
    new-instance v0, Lshim/time/Duration;

    iget-wide v1, p0, Lshim/time/Duration;->nanos:J

    add-long/2addr v1, p1

    invoke-direct {v0, v1, v2}, Lshim/time/Duration;-><init>(J)V

    return-object v0
.end method

.method public toDays()J
    .locals 4

    .line 17
    invoke-virtual {p0}, Lshim/time/Duration;->getSeconds()J

    move-result-wide v0

    const-wide/32 v2, 0x15180

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public toMillis()J
    .locals 4

    .line 15
    iget-wide v0, p0, Lshim/time/Duration;->nanos:J

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lshim/time/Duration;->getSeconds()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "S"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
