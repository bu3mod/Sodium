.class public Landroid/graphics/pdf/PdfRendererPreV;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/os/ParcelFileDescriptor;Landroid/graphics/pdf/LoadParams;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public write(Landroid/os/ParcelFileDescriptor;Z)V
    .locals 2
    return-void
.end method

.method public getDocumentLinearizationType()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public openPage(I)Landroid/graphics/pdf/PdfRendererPreV$Page;
    .locals 2
    new-instance v0, Landroid/graphics/pdf/PdfRendererPreV$Page;
    invoke-direct {v0}, Landroid/graphics/pdf/PdfRendererPreV$Page;-><init>()V
    return-object v0
.end method

.method public getPdfFormType()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public close()V
    .locals 2
    return-void
.end method

.method public getPageCount()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method
