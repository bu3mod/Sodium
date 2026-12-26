.class Lshim/util/concurrent/CompletableFuture$1;
.super Ljava/lang/Object;
.source "CompletableFuture.java"

# interfaces
.implements Lshim/function/BiConsumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lshim/util/concurrent/CompletableFuture;->allOf([Lshim/util/concurrent/CompletableFuture;)Lshim/util/concurrent/CompletableFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$out:Lshim/util/concurrent/CompletableFuture;

.field final synthetic val$remaining:[I


# direct methods
.method constructor <init>([ILshim/util/concurrent/CompletableFuture;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 17
    iput-object p1, p0, Lshim/util/concurrent/CompletableFuture$1;->val$remaining:[I

    iput-object p2, p0, Lshim/util/concurrent/CompletableFuture$1;->val$out:Lshim/util/concurrent/CompletableFuture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 18
    iget-object p1, p0, Lshim/util/concurrent/CompletableFuture$1;->val$remaining:[I

    monitor-enter p1

    :try_start_0
    iget-object p2, p0, Lshim/util/concurrent/CompletableFuture$1;->val$remaining:[I

    const/4 v0, 0x0

    aget v1, p2, v0

    add-int/lit8 v1, v1, -0x1

    aput v1, p2, v0

    if-nez v1, :cond_0

    iget-object p2, p0, Lshim/util/concurrent/CompletableFuture$1;->val$out:Lshim/util/concurrent/CompletableFuture;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lshim/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    :cond_0
    monitor-exit p1

    .line 19
    return-void

    .line 18
    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method
