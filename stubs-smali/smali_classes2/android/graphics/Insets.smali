.class public final Landroid/graphics/Insets;
.super Ljava/lang/Object;

.field public static final NONE:Landroid/graphics/Insets;
.field public final left:I
.field public final top:I
.field public final right:I
.field public final bottom:I

.method static constructor <clinit>()V
    .locals 5
    new-instance v0, Landroid/graphics/Insets;
    const/4 v1, 0x0
    invoke-direct {v0, v1, v1, v1, v1}, Landroid/graphics/Insets;-><init>(IIII)V
    sput-object v0, Landroid/graphics/Insets;->NONE:Landroid/graphics/Insets;
    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput p1, p0, Landroid/graphics/Insets;->left:I
    iput p2, p0, Landroid/graphics/Insets;->top:I
    iput p3, p0, Landroid/graphics/Insets;->right:I
    iput p4, p0, Landroid/graphics/Insets;->bottom:I
    return-void
.end method

.method public static of(IIII)Landroid/graphics/Insets;
    .locals 1
    new-instance v0, Landroid/graphics/Insets;
    invoke-direct {v0, p0, p1, p2, p3}, Landroid/graphics/Insets;-><init>(IIII)V
    return-object v0
.end method

.method public static of(Landroid/graphics/Rect;)Landroid/graphics/Insets;
    .locals 4
    iget v0, p0, Landroid/graphics/Rect;->left:I
    iget v1, p0, Landroid/graphics/Rect;->top:I
    iget v2, p0, Landroid/graphics/Rect;->right:I
    iget v3, p0, Landroid/graphics/Rect;->bottom:I
    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;
    move-result-object v0
    return-object v0
.end method

.method public toRect()Landroid/graphics/Rect;
    .locals 5
    new-instance v0, Landroid/graphics/Rect;
    iget v1, p0, Landroid/graphics/Insets;->left:I
    iget v2, p0, Landroid/graphics/Insets;->top:I
    iget v3, p0, Landroid/graphics/Insets;->right:I
    iget v4, p0, Landroid/graphics/Insets;->bottom:I
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3
    const/4 v0, 0x1
    if-eq p0, p1, :ret
    instance-of v1, p1, Landroid/graphics/Insets;
    if-eqz v1, :no
    check-cast p1, Landroid/graphics/Insets;
    iget v1, p0, Landroid/graphics/Insets;->left:I
    iget v2, p1, Landroid/graphics/Insets;->left:I
    if-ne v1, v2, :no
    iget v1, p0, Landroid/graphics/Insets;->top:I
    iget v2, p1, Landroid/graphics/Insets;->top:I
    if-ne v1, v2, :no
    iget v1, p0, Landroid/graphics/Insets;->right:I
    iget v2, p1, Landroid/graphics/Insets;->right:I
    if-ne v1, v2, :no
    iget v1, p0, Landroid/graphics/Insets;->bottom:I
    iget v2, p1, Landroid/graphics/Insets;->bottom:I
    if-ne v1, v2, :no
    goto :ret
    :no
    const/4 v0, 0x0
    :ret
    return v0
.end method

.method public hashCode()I
    .locals 2
    iget v0, p0, Landroid/graphics/Insets;->left:I
    iget v1, p0, Landroid/graphics/Insets;->top:I
    add-int/2addr v0, v1
    iget v1, p0, Landroid/graphics/Insets;->right:I
    add-int/2addr v0, v1
    iget v1, p0, Landroid/graphics/Insets;->bottom:I
    add-int/2addr v0, v1
    return v0
.end method
