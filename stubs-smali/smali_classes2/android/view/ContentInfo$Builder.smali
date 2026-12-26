.class public Landroid/view/ContentInfo$Builder;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/content/ClipData;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public setLinkUri(Landroid/net/Uri;)Landroid/view/ContentInfo$Builder;
    .locals 2
    return-object p0
.end method

.method public setExtras(Landroid/os/Bundle;)Landroid/view/ContentInfo$Builder;
    .locals 2
    return-object p0
.end method

.method public setFlags(I)Landroid/view/ContentInfo$Builder;
    .locals 2
    return-object p0
.end method

.method public build()Landroid/view/ContentInfo;
    .locals 2
    new-instance v0, Landroid/view/ContentInfo;
    invoke-direct {v0}, Landroid/view/ContentInfo;-><init>()V
    return-object v0
.end method
