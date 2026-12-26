.class public Landroid/media/midi/MidiDevice;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public openInputPort(I)Landroid/media/midi/MidiInputPort;
    .locals 2
    new-instance v0, Landroid/media/midi/MidiInputPort;
    invoke-direct {v0}, Landroid/media/midi/MidiInputPort;-><init>()V
    return-object v0
.end method

.method public openOutputPort(I)Landroid/media/midi/MidiOutputPort;
    .locals 2
    new-instance v0, Landroid/media/midi/MidiOutputPort;
    invoke-direct {v0}, Landroid/media/midi/MidiOutputPort;-><init>()V
    return-object v0
.end method

.method public getInfo()Landroid/media/midi/MidiDeviceInfo;
    .locals 2
    new-instance v0, Landroid/media/midi/MidiDeviceInfo;
    invoke-direct {v0}, Landroid/media/midi/MidiDeviceInfo;-><init>()V
    return-object v0
.end method
