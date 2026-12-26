.class public Lshim/time/ZoneId;
.super Ljava/lang/Object;
.source "ZoneId.java"


# instance fields
.field protected final id:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lshim/time/ZoneId;->id:Ljava/lang/String;

    return-void
.end method

.method public static of(Ljava/lang/String;)Lshim/time/ZoneId;
    .locals 1

    .line 6
    new-instance v0, Lshim/time/ZoneId;

    invoke-direct {v0, p0}, Lshim/time/ZoneId;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static systemDefault()Lshim/time/ZoneId;
    .locals 2

    .line 5
    new-instance v0, Lshim/time/ZoneId;

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lshim/time/ZoneId;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 7
    iget-object v0, p0, Lshim/time/ZoneId;->id:Ljava/lang/String;

    return-object v0
.end method
