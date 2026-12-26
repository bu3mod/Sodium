.class public Landroid/hardware/serial/SerialManager;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public unregisterSerialPortListener(Landroid/hardware/serial/SerialPortListener;)V
    .locals 2
    return-void
.end method

.method public registerSerialPortListener(Ljava/util/concurrent/Executor;Landroid/hardware/serial/SerialPortListener;)V
    .locals 2
    return-void
.end method

.method public getPorts()Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method
