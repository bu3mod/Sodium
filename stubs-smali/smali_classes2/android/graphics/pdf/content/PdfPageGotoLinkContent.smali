.class public Landroid/graphics/pdf/content/PdfPageGotoLinkContent;
.super Ljava/lang/Object;

.field public static CREATOR:Landroid/os/Parcelable$Creator;

.method static constructor <clinit>()V
    .locals 1

    return-void
.end method

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getBounds()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public getDestination()Landroid/graphics/pdf/content/PdfPageGotoLinkContent$Destination;
    .locals 2
    new-instance v0, Landroid/graphics/pdf/content/PdfPageGotoLinkContent$Destination;
    invoke-direct {v0}, Landroid/graphics/pdf/content/PdfPageGotoLinkContent$Destination;-><init>()V
    return-object v0
.end method
