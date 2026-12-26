.class public final Landroid/support/v4/media/session/b;
.super Landroid/os/Binder;
.source "chromium-ChromePublic.apk-default-824000000"

# interfaces
.implements Lve7;


# static fields
.field public static final synthetic s:Z


# instance fields
.field public r:Ljava/util/concurrent/atomic/AtomicReference;


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 8

    .line 1
    iget-object v0, p0, Landroid/support/v4/media/session/b;->r:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    .line 3
    const-string v1, "android.support.v4.media.session.IMediaSession"

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    if-lt p1, v2, :cond_0

    .line 7
    .line 8
    const v3, 0xffffff

    .line 9
    .line 10
    .line 11
    if-gt p1, v3, :cond_0

    .line 12
    .line 13
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    :cond_0
    const v3, 0x5f4e5446

    .line 17
    .line 18
    .line 19
    if-ne p1, v3, :cond_1

    .line 20
    .line 21
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    return v2

    .line 25
    :cond_1
    const-string v1, "android.support.v4.media.session.IMediaControllerCallback"

    .line 26
    .line 27
    const/4 v3, 0x0

    .line 28
    sget-object v4, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 29
    .line 30
    const/4 v5, -0x1

    .line 31
    const/4 v6, 0x0

    .line 32
    sget-object v7, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 33
    .line 34
    packed-switch p1, :pswitch_data_0

    .line 35
    .line 36
    .line 37
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    return v2

    .line 42
    :pswitch_0
    sget-object p0, Landroid/support/v4/media/RatingCompat;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 43
    .line 44
    invoke-static {p2, p0}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    check-cast p0, Landroid/support/v4/media/RatingCompat;

    .line 49
    .line 50
    invoke-static {p2, v7}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    check-cast p0, Landroid/os/Bundle;

    .line 55
    .line 56
    invoke-static {}, Lel9;->C()V

    .line 57
    .line 58
    .line 59
    goto/16 :goto_2

    .line 60
    .line 61
    :pswitch_1
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    check-cast p0, Lvd9;

    .line 66
    .line 67
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 68
    .line 69
    .line 70
    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 71
    .line 72
    .line 73
    return v2

    .line 74
    :pswitch_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    .line 75
    .line 76
    .line 77
    invoke-static {}, Lel9;->C()V

    .line 78
    .line 79
    .line 80
    goto/16 :goto_2

    .line 81
    .line 82
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 83
    .line 84
    .line 85
    invoke-static {}, Lel9;->C()V

    .line 86
    .line 87
    .line 88
    goto/16 :goto_2

    .line 89
    .line 90
    :pswitch_4
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    check-cast p0, Lvd9;

    .line 95
    .line 96
    if-eqz p0, :cond_2

    .line 97
    .line 98
    move v5, v6

    .line 99
    :cond_2
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 100
    .line 101
    .line 102
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 103
    .line 104
    .line 105
    return v2

    .line 106
    :pswitch_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 107
    .line 108
    .line 109
    invoke-static {}, Lel9;->C()V

    .line 110
    .line 111
    .line 112
    goto/16 :goto_2

    .line 113
    .line 114
    :pswitch_6
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    check-cast p0, Lvd9;

    .line 119
    .line 120
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 121
    .line 122
    .line 123
    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 124
    .line 125
    .line 126
    return v2

    .line 127
    :pswitch_7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 128
    .line 129
    .line 130
    invoke-static {}, Lel9;->C()V

    .line 131
    .line 132
    .line 133
    goto/16 :goto_2

    .line 134
    .line 135
    :pswitch_8
    sget-object p0, Landroid/support/v4/media/MediaDescriptionCompat;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 136
    .line 137
    invoke-static {p2, p0}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    check-cast p0, Landroid/support/v4/media/MediaDescriptionCompat;

    .line 142
    .line 143
    invoke-static {}, Lel9;->C()V

    .line 144
    .line 145
    .line 146
    goto/16 :goto_2

    .line 147
    .line 148
    :pswitch_9
    sget-object p0, Landroid/support/v4/media/MediaDescriptionCompat;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 149
    .line 150
    invoke-static {p2, p0}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object p0

    .line 154
    check-cast p0, Landroid/support/v4/media/MediaDescriptionCompat;

    .line 155
    .line 156
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 157
    .line 158
    .line 159
    invoke-static {}, Lel9;->C()V

    .line 160
    .line 161
    .line 162
    goto/16 :goto_2

    .line 163
    .line 164
    :pswitch_a
    sget-object p0, Landroid/support/v4/media/MediaDescriptionCompat;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 165
    .line 166
    invoke-static {p2, p0}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    check-cast p0, Landroid/support/v4/media/MediaDescriptionCompat;

    .line 171
    .line 172
    invoke-static {}, Lel9;->C()V

    .line 173
    .line 174
    .line 175
    goto/16 :goto_2

    .line 176
    .line 177
    :pswitch_b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 178
    .line 179
    .line 180
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 181
    .line 182
    .line 183
    return v2

    .line 184
    :pswitch_c
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 185
    .line 186
    .line 187
    invoke-static {}, Lel9;->C()V

    .line 188
    .line 189
    .line 190
    goto/16 :goto_2

    .line 191
    .line 192
    :pswitch_d
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 193
    .line 194
    .line 195
    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 196
    .line 197
    .line 198
    return v2

    .line 199
    :pswitch_e
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object p0

    .line 203
    check-cast p0, Lvd9;

    .line 204
    .line 205
    if-eqz p0, :cond_3

    .line 206
    .line 207
    move v5, v6

    .line 208
    :cond_3
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 209
    .line 210
    .line 211
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 212
    .line 213
    .line 214
    return v2

    .line 215
    :pswitch_f
    invoke-static {p2, v4}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 216
    .line 217
    .line 218
    move-result-object p0

    .line 219
    check-cast p0, Landroid/net/Uri;

    .line 220
    .line 221
    invoke-static {p2, v7}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 222
    .line 223
    .line 224
    move-result-object p0

    .line 225
    check-cast p0, Landroid/os/Bundle;

    .line 226
    .line 227
    invoke-static {}, Lel9;->C()V

    .line 228
    .line 229
    .line 230
    goto/16 :goto_2

    .line 231
    .line 232
    :pswitch_10
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    invoke-static {p2, v7}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 236
    .line 237
    .line 238
    move-result-object p0

    .line 239
    check-cast p0, Landroid/os/Bundle;

    .line 240
    .line 241
    invoke-static {}, Lel9;->C()V

    .line 242
    .line 243
    .line 244
    goto/16 :goto_2

    .line 245
    .line 246
    :pswitch_11
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 247
    .line 248
    .line 249
    invoke-static {p2, v7}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 250
    .line 251
    .line 252
    move-result-object p0

    .line 253
    check-cast p0, Landroid/os/Bundle;

    .line 254
    .line 255
    invoke-static {}, Lel9;->C()V

    .line 256
    .line 257
    .line 258
    goto/16 :goto_2

    .line 259
    .line 260
    :pswitch_12
    invoke-static {}, Lel9;->C()V

    .line 261
    .line 262
    .line 263
    goto/16 :goto_2

    .line 264
    .line 265
    :pswitch_13
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    move-result-object p0

    .line 269
    check-cast p0, Lvd9;

    .line 270
    .line 271
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 272
    .line 273
    .line 274
    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 275
    .line 276
    .line 277
    return v2

    .line 278
    :pswitch_14
    invoke-static {}, Lel9;->C()V

    .line 279
    .line 280
    .line 281
    goto/16 :goto_2

    .line 282
    .line 283
    :pswitch_15
    invoke-static {}, Lel9;->C()V

    .line 284
    .line 285
    .line 286
    goto/16 :goto_2

    .line 287
    .line 288
    :pswitch_16
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 289
    .line 290
    .line 291
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 292
    .line 293
    .line 294
    return v2

    .line 295
    :pswitch_17
    invoke-virtual {p0}, Landroid/support/v4/media/session/b;->t()Landroid/support/v4/media/session/PlaybackStateCompat;

    .line 296
    .line 297
    .line 298
    move-result-object p0

    .line 299
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 300
    .line 301
    .line 302
    if-eqz p0, :cond_4

    .line 303
    .line 304
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 305
    .line 306
    .line 307
    invoke-virtual {p0, p3, v2}, Landroid/support/v4/media/session/PlaybackStateCompat;->writeToParcel(Landroid/os/Parcel;I)V

    .line 308
    .line 309
    .line 310
    return v2

    .line 311
    :cond_4
    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 312
    .line 313
    .line 314
    return v2

    .line 315
    :pswitch_18
    invoke-static {}, Lel9;->C()V

    .line 316
    .line 317
    .line 318
    goto/16 :goto_2

    .line 319
    .line 320
    :pswitch_19
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 321
    .line 322
    .line 323
    invoke-static {p2, v7}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 324
    .line 325
    .line 326
    move-result-object p0

    .line 327
    check-cast p0, Landroid/os/Bundle;

    .line 328
    .line 329
    invoke-static {}, Lel9;->C()V

    .line 330
    .line 331
    .line 332
    goto/16 :goto_2

    .line 333
    .line 334
    :pswitch_1a
    sget-object p0, Landroid/support/v4/media/RatingCompat;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 335
    .line 336
    invoke-static {p2, p0}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 337
    .line 338
    .line 339
    move-result-object p0

    .line 340
    check-cast p0, Landroid/support/v4/media/RatingCompat;

    .line 341
    .line 342
    invoke-static {}, Lel9;->C()V

    .line 343
    .line 344
    .line 345
    goto/16 :goto_2

    .line 346
    .line 347
    :pswitch_1b
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    .line 348
    .line 349
    .line 350
    invoke-static {}, Lel9;->C()V

    .line 351
    .line 352
    .line 353
    goto/16 :goto_2

    .line 354
    .line 355
    :pswitch_1c
    invoke-static {}, Lel9;->C()V

    .line 356
    .line 357
    .line 358
    goto/16 :goto_2

    .line 359
    .line 360
    :pswitch_1d
    invoke-static {}, Lel9;->C()V

    .line 361
    .line 362
    .line 363
    goto/16 :goto_2

    .line 364
    .line 365
    :pswitch_1e
    invoke-static {}, Lel9;->C()V

    .line 366
    .line 367
    .line 368
    goto/16 :goto_2

    .line 369
    .line 370
    :pswitch_1f
    invoke-static {}, Lel9;->C()V

    .line 371
    .line 372
    .line 373
    goto/16 :goto_2

    .line 374
    .line 375
    :pswitch_20
    invoke-static {}, Lel9;->C()V

    .line 376
    .line 377
    .line 378
    goto/16 :goto_2

    .line 379
    .line 380
    :pswitch_21
    invoke-static {}, Lel9;->C()V

    .line 381
    .line 382
    .line 383
    goto/16 :goto_2

    .line 384
    .line 385
    :pswitch_22
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    .line 386
    .line 387
    .line 388
    invoke-static {}, Lel9;->C()V

    .line 389
    .line 390
    .line 391
    goto/16 :goto_2

    .line 392
    .line 393
    :pswitch_23
    invoke-static {p2, v4}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 394
    .line 395
    .line 396
    move-result-object p0

    .line 397
    check-cast p0, Landroid/net/Uri;

    .line 398
    .line 399
    invoke-static {p2, v7}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 400
    .line 401
    .line 402
    move-result-object p0

    .line 403
    check-cast p0, Landroid/os/Bundle;

    .line 404
    .line 405
    invoke-static {}, Lel9;->C()V

    .line 406
    .line 407
    .line 408
    goto/16 :goto_2

    .line 409
    .line 410
    :pswitch_24
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 411
    .line 412
    .line 413
    invoke-static {p2, v7}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 414
    .line 415
    .line 416
    move-result-object p0

    .line 417
    check-cast p0, Landroid/os/Bundle;

    .line 418
    .line 419
    invoke-static {}, Lel9;->C()V

    .line 420
    .line 421
    .line 422
    goto/16 :goto_2

    .line 423
    .line 424
    :pswitch_25
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 425
    .line 426
    .line 427
    invoke-static {p2, v7}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 428
    .line 429
    .line 430
    move-result-object p0

    .line 431
    check-cast p0, Landroid/os/Bundle;

    .line 432
    .line 433
    invoke-static {}, Lel9;->C()V

    .line 434
    .line 435
    .line 436
    goto/16 :goto_2

    .line 437
    .line 438
    :pswitch_26
    invoke-static {}, Lel9;->C()V

    .line 439
    .line 440
    .line 441
    goto/16 :goto_2

    .line 442
    .line 443
    :pswitch_27
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 444
    .line 445
    .line 446
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 447
    .line 448
    .line 449
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 450
    .line 451
    .line 452
    invoke-static {}, Lel9;->C()V

    .line 453
    .line 454
    .line 455
    goto/16 :goto_2

    .line 456
    .line 457
    :pswitch_28
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 458
    .line 459
    .line 460
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 461
    .line 462
    .line 463
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 464
    .line 465
    .line 466
    invoke-static {}, Lel9;->C()V

    .line 467
    .line 468
    .line 469
    goto/16 :goto_2

    .line 470
    .line 471
    :pswitch_29
    invoke-static {}, Lel9;->C()V

    .line 472
    .line 473
    .line 474
    goto/16 :goto_2

    .line 475
    .line 476
    :pswitch_2a
    invoke-static {}, Lel9;->C()V

    .line 477
    .line 478
    .line 479
    goto/16 :goto_2

    .line 480
    .line 481
    :pswitch_2b
    invoke-static {}, Lel9;->C()V

    .line 482
    .line 483
    .line 484
    goto/16 :goto_2

    .line 485
    .line 486
    :pswitch_2c
    invoke-static {}, Lel9;->C()V

    .line 487
    .line 488
    .line 489
    goto/16 :goto_2

    .line 490
    .line 491
    :pswitch_2d
    invoke-static {}, Lel9;->C()V

    .line 492
    .line 493
    .line 494
    goto :goto_2

    .line 495
    :pswitch_2e
    invoke-static {}, Lel9;->C()V

    .line 496
    .line 497
    .line 498
    goto :goto_2

    .line 499
    :pswitch_2f
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 500
    .line 501
    .line 502
    move-result-object p1

    .line 503
    if-eqz p1, :cond_6

    .line 504
    .line 505
    invoke-interface {p1, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 506
    .line 507
    .line 508
    move-result-object v3

    .line 509
    if-eqz v3, :cond_5

    .line 510
    .line 511
    instance-of p4, v3, Lse7;

    .line 512
    .line 513
    if-eqz p4, :cond_5

    .line 514
    .line 515
    check-cast v3, Lse7;

    .line 516
    .line 517
    goto :goto_0

    .line 518
    :cond_5
    new-instance v3, Lqe7;

    .line 519
    .line 520
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 521
    .line 522
    .line 523
    iput-object p1, v3, Lqe7;->r:Landroid/os/IBinder;

    .line 524
    .line 525
    :cond_6
    :goto_0
    invoke-virtual {p0, v3}, Landroid/support/v4/media/session/b;->s(Lse7;)V

    .line 526
    .line 527
    .line 528
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 529
    .line 530
    .line 531
    goto :goto_3

    .line 532
    :pswitch_30
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 533
    .line 534
    .line 535
    move-result-object p1

    .line 536
    if-eqz p1, :cond_8

    .line 537
    .line 538
    invoke-interface {p1, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 539
    .line 540
    .line 541
    move-result-object v3

    .line 542
    if-eqz v3, :cond_7

    .line 543
    .line 544
    instance-of p4, v3, Lse7;

    .line 545
    .line 546
    if-eqz p4, :cond_7

    .line 547
    .line 548
    check-cast v3, Lse7;

    .line 549
    .line 550
    goto :goto_1

    .line 551
    :cond_7
    new-instance v3, Lqe7;

    .line 552
    .line 553
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 554
    .line 555
    .line 556
    iput-object p1, v3, Lqe7;->r:Landroid/os/IBinder;

    .line 557
    .line 558
    :cond_8
    :goto_1
    invoke-virtual {p0, v3}, Landroid/support/v4/media/session/b;->r(Lse7;)V

    .line 559
    .line 560
    .line 561
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 562
    .line 563
    .line 564
    goto :goto_3

    .line 565
    :pswitch_31
    sget-object p0, Landroid/view/KeyEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 566
    .line 567
    invoke-static {p2, p0}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 568
    .line 569
    .line 570
    move-result-object p0

    .line 571
    check-cast p0, Landroid/view/KeyEvent;

    .line 572
    .line 573
    invoke-static {}, Lel9;->C()V

    .line 574
    .line 575
    .line 576
    goto :goto_2

    .line 577
    :pswitch_32
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 578
    .line 579
    .line 580
    invoke-static {p2, v7}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 581
    .line 582
    .line 583
    move-result-object p0

    .line 584
    check-cast p0, Landroid/os/Bundle;

    .line 585
    .line 586
    sget-object p0, Landroid/support/v4/media/session/MediaSessionCompat$ResultReceiverWrapper;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 587
    .line 588
    invoke-static {p2, p0}, Lue7;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    .line 589
    .line 590
    .line 591
    move-result-object p0

    .line 592
    check-cast p0, Landroid/support/v4/media/session/MediaSessionCompat$ResultReceiverWrapper;

    .line 593
    .line 594
    invoke-static {}, Lel9;->C()V

    .line 595
    .line 596
    .line 597
    :goto_2
    move v2, v6

    .line 598
    :goto_3
    return v2

    .line 599
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final r(Lse7;)V
    .locals 6

    .line 1
    iget-object p0, p0, Landroid/support/v4/media/session/b;->r:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lvd9;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    new-instance v2, Lee9;

    .line 20
    .line 21
    const-string v3, "android.media.session.MediaController"

    .line 22
    .line 23
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    new-instance v4, Lfe9;

    .line 27
    .line 28
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput v0, v4, Lfe9;->a:I

    .line 32
    .line 33
    iput v1, v4, Lfe9;->b:I

    .line 34
    .line 35
    new-instance v5, Landroid/media/session/MediaSessionManager$RemoteUserInfo;

    .line 36
    .line 37
    invoke-direct {v5, v3, v0, v1}, Landroid/media/session/MediaSessionManager$RemoteUserInfo;-><init>(Ljava/lang/String;II)V

    .line 38
    .line 39
    .line 40
    iput-object v4, v2, Lee9;->a:Lfe9;

    .line 41
    .line 42
    iget-object v0, p0, Lvd9;->e:Landroid/os/RemoteCallbackList;

    .line 43
    .line 44
    invoke-virtual {v0, p1, v2}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    iget-object p0, p0, Lvd9;->d:Ljava/lang/Object;

    .line 48
    .line 49
    monitor-enter p0

    .line 50
    :try_start_0
    monitor-exit p0

    .line 51
    :cond_0
    return-void

    .line 52
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    throw p1

    .line 54
    :catchall_0
    move-exception p1
    invoke-static {p1}, Lshim/Shim;->logThrowable(Ljava/lang/Object;)V

    .line 55
    goto :goto_0
.end method

.method public final s(Lse7;)V
    .locals 1

    .line 1
    iget-object p0, p0, Landroid/support/v4/media/session/b;->r:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lvd9;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    iget-object v0, p0, Lvd9;->e:Landroid/os/RemoteCallbackList;

    .line 12
    .line 13
    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 14
    .line 15
    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 17
    .line 18
    .line 19
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Lvd9;->d:Ljava/lang/Object;

    .line 23
    .line 24
    monitor-enter p0

    .line 25
    :try_start_0
    monitor-exit p0

    .line 26
    :cond_0
    return-void

    .line 27
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    throw p1

    .line 29
    :catchall_0
    move-exception p1
    invoke-static {p1}, Lshim/Shim;->logThrowable(Ljava/lang/Object;)V

    .line 30
    goto :goto_0
.end method

.method public final t()Landroid/support/v4/media/session/PlaybackStateCompat;
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v0, v0, Landroid/support/v4/media/session/b;->r:Ljava/util/concurrent/atomic/AtomicReference;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Lvd9;

    .line 10
    .line 11
    if-eqz v0, :cond_6

    .line 12
    .line 13
    iget-object v1, v0, Lvd9;->f:Landroid/support/v4/media/session/PlaybackStateCompat;

    .line 14
    .line 15
    iget-object v0, v0, Lvd9;->g:Landroid/support/v4/media/MediaMetadataCompat;

    .line 16
    .line 17
    if-eqz v1, :cond_7

    .line 18
    .line 19
    iget v2, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->u:F

    .line 20
    .line 21
    iget-wide v3, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->y:J

    .line 22
    .line 23
    iget v5, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->r:I

    .line 24
    .line 25
    iget-wide v6, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->s:J

    .line 26
    .line 27
    const-wide/16 v8, -0x1

    .line 28
    .line 29
    cmp-long v10, v6, v8

    .line 30
    .line 31
    if-eqz v10, :cond_7

    .line 32
    .line 33
    const/4 v10, 0x3

    .line 34
    if-eq v5, v10, :cond_0

    .line 35
    .line 36
    const/4 v10, 0x4

    .line 37
    if-eq v5, v10, :cond_0

    .line 38
    .line 39
    const/4 v10, 0x5

    .line 40
    if-ne v5, v10, :cond_7

    .line 41
    .line 42
    :cond_0
    const-wide/16 v10, 0x0

    .line 43
    .line 44
    cmp-long v5, v3, v10

    .line 45
    .line 46
    if-lez v5, :cond_7

    .line 47
    .line 48
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 49
    .line 50
    .line 51
    move-result-wide v12

    .line 52
    sub-long v3, v12, v3

    .line 53
    .line 54
    long-to-float v3, v3

    .line 55
    mul-float/2addr v2, v3

    .line 56
    float-to-long v2, v2

    .line 57
    add-long/2addr v2, v6

    .line 58
    if-eqz v0, :cond_1

    .line 59
    .line 60
    iget-object v0, v0, Landroid/support/v4/media/MediaMetadataCompat;->r:Landroid/os/Bundle;

    .line 61
    .line 62
    const-string v4, "android.media.metadata.DURATION"

    .line 63
    .line 64
    invoke-virtual {v0, v4}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 65
    .line 66
    .line 67
    move-result v5

    .line 68
    if-eqz v5, :cond_1

    .line 69
    .line 70
    invoke-virtual {v0, v4, v10, v11}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;J)J

    .line 71
    .line 72
    .line 73
    move-result-wide v8

    .line 74
    :cond_1
    cmp-long v0, v8, v10

    .line 75
    .line 76
    if-ltz v0, :cond_2

    .line 77
    .line 78
    cmp-long v0, v2, v8

    .line 79
    .line 80
    if-gtz v0, :cond_4

    .line 81
    .line 82
    :cond_2
    cmp-long v0, v2, v10

    .line 83
    .line 84
    if-gez v0, :cond_3

    .line 85
    .line 86
    move-wide v8, v10

    .line 87
    goto :goto_0

    .line 88
    :cond_3
    move-wide v8, v2

    .line 89
    :cond_4
    :goto_0
    new-instance v14, Ljava/util/ArrayList;

    .line 90
    .line 91
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 92
    .line 93
    .line 94
    iget-wide v5, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->t:J

    .line 95
    .line 96
    move-wide v15, v8

    .line 97
    iget-wide v8, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->v:J

    .line 98
    .line 99
    iget v10, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->w:I

    .line 100
    .line 101
    iget-object v11, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->x:Ljava/lang/CharSequence;

    .line 102
    .line 103
    iget-object v0, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->z:Ljava/util/ArrayList;

    .line 104
    .line 105
    if-eqz v0, :cond_5

    .line 106
    .line 107
    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 108
    .line 109
    .line 110
    :cond_5
    iget-wide v2, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->A:J

    .line 111
    .line 112
    iget-object v0, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->B:Landroid/os/Bundle;

    .line 113
    .line 114
    move-wide/from16 v18, v15

    .line 115
    .line 116
    move-wide v15, v2

    .line 117
    move-wide/from16 v3, v18

    .line 118
    .line 119
    iget v2, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->r:I

    .line 120
    .line 121
    iget v7, v1, Landroid/support/v4/media/session/PlaybackStateCompat;->u:F

    .line 122
    .line 123
    new-instance v1, Landroid/support/v4/media/session/PlaybackStateCompat;

    .line 124
    .line 125
    move-object/from16 v17, v0

    .line 126
    .line 127
    invoke-direct/range {v1 .. v17}, Landroid/support/v4/media/session/PlaybackStateCompat;-><init>(IJJFJILjava/lang/CharSequence;JLjava/util/ArrayList;JLandroid/os/Bundle;)V

    .line 128
    .line 129
    .line 130
    goto :goto_1

    .line 131
    :cond_6
    const/4 v1, 0x0

    .line 132
    :cond_7
    :goto_1
    return-object v1
.end method
