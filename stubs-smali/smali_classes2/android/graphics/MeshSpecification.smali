.class public Landroid/graphics/MeshSpecification;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static make([Landroid/graphics/MeshSpecification$Attribute;I[Landroid/graphics/MeshSpecification$Varying;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/MeshSpecification;
    .locals 2
    new-instance v0, Landroid/graphics/MeshSpecification;
    invoke-direct {v0}, Landroid/graphics/MeshSpecification;-><init>()V
    return-object v0
.end method

.method public hashCode()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public static make([Landroid/graphics/MeshSpecification$Attribute;I[Landroid/graphics/MeshSpecification$Varying;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/ColorSpace;I)Landroid/graphics/MeshSpecification;
    .locals 2
    new-instance v0, Landroid/graphics/MeshSpecification;
    invoke-direct {v0}, Landroid/graphics/MeshSpecification;-><init>()V
    return-object v0
.end method
