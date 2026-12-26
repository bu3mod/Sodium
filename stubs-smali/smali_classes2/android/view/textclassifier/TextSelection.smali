.class public Landroid/view/textclassifier/TextSelection;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getSelectionStartIndex()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getTextClassification()Landroid/view/textclassifier/TextClassification;
    .locals 2
    new-instance v0, Landroid/view/textclassifier/TextClassification;
    invoke-direct {v0}, Landroid/view/textclassifier/TextClassification;-><init>()V
    return-object v0
.end method

.method public getSelectionEndIndex()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
