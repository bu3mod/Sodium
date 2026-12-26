.class public final Lshim/time/LocalDate;
.super Ljava/lang/Object;
.source "LocalDate.java"

# interfaces
.implements Lshim/time/chrono/ChronoLocalDate;


# instance fields
.field private final d:I

.field private final m:I

.field private final y:I


# direct methods
.method private constructor <init>(III)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lshim/time/LocalDate;->y:I

    iput p2, p0, Lshim/time/LocalDate;->m:I

    iput p3, p0, Lshim/time/LocalDate;->d:I

    return-void
.end method

.method public static now(Lshim/time/ZoneId;)Lshim/time/LocalDate;
    .locals 4

    .line 7
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p0

    new-instance v0, Lshim/time/LocalDate;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    add-int/2addr v3, v1

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-direct {v0, v2, v3, p0}, Lshim/time/LocalDate;-><init>(III)V

    return-object v0
.end method

.method public static of(III)Lshim/time/LocalDate;
    .locals 1

    .line 8
    new-instance v0, Lshim/time/LocalDate;

    invoke-direct {v0, p0, p1, p2}, Lshim/time/LocalDate;-><init>(III)V

    return-object v0
.end method

.method public static of(ILshim/time/Month;I)Lshim/time/LocalDate;
    .locals 1

    .line 9
    new-instance v0, Lshim/time/LocalDate;

    invoke-virtual {p1}, Lshim/time/Month;->getValue()I

    move-result p1

    invoke-direct {v0, p0, p1, p2}, Lshim/time/LocalDate;-><init>(III)V

    return-object v0
.end method

.method public static parse(Ljava/lang/CharSequence;)Lshim/time/LocalDate;
    .locals 4

    .line 10
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lshim/time/LocalDate;

    const/4 v1, 0x0

    aget-object v1, p0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    aget-object p0, p0, v3

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-direct {v0, v1, v2, p0}, Lshim/time/LocalDate;-><init>(III)V

    return-object v0
.end method


# virtual methods
.method public atStartOfDay(Lshim/time/ZoneId;)Lshim/time/ZonedDateTime;
    .locals 7

    .line 16
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iget v1, p0, Lshim/time/LocalDate;->y:I

    iget v0, p0, Lshim/time/LocalDate;->m:I

    add-int/lit8 v2, v0, -0x1

    iget v3, p0, Lshim/time/LocalDate;->d:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v6}, Ljava/util/Calendar;->set(IIIIII)V

    const/16 v0, 0xe

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->set(II)V

    new-instance v0, Lshim/time/ZonedDateTime;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lshim/time/ZonedDateTime;-><init>(J)V

    return-object v0
.end method

.method public getDayOfMonth()I
    .locals 1

    .line 13
    iget v0, p0, Lshim/time/LocalDate;->d:I

    return v0
.end method

.method public getMonthValue()I
    .locals 1

    .line 12
    iget v0, p0, Lshim/time/LocalDate;->m:I

    return v0
.end method

.method public getYear()I
    .locals 1

    .line 11
    iget v0, p0, Lshim/time/LocalDate;->y:I

    return v0
.end method

.method public isBefore(Lshim/time/chrono/ChronoLocalDate;)Z
    .locals 1

    .line 15
    invoke-virtual {p0}, Lshim/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 17
    iget v0, p0, Lshim/time/LocalDate;->y:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lshim/time/LocalDate;->m:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lshim/time/LocalDate;->d:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    const-string v0, "%04d-%02d-%02d"

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public withMonth(I)Lshim/time/LocalDate;
    .locals 3

    .line 14
    new-instance v0, Lshim/time/LocalDate;

    iget v1, p0, Lshim/time/LocalDate;->y:I

    iget v2, p0, Lshim/time/LocalDate;->d:I

    invoke-direct {v0, v1, p1, v2}, Lshim/time/LocalDate;-><init>(III)V

    return-object v0
.end method
