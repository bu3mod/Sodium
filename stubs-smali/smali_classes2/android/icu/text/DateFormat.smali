.class public Landroid/icu/text/DateFormat;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getInstanceForSkeleton(Ljava/lang/String;Ljava/util/Locale;)Landroid/icu/text/DateFormat;
    .locals 2
    new-instance v0, Landroid/icu/text/DateFormat;
    invoke-direct {v0}, Landroid/icu/text/DateFormat;-><init>()V
    return-object v0
.end method

.method public format(Ljava/util/Date;)Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method

.method public setContext(Landroid/icu/text/DisplayContext;)V
    .locals 2
    return-void
.end method

.method public setTimeZone(Landroid/icu/util/TimeZone;)V
    .locals 2
    return-void
.end method
