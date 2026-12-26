.class public Landroid/graphics/RenderEffect;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static createColorFilterEffect(Landroid/graphics/ColorFilter;)Landroid/graphics/RenderEffect;
    .locals 2
    new-instance v0, Landroid/graphics/RenderEffect;
    invoke-direct {v0}, Landroid/graphics/RenderEffect;-><init>()V
    return-object v0
.end method

.method public static createBlurEffect(FFLandroid/graphics/RenderEffect;Landroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;
    .locals 2
    new-instance v0, Landroid/graphics/RenderEffect;
    invoke-direct {v0}, Landroid/graphics/RenderEffect;-><init>()V
    return-object v0
.end method
