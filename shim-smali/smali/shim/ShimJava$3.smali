.class Lshim/ShimJava$3;
.super Ljava/lang/Object;
.source "ShimJava.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lshim/ShimJava;->comparatorComparingLong(Lshim/function/ToLongFunction;)Ljava/util/Comparator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$f:Lshim/function/ToLongFunction;


# direct methods
.method constructor <init>(Lshim/function/ToLongFunction;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 21
    iput-object p1, p0, Lshim/ShimJava$3;->val$f:Lshim/function/ToLongFunction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 3

    .line 21
    iget-object v0, p0, Lshim/ShimJava$3;->val$f:Lshim/function/ToLongFunction;

    invoke-interface {v0, p1}, Lshim/function/ToLongFunction;->applyAsLong(Ljava/lang/Object;)J

    move-result-wide v0

    iget-object p1, p0, Lshim/ShimJava$3;->val$f:Lshim/function/ToLongFunction;

    invoke-interface {p1, p2}, Lshim/function/ToLongFunction;->applyAsLong(Ljava/lang/Object;)J

    move-result-wide p1

    cmp-long v2, v0, p1

    if-gez v2, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    if-lez v2, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
