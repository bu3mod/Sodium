.class public Landroid/os/VibrationEffect;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static createOneShot(JI)Landroid/os/VibrationEffect;
    .locals 2
    new-instance v0, Landroid/os/VibrationEffect;
    invoke-direct {v0}, Landroid/os/VibrationEffect;-><init>()V
    return-object v0
.end method

.method public static startComposition()Landroid/os/VibrationEffect$Composition;
    .locals 2
    new-instance v0, Landroid/os/VibrationEffect$Composition;
    invoke-direct {v0}, Landroid/os/VibrationEffect$Composition;-><init>()V
    return-object v0
.end method
