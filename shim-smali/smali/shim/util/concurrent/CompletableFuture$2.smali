.class Lshim/util/concurrent/CompletableFuture$2;
.super Ljava/lang/Object;
.source "CompletableFuture.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lshim/util/concurrent/CompletableFuture;->thenAccept(Lshim/function/Consumer;)Lshim/util/concurrent/CompletableFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lshim/util/concurrent/CompletableFuture;

.field final synthetic val$c:Lshim/function/Consumer;

.field final synthetic val$out:Lshim/util/concurrent/CompletableFuture;


# direct methods
.method constructor <init>(Lshim/util/concurrent/CompletableFuture;Lshim/util/concurrent/CompletableFuture;Lshim/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 58
    iput-object p1, p0, Lshim/util/concurrent/CompletableFuture$2;->this$0:Lshim/util/concurrent/CompletableFuture;

    iput-object p2, p0, Lshim/util/concurrent/CompletableFuture$2;->val$out:Lshim/util/concurrent/CompletableFuture;

    iput-object p3, p0, Lshim/util/concurrent/CompletableFuture$2;->val$c:Lshim/function/Consumer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 59
    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$2;->this$0:Lshim/util/concurrent/CompletableFuture;

    invoke-static {v0}, Lshim/util/concurrent/CompletableFuture;->access$000(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$2;->val$out:Lshim/util/concurrent/CompletableFuture;

    iget-object v1, p0, Lshim/util/concurrent/CompletableFuture$2;->this$0:Lshim/util/concurrent/CompletableFuture;

    invoke-static {v1}, Lshim/util/concurrent/CompletableFuture;->access$000(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Throwable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lshim/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    goto :goto_0

    .line 60
    :cond_0
    :try_start_0
    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$2;->val$c:Lshim/function/Consumer;

    iget-object v1, p0, Lshim/util/concurrent/CompletableFuture$2;->this$0:Lshim/util/concurrent/CompletableFuture;

    invoke-static {v1}, Lshim/util/concurrent/CompletableFuture;->access$100(Lshim/util/concurrent/CompletableFuture;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lshim/function/Consumer;->accept(Ljava/lang/Object;)V

    iget-object v0, p0, Lshim/util/concurrent/CompletableFuture$2;->val$out:Lshim/util/concurrent/CompletableFuture;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lshim/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lshim/util/concurrent/CompletableFuture$2;->val$out:Lshim/util/concurrent/CompletableFuture;

    invoke-virtual {v1, v0}, Lshim/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 61
    :goto_0
    return-void
.end method
