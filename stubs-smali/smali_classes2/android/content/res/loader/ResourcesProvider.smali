.class public Landroid/content/res/loader/ResourcesProvider;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static loadFromTable(Landroid/os/ParcelFileDescriptor;Landroid/content/res/loader/AssetsProvider;)Landroid/content/res/loader/ResourcesProvider;
    .locals 2
    new-instance v0, Landroid/content/res/loader/ResourcesProvider;
    invoke-direct {v0}, Landroid/content/res/loader/ResourcesProvider;-><init>()V
    return-object v0
.end method
