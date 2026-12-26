.class public Landroid/graphics/pdf/models/selection/PageSelection;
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

.method public getPage()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getSelectedTextContents()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public getStart()Landroid/graphics/pdf/models/selection/SelectionBoundary;
    .locals 2
    new-instance v0, Landroid/graphics/pdf/models/selection/SelectionBoundary;
    invoke-direct {v0}, Landroid/graphics/pdf/models/selection/SelectionBoundary;-><init>()V
    return-object v0
.end method

.method public getStop()Landroid/graphics/pdf/models/selection/SelectionBoundary;
    .locals 2
    new-instance v0, Landroid/graphics/pdf/models/selection/SelectionBoundary;
    invoke-direct {v0}, Landroid/graphics/pdf/models/selection/SelectionBoundary;-><init>()V
    return-object v0
.end method
