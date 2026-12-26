import os,re,subprocess
missing="""Landroid/os/OutcomeReceiver; Landroid/view/View$OnContextClickListener; Lcom/android/extensions/xr/function/Consumer; Landroid/window/OnBackInvokedCallback; Landroid/graphics/ImageDecoder$OnHeaderDecodedListener; Landroid/transition/TransitionListenerAdapter; Landroid/graphics/drawable/DrawableWrapper; Landroid/support/v4/os/ResultReceiver; Landroid/view/WindowInsetsAnimation$Callback; Landroid/view/ActionMode$Callback2; Landroid/view/SurfaceControl$TransactionCommittedListener; Lcom/android/extensions/xr/splitengine/RequestCallback; Lcom/android/extensions/xr/splitengine/MessageGroupCallback; Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener; Landroid/view/ScrollCaptureCallback; Landroid/view/translation/ViewTranslationCallback; Landroid/graphics/drawable/Animatable2$AnimationCallback; Landroid/window/OnBackAnimationCallback; Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback; Landroid/media/MediaRouter2$ControllerCallback; Landroid/os/PowerManager$OnThermalStatusChangedListener; Landroid/animation/ValueAnimator$DurationScaleChangeListener; Landroid/security/advancedprotection/AdvancedProtectionManager$Callback; Landroid/media/MediaRouter2$RouteCallback; Landroid/media/MediaRouter2$TransferCallback; Landroid/app/AppComponentFactory; Landroid/app/ServiceStartNotAllowedException; Landroid/app/UiModeManager$ContrastChangeListener; Landroid/view/contentcapture/DataShareWriteAdapter; Landroid/media/AudioDeviceCallback; Landroid/media/MediaDrm$OnKeyStatusChangeListener; Landroid/view/View$OnUnhandledKeyEventListener; Landroid/media/midi/MidiManager$OnDeviceOpenedListener; Landroid/view/autofill/AutofillManager$AutofillCallback; Landroid/app/ZygotePreload; Landroid/hardware/serial/SerialPortListener; Landroid/media/MediaDrm$OnExpirationUpdateListener; Landroid/media/midi/MidiManager$DeviceCallback; Landroid/widget/Toast$Callback; Landroid/view/AttachedSurfaceControl$OnBufferTransformHintChangedListener; Landroid/view/Window$OnFrameMetricsAvailableListener; Landroid/media/midi/MidiReceiver; Landroid/media/MediaDrm$OnSessionLostStateListener;""".split()
out=subprocess.check_output(["grep","-rh",r"^\.super \|^\.implements ","smali-out/smali","smali-out/smali_classes2","--include=*.smali"],text=True,errors="ignore")
kind={}
for line in out.splitlines():
    m=re.search(r"(L[^;]+;)",line)
    if m and m.group(1) in missing:
        kind.setdefault(m.group(1),set()).add(line.split()[0])
for t in missing:
    path=t[1:-1]
    dests=[f"smali-out/smali/{path}.smali",f"smali-out/smali_classes2/{path}.smali"]
    if any(os.path.exists(d) for d in dests):
        print("exists",t); continue
    dest=dests[1]
    os.makedirs(os.path.dirname(dest),exist_ok=True)
    is_iface=".implements" in kind.get(t,set())
    if t=="Landroid/view/ActionMode$Callback2;":
        body=f".class public abstract {t}\n.super Ljava/lang/Object;\n.implements Landroid/view/ActionMode$Callback;\n.method public constructor <init>()V\n .locals 0\n invoke-direct {{p0}}, Ljava/lang/Object;-><init>()V\n return-void\n.end method\n.method public onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V\n .locals 0\n return-void\n.end method\n"
    elif t=="Landroid/app/ServiceStartNotAllowedException;":
        body=f".class public {t}\n.super Ljava/lang/IllegalStateException;\n.method public constructor <init>()V\n .locals 0\n invoke-direct {{p0}}, Ljava/lang/IllegalStateException;-><init>()V\n return-void\n.end method\n"
    elif is_iface:
        body=f".class public interface abstract {t}\n.super Ljava/lang/Object;\n"
    else:
        body=f".class public abstract {t}\n.super Ljava/lang/Object;\n.method public constructor <init>()V\n .locals 0\n invoke-direct {{p0}}, Ljava/lang/Object;-><init>()V\n return-void\n.end method\n"
    open(dest,"w").write(body)
    print("stub",t,"iface" if is_iface else "class")
