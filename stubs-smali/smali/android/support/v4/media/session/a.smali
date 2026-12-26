.class public final Landroid/support/v4/media/session/a;
.super Ljava/lang/Object;
.source "chromium-ChromePublic.apk-default-824000000"


# instance fields
.field public final a:Lr89;

.field public final b:Ljava/util/Set;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/support/v4/media/session/MediaSessionCompat$Token;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    if-eqz p2, :cond_1

    .line 6
    .line 7
    new-instance v1, Ljava/util/HashSet;

    .line 8
    .line 9
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-static {v1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    iput-object v1, p0, Landroid/support/v4/media/session/a;->b:Ljava/util/Set;

    .line 17
    .line 18
    new-instance v1, Lr89;

    .line 19
    .line 20
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 21
    .line 22
    .line 23
    new-instance v2, Ljava/lang/Object;

    .line 24
    .line 25
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object v2, v1, Lr89;->b:Ljava/lang/Object;

    .line 29
    .line 30
    new-instance v2, Ljava/util/ArrayList;

    .line 31
    .line 32
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object v2, v1, Lr89;->c:Ljava/util/ArrayList;

    .line 36
    .line 37
    new-instance v2, Ljava/util/HashMap;

    .line 38
    .line 39
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 40
    .line 41
    .line 42
    iput-object v2, v1, Lr89;->d:Ljava/util/HashMap;

    .line 43
    .line 44
    iput-object p2, v1, Lr89;->e:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    .line 45
    .line 46
    new-instance v2, Landroid/media/session/MediaController;

    .line 47
    .line 48
    iget-object v3, p2, Landroid/support/v4/media/session/MediaSessionCompat$Token;->s:Landroid/os/Parcelable;

    .line 49
    .line 50
    check-cast v3, Landroid/media/session/MediaSession$Token;

    .line 51
    .line 52
    invoke-direct {v2, p1, v3}, Landroid/media/session/MediaController;-><init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)V

    .line 53
    .line 54
    .line 55
    iput-object v2, v1, Lr89;->a:Landroid/media/session/MediaController;

    .line 56
    .line 57
    invoke-virtual {p2}, Landroid/support/v4/media/session/MediaSessionCompat$Token;->b()Lve7;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    if-nez p1, :cond_0

    .line 62
    .line 63
    new-instance p1, Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21$ExtraBinderRequestResultReceiver;

    .line 64
    .line 65
    invoke-direct {p1, v0}, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V

    .line 66
    .line 67
    .line 68
    new-instance p2, Ljava/lang/ref/WeakReference;

    .line 69
    .line 70
    invoke-direct {p2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    iput-object p2, p1, Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21$ExtraBinderRequestResultReceiver;->r:Ljava/lang/ref/WeakReference;

    .line 74
    .line 75
    const-string p2, "android.support.v4.media.session.command.GET_EXTRA_BINDER"

    .line 76
    .line 77
    invoke-virtual {v2, p2, v0, p1}, Landroid/media/session/MediaController;->sendCommand(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V

    .line 78
    .line 79
    .line 80
    :cond_0
    iput-object v1, p0, Landroid/support/v4/media/session/a;->a:Lr89;

    .line 81
    .line 82
    return-void

    .line 83
    :cond_1
    const-string p0, "sessionToken must not be null"

    .line 84
    .line 85
    invoke-static {p0}, Lnc;->y(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    throw v0
.end method


# virtual methods
.method public final a(Lyb9;)V
    .locals 1

    .line 1
    if-eqz p1, :cond_1

    .line 2
    .line 3
    iget-object v0, p0, Landroid/support/v4/media/session/a;->b:Ljava/util/Set;

    .line 4
    .line 5
    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    const-string p0, "MediaControllerCompat"

    .line 12
    .line 13
    const-string p1, "the callback has never been registered"

    .line 14
    .line 15
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    const/4 v0, 0x0

    .line 20
    :try_start_0
    iget-object p0, p0, Landroid/support/v4/media/session/a;->a:Lr89;

    .line 21
    .line 22
    invoke-virtual {p0, p1}, Lr89;->b(Lyb9;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    .line 24
    .line 25
    invoke-virtual {p1, v0}, Lyb9;->b(Landroid/os/Handler;)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :catchall_0
    move-exception p0
    invoke-static {p0}, Lshim/Shim;->logThrowable(Ljava/lang/Object;)V

    .line 30
    invoke-virtual {p1, v0}, Lyb9;->b(Landroid/os/Handler;)V

    .line 31
    .line 32
    .line 33
    throw p0

    .line 34
    :cond_1
    const-string p0, "callback must not be null"

    .line 35
    .line 36
    invoke-static {p0}, Lnc;->y(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    :goto_0
    return-void
.end method
