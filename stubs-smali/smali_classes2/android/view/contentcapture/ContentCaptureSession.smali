.class public Landroid/view/contentcapture/ContentCaptureSession;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public notifyViewDisappeared(Landroid/view/autofill/AutofillId;)V
    .locals 2
    return-void
.end method

.method public notifyViewsDisappeared(Landroid/view/autofill/AutofillId;[J)V
    .locals 2
    return-void
.end method

.method public notifyViewAppeared(Landroid/view/ViewStructure;)V
    .locals 2
    return-void
.end method

.method public flush()V
    .locals 2
    return-void
.end method

.method public setContentCaptureContext(Landroid/view/contentcapture/ContentCaptureContext;)V
    .locals 2
    return-void
.end method

.method public createContentCaptureSession(Landroid/view/contentcapture/ContentCaptureContext;)Landroid/view/contentcapture/ContentCaptureSession;
    .locals 2
    return-object p0
.end method

.method public getContentCaptureContext()Landroid/view/contentcapture/ContentCaptureContext;
    .locals 2
    new-instance v0, Landroid/view/contentcapture/ContentCaptureContext;
    invoke-direct {v0}, Landroid/view/contentcapture/ContentCaptureContext;-><init>()V
    return-object v0
.end method

.method public newAutofillId(Landroid/view/autofill/AutofillId;J)Landroid/view/autofill/AutofillId;
    .locals 2
    new-instance v0, Landroid/view/autofill/AutofillId;
    invoke-direct {v0}, Landroid/view/autofill/AutofillId;-><init>()V
    return-object v0
.end method

.method public newVirtualViewStructure(Landroid/view/autofill/AutofillId;J)Landroid/view/ViewStructure;
    .locals 2
    new-instance v0, Landroid/view/ViewStructure;
    invoke-direct {v0}, Landroid/view/ViewStructure;-><init>()V
    return-object v0
.end method

.method public notifyViewTextChanged(Landroid/view/autofill/AutofillId;Ljava/lang/CharSequence;)V
    .locals 2
    return-void
.end method

.method public newViewStructure(Landroid/view/View;)Landroid/view/ViewStructure;
    .locals 2
    new-instance v0, Landroid/view/ViewStructure;
    invoke-direct {v0}, Landroid/view/ViewStructure;-><init>()V
    return-object v0
.end method

.method public destroy()V
    .locals 2
    return-void
.end method
