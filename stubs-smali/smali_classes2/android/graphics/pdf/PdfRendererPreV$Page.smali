.class public Landroid/graphics/pdf/PdfRendererPreV$Page;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getWidth()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public addPageAnnotation(Landroid/graphics/pdf/component/PdfAnnotation;)I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public updatePageAnnotation(ILandroid/graphics/pdf/component/PdfAnnotation;)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getHeight()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getFormWidgetInfos()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public applyEdit(Landroid/graphics/pdf/models/FormEditRecord;)Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public getPageAnnotations()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public removePageAnnotation(I)V
    .locals 2
    return-void
.end method

.method public getTopPageObjectAtPosition(Landroid/graphics/PointF;[I)Landroid/util/Pair;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public searchText(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public getTextContents()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public selectContent(Landroid/graphics/pdf/models/selection/SelectionBoundary;Landroid/graphics/pdf/models/selection/SelectionBoundary;)Landroid/graphics/pdf/models/selection/PageSelection;
    .locals 2
    new-instance v0, Landroid/graphics/pdf/models/selection/PageSelection;
    invoke-direct {v0}, Landroid/graphics/pdf/models/selection/PageSelection;-><init>()V
    return-object v0
.end method

.method public getPageObjects()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public addPageObject(Landroid/graphics/pdf/component/PdfPageObject;)I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getLinkContents()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public getImageContents()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public close()V
    .locals 2
    return-void
.end method

.method public getGotoLinks()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public render(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;Landroid/graphics/pdf/RenderParams;)V
    .locals 2
    return-void
.end method

.method public getFormWidgetInfos([I)Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method
