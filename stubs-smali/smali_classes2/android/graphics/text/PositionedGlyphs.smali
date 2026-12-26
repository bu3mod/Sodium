.class public Landroid/graphics/text/PositionedGlyphs;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public glyphCount()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getFont(I)Landroid/graphics/fonts/Font;
    .locals 2
    new-instance v0, Landroid/graphics/fonts/Font;
    invoke-direct {v0}, Landroid/graphics/fonts/Font;-><init>()V
    return-object v0
.end method
