.class public final enum Lshim/time/temporal/ChronoUnit;
.super Ljava/lang/Enum;
.source "ChronoUnit.java"

# interfaces
.implements Lshim/time/temporal/TemporalUnit;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lshim/time/temporal/ChronoUnit;",
        ">;",
        "Lshim/time/temporal/TemporalUnit;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lshim/time/temporal/ChronoUnit;

.field public static final enum DAYS:Lshim/time/temporal/ChronoUnit;

.field public static final enum HOURS:Lshim/time/temporal/ChronoUnit;

.field public static final enum MICROS:Lshim/time/temporal/ChronoUnit;

.field public static final enum MILLIS:Lshim/time/temporal/ChronoUnit;

.field public static final enum MINUTES:Lshim/time/temporal/ChronoUnit;

.field public static final enum MONTHS:Lshim/time/temporal/ChronoUnit;

.field public static final enum NANOS:Lshim/time/temporal/ChronoUnit;

.field public static final enum SECONDS:Lshim/time/temporal/ChronoUnit;

.field public static final enum WEEKS:Lshim/time/temporal/ChronoUnit;

.field public static final enum YEARS:Lshim/time/temporal/ChronoUnit;


# instance fields
.field private final nanos:J


# direct methods
.method private static synthetic $values()[Lshim/time/temporal/ChronoUnit;
    .locals 3

    .line 3
    const/16 v0, 0xa

    new-array v0, v0, [Lshim/time/temporal/ChronoUnit;

    sget-object v1, Lshim/time/temporal/ChronoUnit;->NANOS:Lshim/time/temporal/ChronoUnit;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lshim/time/temporal/ChronoUnit;->MICROS:Lshim/time/temporal/ChronoUnit;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lshim/time/temporal/ChronoUnit;->MILLIS:Lshim/time/temporal/ChronoUnit;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lshim/time/temporal/ChronoUnit;->SECONDS:Lshim/time/temporal/ChronoUnit;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lshim/time/temporal/ChronoUnit;->MINUTES:Lshim/time/temporal/ChronoUnit;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lshim/time/temporal/ChronoUnit;->HOURS:Lshim/time/temporal/ChronoUnit;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lshim/time/temporal/ChronoUnit;->DAYS:Lshim/time/temporal/ChronoUnit;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lshim/time/temporal/ChronoUnit;->WEEKS:Lshim/time/temporal/ChronoUnit;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Lshim/time/temporal/ChronoUnit;->MONTHS:Lshim/time/temporal/ChronoUnit;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    sget-object v1, Lshim/time/temporal/ChronoUnit;->YEARS:Lshim/time/temporal/ChronoUnit;

    const/16 v2, 0x9

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 4
    new-instance v0, Lshim/time/temporal/ChronoUnit;

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-string v4, "NANOS"

    invoke-direct {v0, v4, v1, v2, v3}, Lshim/time/temporal/ChronoUnit;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lshim/time/temporal/ChronoUnit;->NANOS:Lshim/time/temporal/ChronoUnit;

    new-instance v0, Lshim/time/temporal/ChronoUnit;

    const/4 v1, 0x1

    const-wide/16 v2, 0x3e8

    const-string v4, "MICROS"

    invoke-direct {v0, v4, v1, v2, v3}, Lshim/time/temporal/ChronoUnit;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lshim/time/temporal/ChronoUnit;->MICROS:Lshim/time/temporal/ChronoUnit;

    new-instance v0, Lshim/time/temporal/ChronoUnit;

    const/4 v1, 0x2

    const-wide/32 v2, 0xf4240

    const-string v4, "MILLIS"

    invoke-direct {v0, v4, v1, v2, v3}, Lshim/time/temporal/ChronoUnit;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lshim/time/temporal/ChronoUnit;->MILLIS:Lshim/time/temporal/ChronoUnit;

    new-instance v0, Lshim/time/temporal/ChronoUnit;

    const/4 v1, 0x3

    const-wide/32 v2, 0x3b9aca00

    const-string v4, "SECONDS"

    invoke-direct {v0, v4, v1, v2, v3}, Lshim/time/temporal/ChronoUnit;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lshim/time/temporal/ChronoUnit;->SECONDS:Lshim/time/temporal/ChronoUnit;

    .line 5
    new-instance v0, Lshim/time/temporal/ChronoUnit;

    const/4 v1, 0x4

    const-wide v2, 0xdf8475800L

    const-string v4, "MINUTES"

    invoke-direct {v0, v4, v1, v2, v3}, Lshim/time/temporal/ChronoUnit;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lshim/time/temporal/ChronoUnit;->MINUTES:Lshim/time/temporal/ChronoUnit;

    new-instance v0, Lshim/time/temporal/ChronoUnit;

    const/4 v1, 0x5

    const-wide v2, 0x34630b8a000L

    const-string v4, "HOURS"

    invoke-direct {v0, v4, v1, v2, v3}, Lshim/time/temporal/ChronoUnit;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lshim/time/temporal/ChronoUnit;->HOURS:Lshim/time/temporal/ChronoUnit;

    new-instance v0, Lshim/time/temporal/ChronoUnit;

    const/4 v1, 0x6

    const-wide v2, 0x4e94914f0000L

    const-string v4, "DAYS"

    invoke-direct {v0, v4, v1, v2, v3}, Lshim/time/temporal/ChronoUnit;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lshim/time/temporal/ChronoUnit;->DAYS:Lshim/time/temporal/ChronoUnit;

    .line 6
    new-instance v0, Lshim/time/temporal/ChronoUnit;

    const/4 v1, 0x7

    const-wide v2, 0x2260ff9290000L

    const-string v4, "WEEKS"

    invoke-direct {v0, v4, v1, v2, v3}, Lshim/time/temporal/ChronoUnit;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lshim/time/temporal/ChronoUnit;->WEEKS:Lshim/time/temporal/ChronoUnit;

    new-instance v0, Lshim/time/temporal/ChronoUnit;

    const/16 v1, 0x8

    const-wide v2, 0x9356907420000L

    const-string v4, "MONTHS"

    invoke-direct {v0, v4, v1, v2, v3}, Lshim/time/temporal/ChronoUnit;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lshim/time/temporal/ChronoUnit;->MONTHS:Lshim/time/temporal/ChronoUnit;

    new-instance v0, Lshim/time/temporal/ChronoUnit;

    const/16 v1, 0x9

    const-wide v2, 0x7009d32da30000L

    const-string v4, "YEARS"

    invoke-direct {v0, v4, v1, v2, v3}, Lshim/time/temporal/ChronoUnit;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lshim/time/temporal/ChronoUnit;->YEARS:Lshim/time/temporal/ChronoUnit;

    .line 3
    invoke-static {}, Lshim/time/temporal/ChronoUnit;->$values()[Lshim/time/temporal/ChronoUnit;

    move-result-object v0

    sput-object v0, Lshim/time/temporal/ChronoUnit;->$VALUES:[Lshim/time/temporal/ChronoUnit;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-wide p3, p0, Lshim/time/temporal/ChronoUnit;->nanos:J

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lshim/time/temporal/ChronoUnit;
    .locals 1

    .line 3
    const-class v0, Lshim/time/temporal/ChronoUnit;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lshim/time/temporal/ChronoUnit;

    return-object p0
.end method

.method public static values()[Lshim/time/temporal/ChronoUnit;
    .locals 1

    .line 3
    sget-object v0, Lshim/time/temporal/ChronoUnit;->$VALUES:[Lshim/time/temporal/ChronoUnit;

    invoke-virtual {v0}, [Lshim/time/temporal/ChronoUnit;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lshim/time/temporal/ChronoUnit;

    return-object v0
.end method


# virtual methods
.method public getDuration()Lshim/time/Duration;
    .locals 2

    .line 9
    iget-wide v0, p0, Lshim/time/temporal/ChronoUnit;->nanos:J

    invoke-static {v0, v1}, Lshim/time/Duration;->ofNanos(J)Lshim/time/Duration;

    move-result-object v0

    return-object v0
.end method
