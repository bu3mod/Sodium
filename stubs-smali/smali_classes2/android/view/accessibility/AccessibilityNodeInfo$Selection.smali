.class public Landroid/view/accessibility/AccessibilityNodeInfo$Selection;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/view/accessibility/AccessibilityNodeInfo$SelectionPosition;Landroid/view/accessibility/AccessibilityNodeInfo$SelectionPosition;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getStart()Landroid/view/accessibility/AccessibilityNodeInfo$SelectionPosition;
    .locals 2
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$SelectionPosition;
    invoke-direct {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$SelectionPosition;-><init>()V
    return-object v0
.end method

.method public getEnd()Landroid/view/accessibility/AccessibilityNodeInfo$SelectionPosition;
    .locals 2
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$SelectionPosition;
    invoke-direct {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$SelectionPosition;-><init>()V
    return-object v0
.end method
