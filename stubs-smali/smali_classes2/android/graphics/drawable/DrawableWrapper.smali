.class public abstract Landroid/graphics/drawable/DrawableWrapper;
.super Landroid/graphics/drawable/Drawable;
.implements Landroid/graphics/drawable/Drawable$Callback;

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/DrawableWrapper;->setDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public getDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public setDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 2
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_set
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V
    :cond_set
    iput-object p1, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz p1, :cond_done
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V
    :cond_done
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 1
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_done
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :cond_done
    return-void
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 1
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_done
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V
    :cond_done
    return-void
.end method

.method public setAlpha(I)V
    .locals 1
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_done
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
    :cond_done
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_done
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
    :cond_done
    return-void
.end method

.method public getOpacity()I
    .locals 1
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_transparent
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getOpacity()I
    move-result v0
    return v0
    :cond_transparent
    const/4 v0, -0x2
    return v0
.end method

.method public isStateful()Z
    .locals 1
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_false
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z
    move-result v0
    return v0
    :cond_false
    const/4 v0, 0x0
    return v0
.end method

.method protected onStateChange([I)Z
    .locals 1
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_false
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setState([I)Z
    move-result v0
    return v0
    :cond_false
    const/4 v0, 0x0
    return v0
.end method

.method protected onLevelChange(I)Z
    .locals 1
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_false
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z
    move-result v0
    return v0
    :cond_false
    const/4 v0, 0x0
    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_neg
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
    return v0
    :cond_neg
    const/4 v0, -0x1
    return v0
.end method

.method public getIntrinsicHeight()I
    .locals 1
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_neg
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    return v0
    :cond_neg
    const/4 v0, -0x1
    return v0
.end method

.method public jumpToCurrentState()V
    .locals 1
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_done
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V
    :cond_done
    return-void
.end method

.method public applyTheme(Landroid/content/res/Resources$Theme;)V
    .locals 1
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->applyTheme(Landroid/content/res/Resources$Theme;)V
    iget-object v0, p0, Landroid/graphics/drawable/DrawableWrapper;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :cond_done
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->applyTheme(Landroid/content/res/Resources$Theme;)V
    :cond_done
    return-void
.end method

.method public hasFocusStateSpecified()Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method

.method public inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    .locals 0
    return-void
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    return-void
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 0
    invoke-virtual {p0, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->scheduleSelf(Ljava/lang/Runnable;J)V
    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0
    invoke-virtual {p0, p2}, Landroid/graphics/drawable/Drawable;->unscheduleSelf(Ljava/lang/Runnable;)V
    return-void
.end method
