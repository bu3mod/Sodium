.class public Landroid/hardware/serial/SerialPort;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getVendorId()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public getProductId()I
    .locals 2
    const/4 v0, 0x0
    return v0
.end method

.method public requestOpen(IZLjava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .locals 2
    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 2
    const-string v0, ""
    return-object v0
.end method
