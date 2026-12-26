.class Lshim/util/concurrent/CompletableFuture$3;
.super Ljava/lang/Object;
.source "CompletableFuture.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lshim/util/concurrent/CompletableFuture;->thenRun(Ljava/lang/Runnable;)Lshim/util/concurrent/CompletableFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lshim/util/concurrent/CompletableFuture;

.field final synthetic val$out:Lshim/util/concurrent/CompletableFuture;

.field final synthetic val$r:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lshim/util/concurrent/CompletableFuture;Lshim/util/concurrent/CompletableFuture;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lshim/util/concurrent/CompletableFuture$3;->this$0:Lshim/util/concurrent/CompletableFuture;

    iput-object p2, p0, Lshim/util/concurrent/CompletableFuture$3;->val$out:Lshim/util/concurrent/CompletableFuture;

    iput-object p3, p0, Lshim/util/concurrent/CompletableFuture$3;->val$r:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 67
    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$3;->this$0:Lshim/util/concurrent/CompletableFuture;

    invoke-static {v0}, Lshim/util/concurrent/CompletableFuture;->access$000(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$3;->val$out:Lshim/util/concurrent/CompletableFuture;

    iget-object v1, p0, Lshim/util/concurrent/CompletableFuture$3;->this$0:Lshim/util/concurrent/CompletableFuture;

    invoke-static {v1}, Lshim/util/concurrent/CompletableFuture;->access$000(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Throwable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lshim/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    goto :goto_0

    .line 68
    :cond_0
    :try_start_0
    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$3;->val$r:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$3;->val$out:Lshim/util/concurrent/CompletableFuture;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lshim/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lshim/util/concurrent/CompletableFuture$3;->val$out:Lshim/util/concurrent/CompletableFuture;

    invoke-virtual {v1, v0}, Lshim/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 69
    :goto_0
    return-void
.end method
