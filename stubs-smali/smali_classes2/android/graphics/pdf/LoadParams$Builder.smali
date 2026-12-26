.class public Landroid/graphics/pdf/LoadParams$Builder;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public setPassword(Ljava/lang/String;)Landroid/graphics/pdf/LoadParams$Builder;
    .locals 2
    return-object p0
.end method

.method public build()Landroid/graphics/pdf/LoadParams;
    .locals 2
    new-instance v0, Landroid/graphics/pdf/LoadParams;
    invoke-direct {v0}, Landroid/graphics/pdf/LoadParams;-><init>()V
    return-object v0
.end method
