.class Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21$ExtraBinderRequestResultReceiver;
.super Landroid/os/ResultReceiver;
.source "chromium-ChromePublic.apk-default-824000000"


# instance fields
.field public r:Ljava/lang/ref/WeakReference;


# virtual methods
.method public final onReceiveResult(ILandroid/os/Bundle;)V
    .locals 5

    .line 1
    iget-object p0, p0, Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21$ExtraBinderRequestResultReceiver;->r:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lr89;

    .line 8
    .line 9
    if-eqz p0, :cond_4

    .line 10
    .line 11
    if-eqz p2, :cond_4

    .line 12
    .line 13
    iget-object p1, p0, Lr89;->b:Ljava/lang/Object;

    .line 14
    .line 15
    monitor-enter p1

    .line 16
    :try_start_0
    iget-object v0, p0, Lr89;->e:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    .line 17
    .line 18
    const-string v1, "android.support.v4.media.session.EXTRA_BINDER"

    .line 19
    .line 20
    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    sget-boolean v2, Landroid/support/v4/media/session/b;->s:Z

    .line 25
    .line 26
    const/4 v2, 0x0

    .line 27
    if-nez v1, :cond_0

    .line 28
    .line 29
    move-object v3, v2

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    const-string v3, "android.support.v4.media.session.IMediaSession"

    .line 32
    .line 33
    invoke-interface {v1, v3}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    if-eqz v3, :cond_1

    .line 38
    .line 39
    instance-of v4, v3, Lve7;

    .line 40
    .line 41
    if-eqz v4, :cond_1

    .line 42
    .line 43
    check-cast v3, Lve7;

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_1
    new-instance v3, Lte7;

    .line 47
    .line 48
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 49
    .line 50
    .line 51
    iput-object v1, v3, Lte7;->r:Landroid/os/IBinder;

    .line 52
    .line 53
    :goto_0
    iget-object v1, v0, Landroid/support/v4/media/session/MediaSessionCompat$Token;->r:Ljava/lang/Object;

    .line 54
    .line 55
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 56
    :try_start_1
    iput-object v3, v0, Landroid/support/v4/media/session/MediaSessionCompat$Token;->t:Lve7;

    .line 57
    .line 58
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 59
    :try_start_2
    iget-object v0, p0, Lr89;->e:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    .line 60
    .line 61
    const-string v1, "android.support.v4.media.session.SESSION_TOKEN2"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 62
    .line 63
    :try_start_3
    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    check-cast p2, Landroid/os/Bundle;

    .line 68
    .line 69
    if-eqz p2, :cond_3

    .line 70
    .line 71
    const-class v1, Ln6b;

    .line 72
    .line 73
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-virtual {p2, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 78
    .line 79
    .line 80
    const-string v1, "a"

    .line 81
    .line 82
    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 83
    .line 84
    .line 85
    move-result-object p2

    .line 86
    instance-of v1, p2, Landroidx/versionedparcelable/ParcelImpl;

    .line 87
    .line 88
    if-eqz v1, :cond_2

    .line 89
    .line 90
    check-cast p2, Landroidx/versionedparcelable/ParcelImpl;

    .line 91
    .line 92
    iget-object v2, p2, Landroidx/versionedparcelable/ParcelImpl;->r:Lu8i;

    .line 93
    .line 94
    goto :goto_1

    .line 95
    :cond_2
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 96
    .line 97
    const-string v1, "Invalid parcel"

    .line 98
    .line 99
    invoke-direct {p2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catch_0

    .line 103
    :catch_0
    :cond_3
    :goto_1
    :try_start_4
    iget-object p2, v0, Landroid/support/v4/media/session/MediaSessionCompat$Token;->r:Ljava/lang/Object;

    .line 104
    .line 105
    monitor-enter p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 106
    :try_start_5
    iput-object v2, v0, Landroid/support/v4/media/session/MediaSessionCompat$Token;->u:Lu8i;

    .line 107
    .line 108
    monitor-exit p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 109
    :try_start_6
    invoke-virtual {p0}, Lr89;->a()V

    .line 110
    .line 111
    .line 112
    monitor-exit p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 113
    goto :goto_5

    .line 114
    :goto_2
    :try_start_7
    monitor-exit p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 115
    :try_start_8
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 116
    :catchall_0
    move-exception p0
    invoke-static {p0}, Lshim/Shim;->logThrowable(Ljava/lang/Object;)V

    .line 117
    goto :goto_2

    .line 118
    :goto_3
    :try_start_9
    monitor-exit v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 119
    :try_start_a
    throw p0

    .line 120
    :catchall_1
    move-exception p0
    invoke-static {p0}, Lshim/Shim;->logThrowable(Ljava/lang/Object;)V

    .line 121
    goto :goto_3

    .line 122
    :goto_4
    monitor-exit p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 123
    throw p0

    .line 124
    :catchall_2
    move-exception p0
    invoke-static {p0}, Lshim/Shim;->logThrowable(Ljava/lang/Object;)V

    .line 125
    goto :goto_4

    .line 126
    :cond_4
    :goto_5
    return-void
.end method
