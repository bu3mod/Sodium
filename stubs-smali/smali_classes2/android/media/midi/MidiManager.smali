.class public Landroid/media/midi/MidiManager;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public registerDeviceCallback(Landroid/media/midi/MidiManager$DeviceCallback;Landroid/os/Handler;)V
    .locals 2
    return-void
.end method

.method public openDevice(Landroid/media/midi/MidiDeviceInfo;Landroid/media/midi/MidiManager$OnDeviceOpenedListener;Landroid/os/Handler;)V
    .locals 2
    return-void
.end method

.method public getDevices()[Landroid/media/midi/MidiDeviceInfo;
    .locals 2
    const/4 v0, 0x0
    new-array v0, v0, [Landroid/media/midi/MidiDeviceInfo;
    return-object v0
.end method
