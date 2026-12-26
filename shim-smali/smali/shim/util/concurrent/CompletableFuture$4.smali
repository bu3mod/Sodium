.class Lshim/util/concurrent/CompletableFuture$4;
.super Ljava/lang/Object;
.source "CompletableFuture.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lshim/util/concurrent/CompletableFuture;->whenComplete(Lshim/function/BiConsumer;)Lshim/util/concurrent/CompletableFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lshim/util/concurrent/CompletableFuture;

.field final synthetic val$c:Lshim/function/BiConsumer;

.field final synthetic val$out:Lshim/util/concurrent/CompletableFuture;


# direct methods
.method constructor <init>(Lshim/util/concurrent/CompletableFuture;Lshim/function/BiConsumer;Lshim/util/concurrent/CompletableFuture;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lshim/util/concurrent/CompletableFuture$4;->this$0:Lshim/util/concurrent/CompletableFuture;

    iput-object p2, p0, Lshim/util/concurrent/CompletableFuture$4;->val$c:Lshim/function/BiConsumer;

    iput-object p3, p0, Lshim/util/concurrent/CompletableFuture$4;->val$out:Lshim/util/concurrent/CompletableFuture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 75
    :try_start_0
    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$4;->val$c:Lshim/function/BiConsumer;

    iget-object v1, p0, Lshim/util/concurrent/CompletableFuture$4;->this$0:Lshim/util/concurrent/CompletableFuture;

    invoke-static {v1}, Lshim/util/concurrent/CompletableFuture;->access$100(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lshim/util/concurrent/CompletableFuture$4;->this$0:Lshim/util/concurrent/CompletableFuture;

    invoke-static {v2}, Lshim/util/concurrent/CompletableFuture;->access$000(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Throwable;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lshim/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 76
    :goto_0
    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$4;->this$0:Lshim/util/concurrent/CompletableFuture;

    invoke-static {v0}, Lshim/util/concurrent/CompletableFuture;->access$000(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$4;->val$out:Lshim/util/concurrent/CompletableFuture;

    iget-object v1, p0, Lshim/util/concurrent/CompletableFuture$4;->this$0:Lshim/util/concurrent/CompletableFuture;

    invoke-static {v1}, Lshim/util/concurrent/CompletableFuture;->access$000(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Throwable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lshim/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$4;->val$out:Lshim/util/concurrent/CompletableFuture;

    iget-object v1, p0, Lshim/util/concurrent/CompletableFuture$4;->this$0:Lshim/util/concurrent/CompletableFuture;

    invoke-static {v1}, Lshim/util/concurrent/CompletableFuture;->access$100(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lshim/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 77
    :goto_1
    return-void
.end method
