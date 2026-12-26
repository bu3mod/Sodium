.class public Landroid/view/WindowInsets$Builder;
.super Ljava/lang/Object;

.field private sysL:I
.field private sysT:I
.field private sysR:I
.field private sysB:I

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/view/WindowInsets;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I
    move-result v0
    iput v0, p0, Landroid/view/WindowInsets$Builder;->sysL:I
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I
    move-result v0
    iput v0, p0, Landroid/view/WindowInsets$Builder;->sysT:I
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I
    move-result v0
    iput v0, p0, Landroid/view/WindowInsets$Builder;->sysR:I
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I
    move-result v0
    iput v0, p0, Landroid/view/WindowInsets$Builder;->sysB:I
    :done
    return-void
.end method

.method public setSystemWindowInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;
    .locals 1
    if-eqz p1, :done
    iget v0, p1, Landroid/graphics/Insets;->left:I
    iput v0, p0, Landroid/view/WindowInsets$Builder;->sysL:I
    iget v0, p1, Landroid/graphics/Insets;->top:I
    iput v0, p0, Landroid/view/WindowInsets$Builder;->sysT:I
    iget v0, p1, Landroid/graphics/Insets;->right:I
    iput v0, p0, Landroid/view/WindowInsets$Builder;->sysR:I
    iget v0, p1, Landroid/graphics/Insets;->bottom:I
    iput v0, p0, Landroid/view/WindowInsets$Builder;->sysB:I
    :done
    return-object p0
.end method

.method public setSystemGestureInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;
    .locals 0
    return-object p0
.end method

.method public setMandatorySystemGestureInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;
    .locals 0
    return-object p0
.end method

.method public setTappableElementInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;
    .locals 0
    return-object p0
.end method

.method public setInsets(ILandroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;
    .locals 0
    invoke-virtual {p0, p2}, Landroid/view/WindowInsets$Builder;->setSystemWindowInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;
    return-object p0
.end method

.method public setVisible(IZ)Landroid/view/WindowInsets$Builder;
    .locals 0
    return-object p0
.end method

.method public setInsetsIgnoringVisibility(ILandroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;
    .locals 0
    return-object p0
.end method

.method public setStableInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;
    .locals 0
    return-object p0
.end method

.method public build()Landroid/view/WindowInsets;
    .locals 6
    new-instance v0, Landroid/graphics/Rect;
    iget v1, p0, Landroid/view/WindowInsets$Builder;->sysL:I
    iget v2, p0, Landroid/view/WindowInsets$Builder;->sysT:I
    iget v3, p0, Landroid/view/WindowInsets$Builder;->sysR:I
    iget v4, p0, Landroid/view/WindowInsets$Builder;->sysB:I
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V
    new-instance v5, Landroid/view/WindowInsets;
    invoke-direct {v5, v0}, Landroid/view/WindowInsets;-><init>(Landroid/graphics/Rect;)V
    return-object v5
.end method
