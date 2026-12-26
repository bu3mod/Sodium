.class Lshim/ShimJava$10;
.super Ljava/lang/ThreadLocal;
.source "ShimJava.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lshim/ShimJava;->threadLocalWithInitial(Lshim/function/Supplier;)Ljava/lang/ThreadLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$s:Lshim/function/Supplier;


# direct methods
.method constructor <init>(Lshim/function/Supplier;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lshim/ShimJava$10;->val$s:Lshim/function/Supplier;

    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected initialValue()Ljava/lang/Object;
    .locals 1

    .line 30
    iget-object v0, p0, Lshim/ShimJava$10;->val$s:Lshim/function/Supplier;

    invoke-interface {v0}, Lshim/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
