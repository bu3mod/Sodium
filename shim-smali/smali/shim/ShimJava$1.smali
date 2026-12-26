.class Lshim/ShimJava$1;
.super Ljava/lang/Object;
.source "ShimJava.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lshim/ShimJava;->comparatorComparing(Lshim/function/Function;Ljava/util/Comparator;)Ljava/util/Comparator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Ljava/util/Comparator;

.field final synthetic val$f:Lshim/function/Function;


# direct methods
.method constructor <init>(Ljava/util/Comparator;Lshim/function/Function;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    iput-object p1, p0, Lshim/ShimJava$1;->val$c:Ljava/util/Comparator;

    iput-object p2, p0, Lshim/ShimJava$1;->val$f:Lshim/function/Function;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    .line 19
    iget-object v0, p0, Lshim/ShimJava$1;->val$c:Ljava/util/Comparator;

    iget-object v1, p0, Lshim/ShimJava$1;->val$f:Lshim/function/Function;

    invoke-interface {v1, p1}, Lshim/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iget-object v1, p0, Lshim/ShimJava$1;->val$f:Lshim/function/Function;

    invoke-interface {v1, p2}, Lshim/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method
