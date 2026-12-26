.class public final Lshim/time/format/DateTimeFormatter;
.super Ljava/lang/Object;
.source "DateTimeFormatter.java"


# static fields
.field public static final ISO_LOCAL_DATE:Lshim/time/format/DateTimeFormatter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 5
    new-instance v0, Lshim/time/format/DateTimeFormatter;

    invoke-direct {v0}, Lshim/time/format/DateTimeFormatter;-><init>()V

    sput-object v0, Lshim/time/format/DateTimeFormatter;->ISO_LOCAL_DATE:Lshim/time/format/DateTimeFormatter;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ofPattern(Ljava/lang/String;Ljava/util/Locale;)Lshim/time/format/DateTimeFormatter;
    .locals 0

    .line 6
    new-instance p0, Lshim/time/format/DateTimeFormatter;

    invoke-direct {p0}, Lshim/time/format/DateTimeFormatter;-><init>()V

    return-object p0
.end method


# virtual methods
.method public format(Lshim/time/temporal/TemporalAccessor;)Ljava/lang/String;
    .locals 0

    .line 7
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method
