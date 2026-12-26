.class public Landroid/hardware/serial/SerialPortResponse;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getFileDescriptor()Landroid/os/ParcelFileDescriptor;
    .locals 2
    const/4 v0, 0x0
    return-object v0
.end method

.method public getPort()Landroid/hardware/serial/SerialPort;
    .locals 2
    new-instance v0, Landroid/hardware/serial/SerialPort;
    invoke-direct {v0}, Landroid/hardware/serial/SerialPort;-><init>()V
    return-object v0
.end method
