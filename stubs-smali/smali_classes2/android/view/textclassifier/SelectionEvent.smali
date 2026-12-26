.class public Landroid/view/textclassifier/SelectionEvent;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static createSelectionModifiedEvent(IILandroid/view/textclassifier/TextSelection;)Landroid/view/textclassifier/SelectionEvent;
    .locals 2
    new-instance v0, Landroid/view/textclassifier/SelectionEvent;
    invoke-direct {v0}, Landroid/view/textclassifier/SelectionEvent;-><init>()V
    return-object v0
.end method

.method public static createSelectionModifiedEvent(IILandroid/view/textclassifier/TextClassification;)Landroid/view/textclassifier/SelectionEvent;
    .locals 2
    new-instance v0, Landroid/view/textclassifier/SelectionEvent;
    invoke-direct {v0}, Landroid/view/textclassifier/SelectionEvent;-><init>()V
    return-object v0
.end method

.method public static createSelectionModifiedEvent(II)Landroid/view/textclassifier/SelectionEvent;
    .locals 2
    new-instance v0, Landroid/view/textclassifier/SelectionEvent;
    invoke-direct {v0}, Landroid/view/textclassifier/SelectionEvent;-><init>()V
    return-object v0
.end method

.method public static createSelectionActionEvent(IIILandroid/view/textclassifier/TextClassification;)Landroid/view/textclassifier/SelectionEvent;
    .locals 2
    new-instance v0, Landroid/view/textclassifier/SelectionEvent;
    invoke-direct {v0}, Landroid/view/textclassifier/SelectionEvent;-><init>()V
    return-object v0
.end method

.method public static createSelectionActionEvent(III)Landroid/view/textclassifier/SelectionEvent;
    .locals 2
    new-instance v0, Landroid/view/textclassifier/SelectionEvent;
    invoke-direct {v0}, Landroid/view/textclassifier/SelectionEvent;-><init>()V
    return-object v0
.end method

.method public static createSelectionStartedEvent(II)Landroid/view/textclassifier/SelectionEvent;
    .locals 2
    new-instance v0, Landroid/view/textclassifier/SelectionEvent;
    invoke-direct {v0}, Landroid/view/textclassifier/SelectionEvent;-><init>()V
    return-object v0
.end method

.method public static isTerminal(I)Z
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
