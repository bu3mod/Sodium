.class public Landroid/os/CombinedVibration$ParallelCombination;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public combine()Landroid/os/CombinedVibration;
    .locals 2
    new-instance v0, Landroid/os/CombinedVibration;
    invoke-direct {v0}, Landroid/os/CombinedVibration;-><init>()V
    return-object v0
.end method

.method public addVibrator(ILandroid/os/VibrationEffect;)Landroid/os/CombinedVibration$ParallelCombination;
    .locals 2
    return-object p0
.end method
