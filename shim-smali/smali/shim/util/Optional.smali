.class public final Lshim/util/Optional;
.super Ljava/lang/Object;
.source "Optional.java"


# instance fields
.field private final v:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lshim/util/Optional;->v:Ljava/lang/Object;

    return-void
.end method

.method public static empty()Lshim/util/Optional;
    .locals 2

    .line 7
    new-instance v0, Lshim/util/Optional;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lshim/util/Optional;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static of(Ljava/lang/Object;)Lshim/util/Optional;
    .locals 1

    .line 8
    if-eqz p0, :cond_0

    new-instance v0, Lshim/util/Optional;

    invoke-direct {v0, p0}, Lshim/util/Optional;-><init>(Ljava/lang/Object;)V

    return-object v0

    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0}, Ljava/lang/NullPointerException;-><init>()V

    throw p0
.end method

.method public static ofNullable(Ljava/lang/Object;)Lshim/util/Optional;
    .locals 1

    .line 9
    new-instance v0, Lshim/util/Optional;

    invoke-direct {v0, p0}, Lshim/util/Optional;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 1

    .line 11
    iget-object v0, p0, Lshim/util/Optional;->v:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lshim/util/Optional;->v:Ljava/lang/Object;

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public ifPresent(Lshim/function/Consumer;)V
    .locals 1

    .line 12
    iget-object v0, p0, Lshim/util/Optional;->v:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lshim/util/Optional;->v:Ljava/lang/Object;

    invoke-interface {p1, v0}, Lshim/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public isPresent()Z
    .locals 1

    .line 10
    iget-object v0, p0, Lshim/util/Optional;->v:Ljava/lang/Object;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public map(Lshim/function/Function;)Lshim/util/Optional;
    .locals 1

    .line 13
    iget-object v0, p0, Lshim/util/Optional;->v:Ljava/lang/Object;

    if-nez v0, :cond_0

    invoke-static {}, Lshim/util/Optional;->empty()Lshim/util/Optional;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lshim/util/Optional;->v:Ljava/lang/Object;

    invoke-interface {p1, v0}, Lshim/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lshim/util/Optional;->ofNullable(Ljava/lang/Object;)Lshim/util/Optional;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public orElse(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 14
    iget-object v0, p0, Lshim/util/Optional;->v:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object p1, p0, Lshim/util/Optional;->v:Ljava/lang/Object;

    :cond_0
    return-object p1
.end method
