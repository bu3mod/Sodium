.class public Landroid/graphics/ImageDecoder;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public setCrop(Landroid/graphics/Rect;)V
    .locals 2
    return-void
.end method

.method public setTargetSize(II)V
    .locals 2
    return-void
.end method

.method public static decodeBitmap(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/Bitmap;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public static createSource(Ljava/io/File;)Landroid/graphics/ImageDecoder$Source;
    .locals 2
    new-instance v0, Landroid/graphics/ImageDecoder$Source;
    invoke-direct {v0}, Landroid/graphics/ImageDecoder$Source;-><init>()V
    return-object v0
.end method

.method public static createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;
    .locals 2
    new-instance v0, Landroid/graphics/ImageDecoder$Source;
    invoke-direct {v0}, Landroid/graphics/ImageDecoder$Source;-><init>()V
    return-object v0
.end method

.method public setAllocator(I)V
    .locals 2
    return-void
.end method

.method public static createSource(Ljava/nio/ByteBuffer;)Landroid/graphics/ImageDecoder$Source;
    .locals 2
    new-instance v0, Landroid/graphics/ImageDecoder$Source;
    invoke-direct {v0}, Landroid/graphics/ImageDecoder$Source;-><init>()V
    return-object v0
.end method

.method public static decodeDrawable(Landroid/graphics/ImageDecoder$Source;)Landroid/graphics/drawable/Drawable;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method
