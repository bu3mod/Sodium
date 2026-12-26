.class public Landroid/os/SharedMemory;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static fromFileDescriptor(Landroid/os/ParcelFileDescriptor;)Landroid/os/SharedMemory;
    .locals 2
    new-instance v0, Landroid/os/SharedMemory;
    invoke-direct {v0}, Landroid/os/SharedMemory;-><init>()V
    return-object v0
.end method
