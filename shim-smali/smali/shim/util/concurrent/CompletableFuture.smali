.class public Lshim/util/concurrent/CompletableFuture;
.super Ljava/lang/Object;
.source "CompletableFuture.java"


# instance fields
.field private final callbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private done:Z

.field private error:Ljava/lang/Throwable;

.field private result:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lshim/util/concurrent/CompletableFuture;->callbacks:Ljava/util/List;

    .line 10
    return-void
.end method

.method static synthetic access$000(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Throwable;
    .locals 0

    .line 7
    iget-object p0, p0, Lshim/util/concurrent/CompletableFuture;->error:Ljava/lang/Throwable;

    return-object p0
.end method

.method static synthetic access$100(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Object;
    .locals 0

    .line 7
    iget-object p0, p0, Lshim/util/concurrent/CompletableFuture;->result:Ljava/lang/Object;

    return-object p0
.end method

.method public static allOf([Lshim/util/concurrent/CompletableFuture;)Lshim/util/concurrent/CompletableFuture;
    .locals 6

    .line 13
    new-instance v0, Lshim/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Lshim/util/concurrent/CompletableFuture;-><init>()V

    .line 14
    array-length v1, p0

    if-nez v1, :cond_0

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lshim/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-object v0

    .line 15
    :cond_0
    array-length v1, p0

    filled-new-array {v1}, [I

    move-result-object v1

    .line 16
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, p0, v3

    .line 17
    new-instance v5, Lshim/util/concurrent/CompletableFuture$1;

    invoke-direct {v5, v1, v0}, Lshim/util/concurrent/CompletableFuture$1;-><init>([ILshim/util/concurrent/CompletableFuture;)V

    invoke-virtual {v4, v5}, Lshim/util/concurrent/CompletableFuture;->whenComplete(Lshim/function/BiConsumer;)Lshim/util/concurrent/CompletableFuture;

    .line 16
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 21
    :cond_1
    return-object v0
.end method

.method public static completedFuture(Ljava/lang/Object;)Lshim/util/concurrent/CompletableFuture;
    .locals 1

    .line 11
    new-instance v0, Lshim/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Lshim/util/concurrent/CompletableFuture;-><init>()V

    invoke-virtual {v0, p0}, Lshim/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private finish(Ljava/lang/Object;Ljava/lang/Throwable;)Z
    .locals 1

    .line 28
    monitor-enter p0

    .line 29
    :try_start_0
    iget-boolean v0, p0, Lshim/util/concurrent/CompletableFuture;->done:Z

    if-eqz v0, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 30
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lshim/util/concurrent/CompletableFuture;->done:Z

    iput-object p1, p0, Lshim/util/concurrent/CompletableFuture;->result:Ljava/lang/Object;

    iput-object p2, p0, Lshim/util/concurrent/CompletableFuture;->error:Ljava/lang/Throwable;

    .line 31
    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p0, Lshim/util/concurrent/CompletableFuture;->callbacks:Ljava/util/List;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object p2, p0, Lshim/util/concurrent/CompletableFuture;->callbacks:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 32
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 33
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 34
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Runnable;

    :try_start_1
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_0

    .line 35
    :cond_1
    return v0

    .line 33
    :catchall_1
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method private onDone(Ljava/lang/Runnable;)V
    .locals 2

    .line 53
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lshim/util/concurrent/CompletableFuture;->done:Z

    iget-boolean v1, p0, Lshim/util/concurrent/CompletableFuture;->done:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lshim/util/concurrent/CompletableFuture;->callbacks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 55
    :cond_1
    return-void

    .line 53
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method


# virtual methods
.method public complete(Ljava/lang/Object;)Z
    .locals 1

    .line 24
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lshim/util/concurrent/CompletableFuture;->finish(Ljava/lang/Object;Ljava/lang/Throwable;)Z

    move-result p1

    return p1
.end method

.method public completeExceptionally(Ljava/lang/Throwable;)Z
    .locals 1

    .line 25
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lshim/util/concurrent/CompletableFuture;->finish(Ljava/lang/Object;Ljava/lang/Throwable;)Z

    move-result p1

    return p1
.end method

.method public get()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    monitor-enter p0

    :goto_0
    :try_start_0
    iget-boolean v0, p0, Lshim/util/concurrent/CompletableFuture;->done:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    goto :goto_0

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture;->error:Ljava/lang/Throwable;

    if-nez v0, :cond_1

    .line 40
    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture;->result:Ljava/lang/Object;

    return-object v0

    .line 39
    :cond_1
    new-instance v0, Ljava/util/concurrent/ExecutionException;

    iget-object v1, p0, Lshim/util/concurrent/CompletableFuture;->error:Ljava/lang/Throwable;

    invoke-direct {v0, v1}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 38
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p1

    .line 44
    monitor-enter p0

    :try_start_0
    iget-boolean p3, p0, Lshim/util/concurrent/CompletableFuture;->done:Z

    if-nez p3, :cond_0

    invoke-virtual {p0, p1, p2}, Ljava/lang/Object;->wait(J)V

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    invoke-virtual {p0}, Lshim/util/concurrent/CompletableFuture;->isDone()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 46
    invoke-virtual {p0}, Lshim/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 45
    :cond_1
    new-instance p1, Ljava/util/concurrent/TimeoutException;

    invoke-direct {p1}, Ljava/util/concurrent/TimeoutException;-><init>()V

    throw p1

    .line 44
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized isDone()Z
    .locals 1

    monitor-enter p0

    .line 23
    :try_start_0
    iget-boolean v0, p0, Lshim/util/concurrent/CompletableFuture;->done:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 23
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public join()Ljava/lang/Object;
    .locals 2

    .line 49
    :try_start_0
    invoke-virtual {p0}, Lshim/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public thenAccept(Lshim/function/Consumer;)Lshim/util/concurrent/CompletableFuture;
    .locals 2

    .line 57
    new-instance v0, Lshim/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Lshim/util/concurrent/CompletableFuture;-><init>()V

    .line 58
    new-instance v1, Lshim/util/concurrent/CompletableFuture$2;

    invoke-direct {v1, p0, v0, p1}, Lshim/util/concurrent/CompletableFuture$2;-><init>(Lshim/util/concurrent/CompletableFuture;Lshim/util/concurrent/CompletableFuture;Lshim/function/Consumer;)V

    invoke-direct {p0, v1}, Lshim/util/concurrent/CompletableFuture;->onDone(Ljava/lang/Runnable;)V

    .line 62
    return-object v0
.end method

.method public thenRun(Ljava/lang/Runnable;)Lshim/util/concurrent/CompletableFuture;
    .locals 2

    .line 65
    new-instance v0, Lshim/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Lshim/util/concurrent/CompletableFuture;-><init>()V

    .line 66
    new-instance v1, Lshim/util/concurrent/CompletableFuture$3;

    invoke-direct {v1, p0, v0, p1}, Lshim/util/concurrent/CompletableFuture$3;-><init>(Lshim/util/concurrent/CompletableFuture;Lshim/util/concurrent/CompletableFuture;Ljava/lang/Runnable;)V

    invoke-direct {p0, v1}, Lshim/util/concurrent/CompletableFuture;->onDone(Ljava/lang/Runnable;)V

    .line 70
    return-object v0
.end method

.method public whenComplete(Lshim/function/BiConsumer;)Lshim/util/concurrent/CompletableFuture;
    .locals 2

    .line 73
    new-instance v0, Lshim/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Lshim/util/concurrent/CompletableFuture;-><init>()V

    .line 74
    new-instance v1, Lshim/util/concurrent/CompletableFuture$4;

    invoke-direct {v1, p0, p1, v0}, Lshim/util/concurrent/CompletableFuture$4;-><init>(Lshim/util/concurrent/CompletableFuture;Lshim/function/BiConsumer;Lshim/util/concurrent/CompletableFuture;)V

    invoke-direct {p0, v1}, Lshim/util/concurrent/CompletableFuture;->onDone(Ljava/lang/Runnable;)V

    .line 78
    return-object v0
.end method
