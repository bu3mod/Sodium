.class public final Landroid/support/v4/media/MediaMetadataCompat;
.super Ljava/lang/Object;
.source "chromium-ChromePublic.apk-default-824000000"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;

.field public static final u:Lzh0;

.field public static final v:[Ljava/lang/String;

.field public static final w:[Ljava/lang/String;

.field public static final x:[Ljava/lang/String;


# instance fields
.field public r:Landroid/os/Bundle;

.field public s:Landroid/media/MediaMetadata;

.field public t:Landroid/support/v4/media/MediaDescriptionCompat;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 1
    new-instance v0, Lzh0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    const/4 v3, 0x1

    .line 9
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    invoke-direct {v0, v1}, Llne;-><init>(I)V

    .line 14
    .line 15
    .line 16
    sput-object v0, Landroid/support/v4/media/MediaMetadataCompat;->u:Lzh0;

    .line 17
    .line 18
    const-string v1, "android.media.metadata.TITLE"

    .line 19
    .line 20
    invoke-virtual {v0, v1, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    const-string v1, "android.media.metadata.ARTIST"

    .line 24
    .line 25
    invoke-virtual {v0, v1, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    const-string v1, "android.media.metadata.DURATION"

    .line 29
    .line 30
    invoke-virtual {v0, v1, v2}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    const-string v1, "android.media.metadata.ALBUM"

    .line 34
    .line 35
    invoke-virtual {v0, v1, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    const-string v1, "android.media.metadata.AUTHOR"

    .line 39
    .line 40
    invoke-virtual {v0, v1, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    const-string v1, "android.media.metadata.WRITER"

    .line 44
    .line 45
    invoke-virtual {v0, v1, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    const-string v1, "android.media.metadata.COMPOSER"

    .line 49
    .line 50
    invoke-virtual {v0, v1, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    const-string v1, "android.media.metadata.COMPILATION"

    .line 54
    .line 55
    invoke-virtual {v0, v1, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    const-string v1, "android.media.metadata.DATE"

    .line 59
    .line 60
    invoke-virtual {v0, v1, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    const-string v1, "android.media.metadata.YEAR"

    .line 64
    .line 65
    invoke-virtual {v0, v1, v2}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    const-string v1, "android.media.metadata.GENRE"

    .line 69
    .line 70
    invoke-virtual {v0, v1, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    const-string v1, "android.media.metadata.TRACK_NUMBER"

    .line 74
    .line 75
    invoke-virtual {v0, v1, v2}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    const-string v1, "android.media.metadata.NUM_TRACKS"

    .line 79
    .line 80
    invoke-virtual {v0, v1, v2}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    const-string v1, "android.media.metadata.DISC_NUMBER"

    .line 84
    .line 85
    invoke-virtual {v0, v1, v2}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    const-string v1, "android.media.metadata.ALBUM_ARTIST"

    .line 89
    .line 90
    invoke-virtual {v0, v1, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    const/4 v1, 0x2

    .line 94
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    const-string v4, "android.media.metadata.ART"

    .line 99
    .line 100
    invoke-virtual {v0, v4, v1}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    const-string v5, "android.media.metadata.ART_URI"

    .line 104
    .line 105
    invoke-virtual {v0, v5, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    const-string v6, "android.media.metadata.ALBUM_ART"

    .line 109
    .line 110
    invoke-virtual {v0, v6, v1}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    const-string v7, "android.media.metadata.ALBUM_ART_URI"

    .line 114
    .line 115
    invoke-virtual {v0, v7, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    const/4 v8, 0x3

    .line 119
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 120
    .line 121
    .line 122
    move-result-object v8

    .line 123
    const-string v9, "android.media.metadata.USER_RATING"

    .line 124
    .line 125
    invoke-virtual {v0, v9, v8}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    const-string v9, "android.media.metadata.RATING"

    .line 129
    .line 130
    invoke-virtual {v0, v9, v8}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    const-string v8, "android.media.metadata.DISPLAY_TITLE"

    .line 134
    .line 135
    invoke-virtual {v0, v8, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    const-string v8, "android.media.metadata.DISPLAY_SUBTITLE"

    .line 139
    .line 140
    invoke-virtual {v0, v8, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    const-string v8, "android.media.metadata.DISPLAY_DESCRIPTION"

    .line 144
    .line 145
    invoke-virtual {v0, v8, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    const-string v8, "android.media.metadata.DISPLAY_ICON"

    .line 149
    .line 150
    invoke-virtual {v0, v8, v1}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    const-string v1, "android.media.metadata.DISPLAY_ICON_URI"

    .line 154
    .line 155
    invoke-virtual {v0, v1, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    const-string v9, "android.media.metadata.MEDIA_ID"

    .line 159
    .line 160
    invoke-virtual {v0, v9, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    const-string v9, "android.media.metadata.BT_FOLDER_TYPE"

    .line 164
    .line 165
    invoke-virtual {v0, v9, v2}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    const-string v9, "android.media.metadata.MEDIA_URI"

    .line 169
    .line 170
    invoke-virtual {v0, v9, v3}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    const-string v3, "android.media.metadata.ADVERTISEMENT"

    .line 174
    .line 175
    invoke-virtual {v0, v3, v2}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    .line 177
    .line 178
    const-string v3, "android.media.metadata.DOWNLOAD_STATUS"

    .line 179
    .line 180
    invoke-virtual {v0, v3, v2}, Llne;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    const-string v14, "android.media.metadata.AUTHOR"

    .line 184
    .line 185
    const-string v15, "android.media.metadata.COMPOSER"

    .line 186
    .line 187
    const-string v9, "android.media.metadata.TITLE"

    .line 188
    .line 189
    const-string v10, "android.media.metadata.ARTIST"

    .line 190
    .line 191
    const-string v11, "android.media.metadata.ALBUM"

    .line 192
    .line 193
    const-string v12, "android.media.metadata.ALBUM_ARTIST"

    .line 194
    .line 195
    const-string v13, "android.media.metadata.WRITER"

    .line 196
    .line 197
    filled-new-array/range {v9 .. v15}, [Ljava/lang/String;

    .line 198
    .line 199
    .line 200
    move-result-object v0

    .line 201
    sput-object v0, Landroid/support/v4/media/MediaMetadataCompat;->v:[Ljava/lang/String;

    .line 202
    .line 203
    filled-new-array {v8, v4, v6}, [Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object v0

    .line 207
    sput-object v0, Landroid/support/v4/media/MediaMetadataCompat;->w:[Ljava/lang/String;

    .line 208
    .line 209
    filled-new-array {v1, v5, v7}, [Ljava/lang/String;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    sput-object v0, Landroid/support/v4/media/MediaMetadataCompat;->x:[Ljava/lang/String;

    .line 214
    .line 215
    new-instance v0, Lz99;

    .line 216
    .line 217
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 218
    .line 219
    .line 220
    sput-object v0, Landroid/support/v4/media/MediaMetadataCompat;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 221
    .line 222
    return-void
.end method


# virtual methods
.method public final b()Landroid/support/v4/media/MediaDescriptionCompat;
    .locals 16

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget-object v2, v1, Landroid/support/v4/media/MediaMetadataCompat;->r:Landroid/os/Bundle;

    .line 4
    .line 5
    iget-object v0, v1, Landroid/support/v4/media/MediaMetadataCompat;->t:Landroid/support/v4/media/MediaDescriptionCompat;

    .line 6
    .line 7
    if-nez v0, :cond_e

    .line 8
    .line 9
    const-string v0, "android.media.metadata.MEDIA_ID"

    .line 10
    .line 11
    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v15

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const/4 v15, 0x0

    .line 23
    :goto_0
    const/4 v0, 0x3

    .line 24
    new-array v5, v0, [Ljava/lang/CharSequence;

    .line 25
    .line 26
    const-string v6, "android.media.metadata.DISPLAY_TITLE"

    .line 27
    .line 28
    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 29
    .line 30
    .line 31
    move-result-object v6

    .line 32
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 33
    .line 34
    .line 35
    move-result v7

    .line 36
    const/4 v8, 0x2

    .line 37
    const/4 v9, 0x1

    .line 38
    const/4 v10, 0x0

    .line 39
    if-nez v7, :cond_1

    .line 40
    .line 41
    aput-object v6, v5, v10

    .line 42
    .line 43
    const-string v0, "android.media.metadata.DISPLAY_SUBTITLE"

    .line 44
    .line 45
    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    aput-object v0, v5, v9

    .line 50
    .line 51
    const-string v0, "android.media.metadata.DISPLAY_DESCRIPTION"

    .line 52
    .line 53
    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    aput-object v0, v5, v8

    .line 58
    .line 59
    goto :goto_2

    .line 60
    :cond_1
    move v6, v10

    .line 61
    move v7, v6

    .line 62
    :goto_1
    if-ge v6, v0, :cond_3

    .line 63
    .line 64
    sget-object v11, Landroid/support/v4/media/MediaMetadataCompat;->v:[Ljava/lang/String;

    .line 65
    .line 66
    array-length v12, v11

    .line 67
    if-ge v7, v12, :cond_3

    .line 68
    .line 69
    add-int/lit8 v12, v7, 0x1

    .line 70
    .line 71
    aget-object v7, v11, v7

    .line 72
    .line 73
    invoke-virtual {v2, v7}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 74
    .line 75
    .line 76
    move-result-object v7

    .line 77
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 78
    .line 79
    .line 80
    move-result v11

    .line 81
    if-nez v11, :cond_2

    .line 82
    .line 83
    add-int/lit8 v11, v6, 0x1

    .line 84
    .line 85
    aput-object v7, v5, v6

    .line 86
    .line 87
    move v6, v11

    .line 88
    :cond_2
    move v7, v12

    .line 89
    goto :goto_1

    .line 90
    :cond_3
    :goto_2
    move v6, v10

    .line 91
    :goto_3
    sget-object v0, Landroid/support/v4/media/MediaMetadataCompat;->w:[Ljava/lang/String;

    .line 92
    .line 93
    array-length v7, v0

    .line 94
    if-ge v6, v7, :cond_4

    .line 95
    .line 96
    aget-object v0, v0, v6

    .line 97
    .line 98
    :try_start_0
    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 99
    .line 100
    .line 101
    move-result-object v7

    .line 102
    check-cast v7, Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    .line 103
    .line 104
    goto :goto_4

    .line 105
    :catch_0
    move-exception v0
    invoke-static {v0}, Lshim/Shim;->logThrowable(Ljava/lang/Object;)V
    invoke-static {v0}, Lshim/Shim;->castOrThrow7(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Exception;

    .line 106
    const-string v7, "MediaMetadata"

    .line 107
    .line 108
    const-string v11, "Failed to retrieve a key as Bitmap."

    .line 109
    .line 110
    invoke-static {v7, v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    .line 112
    .line 113
    const/4 v7, 0x0

    .line 114
    :goto_4
    if-nez v7, :cond_5

    .line 115
    .line 116
    add-int/lit8 v6, v6, 0x1

    .line 117
    .line 118
    goto :goto_3

    .line 119
    :cond_4
    const/4 v7, 0x0

    .line 120
    :cond_5
    move v0, v10

    .line 121
    :goto_5
    sget-object v6, Landroid/support/v4/media/MediaMetadataCompat;->x:[Ljava/lang/String;

    .line 122
    .line 123
    array-length v11, v6

    .line 124
    if-ge v0, v11, :cond_8

    .line 125
    .line 126
    aget-object v6, v6, v0

    .line 127
    .line 128
    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 129
    .line 130
    .line 131
    move-result-object v6

    .line 132
    if-eqz v6, :cond_6

    .line 133
    .line 134
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v6

    .line 138
    goto :goto_6

    .line 139
    :cond_6
    const/4 v6, 0x0

    .line 140
    :goto_6
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 141
    .line 142
    .line 143
    move-result v11

    .line 144
    if-nez v11, :cond_7

    .line 145
    .line 146
    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 147
    .line 148
    .line 149
    move-result-object v6

    .line 150
    goto :goto_7

    .line 151
    :cond_7
    add-int/lit8 v0, v0, 0x1

    .line 152
    .line 153
    goto :goto_5

    .line 154
    :cond_8
    const/4 v6, 0x0

    .line 155
    :goto_7
    const-string v0, "android.media.metadata.MEDIA_URI"

    .line 156
    .line 157
    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    if-eqz v0, :cond_9

    .line 162
    .line 163
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    goto :goto_8

    .line 168
    :cond_9
    const/4 v0, 0x0

    .line 169
    :goto_8
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 170
    .line 171
    .line 172
    move-result v11

    .line 173
    if-nez v11, :cond_a

    .line 174
    .line 175
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 176
    .line 177
    .line 178
    move-result-object v11

    .line 179
    goto :goto_9

    .line 180
    :cond_a
    const/4 v11, 0x0

    .line 181
    :goto_9
    aget-object v10, v5, v10

    .line 182
    .line 183
    aget-object v9, v5, v9

    .line 184
    .line 185
    aget-object v5, v5, v8

    .line 186
    .line 187
    new-instance v8, Landroid/os/Bundle;

    .line 188
    .line 189
    invoke-direct {v8}, Landroid/os/Bundle;-><init>()V

    .line 190
    .line 191
    .line 192
    const-string v0, "android.media.metadata.BT_FOLDER_TYPE"

    .line 193
    .line 194
    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 195
    .line 196
    .line 197
    move-result v12

    .line 198
    const-wide/16 v13, 0x0

    .line 199
    .line 200
    if-eqz v12, :cond_b

    .line 201
    .line 202
    const-string v12, "android.media.extra.BT_FOLDER_TYPE"

    .line 203
    .line 204
    invoke-virtual {v2, v0, v13, v14}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;J)J

    .line 205
    .line 206
    .line 207
    move-result-wide v3

    .line 208
    invoke-virtual {v8, v12, v3, v4}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    .line 209
    .line 210
    .line 211
    :cond_b
    const-string v0, "android.media.metadata.DOWNLOAD_STATUS"

    .line 212
    .line 213
    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 214
    .line 215
    .line 216
    move-result v3

    .line 217
    if-eqz v3, :cond_c

    .line 218
    .line 219
    const-string v3, "android.media.extra.DOWNLOAD_STATUS"

    .line 220
    .line 221
    invoke-virtual {v2, v0, v13, v14}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;J)J

    .line 222
    .line 223
    .line 224
    move-result-wide v12

    .line 225
    invoke-virtual {v8, v3, v12, v13}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    .line 226
    .line 227
    .line 228
    :cond_c
    invoke-virtual {v8}, Landroid/os/BaseBundle;->isEmpty()Z

    .line 229
    .line 230
    .line 231
    move-result v0

    .line 232
    if-eqz v0, :cond_d

    .line 233
    .line 234
    const/4 v8, 0x0

    .line 235
    :cond_d
    new-instance v0, Landroid/support/v4/media/MediaDescriptionCompat;

    .line 236
    .line 237
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 238
    .line 239
    .line 240
    move-object v2, v15

    .line 241
    iput-object v2, v0, Landroid/support/v4/media/MediaDescriptionCompat;->r:Ljava/lang/String;

    .line 242
    .line 243
    iput-object v10, v0, Landroid/support/v4/media/MediaDescriptionCompat;->s:Ljava/lang/CharSequence;

    .line 244
    .line 245
    iput-object v9, v0, Landroid/support/v4/media/MediaDescriptionCompat;->t:Ljava/lang/CharSequence;

    .line 246
    .line 247
    iput-object v5, v0, Landroid/support/v4/media/MediaDescriptionCompat;->u:Ljava/lang/CharSequence;

    .line 248
    .line 249
    iput-object v7, v0, Landroid/support/v4/media/MediaDescriptionCompat;->v:Landroid/graphics/Bitmap;

    .line 250
    .line 251
    iput-object v6, v0, Landroid/support/v4/media/MediaDescriptionCompat;->w:Landroid/net/Uri;

    .line 252
    .line 253
    iput-object v8, v0, Landroid/support/v4/media/MediaDescriptionCompat;->x:Landroid/os/Bundle;

    .line 254
    .line 255
    iput-object v11, v0, Landroid/support/v4/media/MediaDescriptionCompat;->y:Landroid/net/Uri;

    .line 256
    .line 257
    iput-object v0, v1, Landroid/support/v4/media/MediaMetadataCompat;->t:Landroid/support/v4/media/MediaDescriptionCompat;

    .line 258
    .line 259
    :cond_e
    return-object v0
.end method

.method public final describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1
    iget-object p0, p0, Landroid/support/v4/media/MediaMetadataCompat;->r:Landroid/os/Bundle;

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
