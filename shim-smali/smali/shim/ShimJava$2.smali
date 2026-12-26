.class Lshim/ShimJava$2;
.super Ljava/lang/Object;
.source "ShimJava.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lshim/ShimJava;->comparatorComparingInt(Lshim/function/ToIntFunction;)Ljava/util/Comparator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$f:Lshim/function/ToIntFunction;


# direct methods
.method constructor <init>(Lshim/function/ToIntFunction;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 20
    iput-object p1, p0, Lshim/ShimJava$2;->val$f:Lshim/function/ToIntFunction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 20
    iget-object v0, p0, Lshim/ShimJava$2;->val$f:Lshim/function/ToIntFunction;

    invoke-interface {v0, p1}, Lshim/function/ToIntFunction;->applyAsInt(Ljava/lang/Object;)I

    move-result p1

    iget-object v0, p0, Lshim/ShimJava$2;->val$f:Lshim/function/ToIntFunction;

    invoke-interface {v0, p2}, Lshim/function/ToIntFunction;->applyAsInt(Ljava/lang/Object;)I

    move-result p2

    if-ge p1, p2, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    if-le p1, p2, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
