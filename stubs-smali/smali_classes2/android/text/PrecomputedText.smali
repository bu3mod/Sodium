.class public Landroid/text/PrecomputedText;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getSpans(IILjava/lang/Class;)[Ljava/lang/Object;
    .locals 2
    const/4 v0, 0x0
    new-array v0, v0, [Ljava/lang/Object;
    return-object v0
.end method

.method public setSpan(Ljava/lang/Object;III)V
    .locals 2
    return-void
.end method

.method public static create(Ljava/lang/CharSequence;Landroid/text/PrecomputedText$Params;)Landroid/text/PrecomputedText;
    .locals 2
    new-instance v0, Landroid/text/PrecomputedText;
    invoke-direct {v0}, Landroid/text/PrecomputedText;-><init>()V
    return-object v0
.end method

.method public removeSpan(Ljava/lang/Object;)V
    .locals 2
    return-void
.end method
