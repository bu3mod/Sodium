.class public Lshim/ShimJava;
.super Ljava/lang/Object;
.source "ShimJava.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static atomicGetAndUpdate(Ljava/util/concurrent/atomic/AtomicInteger;Lshim/function/IntUnaryOperator;)I
    .locals 2

    .line 31
    nop

    :cond_0
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-interface {p1, v0}, Lshim/function/IntUnaryOperator;->applyAsInt(I)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0
.end method

.method public static atomicRefUpdateAndGet(Ljava/util/concurrent/atomic/AtomicReference;Lshim/function/UnaryOperator;)Ljava/lang/Object;
    .locals 2

    .line 33
    nop

    :cond_0
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Lshim/function/UnaryOperator;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lshim/ShimJava$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object v1
.end method

.method public static atomicUpdateAndGet(Ljava/util/concurrent/atomic/AtomicInteger;Lshim/function/IntUnaryOperator;)I
    .locals 2

    .line 32
    nop

    :cond_0
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-interface {p1, v0}, Lshim/function/IntUnaryOperator;->applyAsInt(I)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1
.end method

.method public static booleanHashCode(Z)I
    .locals 0

    .line 39
    if-eqz p0, :cond_0

    const/16 p0, 0x4cf

    goto :goto_0

    :cond_0
    const/16 p0, 0x4d5

    :goto_0
    return p0
.end method

.method public static byteBufferClear(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 0

    .line 34
    invoke-virtual {p0}, Ljava/nio/Buffer;->clear()Ljava/nio/Buffer;

    return-object p0
.end method

.method public static byteBufferFlip(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 0

    .line 35
    invoke-virtual {p0}, Ljava/nio/Buffer;->flip()Ljava/nio/Buffer;

    return-object p0
.end method

.method public static byteBufferLimit(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;
    .locals 0

    .line 36
    invoke-virtual {p0, p1}, Ljava/nio/Buffer;->limit(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public static byteBufferPosition(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public static byteBufferRewind(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 0

    .line 38
    invoke-virtual {p0}, Ljava/nio/Buffer;->rewind()Ljava/nio/Buffer;

    return-object p0
.end method

.method public static collectionRemoveIf(Ljava/util/Collection;Lshim/function/Predicate;)Z
    .locals 2

    .line 17
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Lshim/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static collectionStream(Ljava/util/Collection;)Ljava/lang/Object;
    .locals 0

    .line 53
    const/4 p0, 0x0

    return-object p0
.end method

.method public static comparatorComparing(Lshim/function/Function;Ljava/util/Comparator;)Ljava/util/Comparator;
    .locals 1

    .line 19
    new-instance v0, Lshim/ShimJava$1;

    invoke-direct {v0, p1, p0}, Lshim/ShimJava$1;-><init>(Ljava/util/Comparator;Lshim/function/Function;)V

    return-object v0
.end method

.method public static comparatorComparingInt(Lshim/function/ToIntFunction;)Ljava/util/Comparator;
    .locals 1

    .line 20
    new-instance v0, Lshim/ShimJava$2;

    invoke-direct {v0, p0}, Lshim/ShimJava$2;-><init>(Lshim/function/ToIntFunction;)V

    return-object v0
.end method

.method public static comparatorComparingLong(Lshim/function/ToLongFunction;)Ljava/util/Comparator;
    .locals 1

    .line 21
    new-instance v0, Lshim/ShimJava$3;

    invoke-direct {v0, p0}, Lshim/ShimJava$3;-><init>(Lshim/function/ToLongFunction;)V

    return-object v0
.end method

.method public static comparatorNaturalOrder()Ljava/util/Comparator;
    .locals 1

    .line 22
    new-instance v0, Lshim/ShimJava$4;

    invoke-direct {v0}, Lshim/ShimJava$4;-><init>()V

    return-object v0
.end method

.method public static comparatorReversed(Ljava/util/Comparator;)Ljava/util/Comparator;
    .locals 1

    .line 23
    new-instance v0, Lshim/ShimJava$5;

    invoke-direct {v0, p0}, Lshim/ShimJava$5;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static comparatorThenComparing(Ljava/util/Comparator;Lshim/function/Function;)Ljava/util/Comparator;
    .locals 1

    .line 24
    new-instance v0, Lshim/ShimJava$6;

    invoke-direct {v0, p0, p1}, Lshim/ShimJava$6;-><init>(Ljava/util/Comparator;Lshim/function/Function;)V

    return-object v0
.end method

.method public static comparatorThenComparingInt(Ljava/util/Comparator;Lshim/function/ToIntFunction;)Ljava/util/Comparator;
    .locals 1

    .line 25
    new-instance v0, Lshim/ShimJava$7;

    invoke-direct {v0, p0, p1}, Lshim/ShimJava$7;-><init>(Ljava/util/Comparator;Lshim/function/ToIntFunction;)V

    return-object v0
.end method

.method public static comparatorThenComparingLong(Ljava/util/Comparator;Lshim/function/ToLongFunction;)Ljava/util/Comparator;
    .locals 1

    .line 26
    new-instance v0, Lshim/ShimJava$8;

    invoke-direct {v0, p0, p1}, Lshim/ShimJava$8;-><init>(Ljava/util/Comparator;Lshim/function/ToLongFunction;)V

    return-object v0
.end method

.method public static dateToInstant(Ljava/util/Date;)Ljava/lang/Object;
    .locals 0

    .line 52
    const/4 p0, 0x0

    return-object p0
.end method

.method public static doubleHashCode(D)I
    .locals 2

    .line 40
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide p0

    const/16 v0, 0x20

    ushr-long v0, p0, v0

    xor-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method public static entryComparingByKey()Ljava/util/Comparator;
    .locals 1

    .line 27
    new-instance v0, Lshim/ShimJava$9;

    invoke-direct {v0}, Lshim/ShimJava$9;-><init>()V

    return-object v0
.end method

.method public static fileToPath(Ljava/io/File;)Ljava/lang/Object;
    .locals 0

    .line 51
    const/4 p0, 0x0

    return-object p0
.end method

.method public static floatHashCode(F)I
    .locals 0

    .line 41
    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p0

    return p0
.end method

.method public static floatIsFinite(F)Z
    .locals 1

    .line 42
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static integerHashCode(I)I
    .locals 0

    .line 43
    return p0
.end method

.method public static integerMax(II)I
    .locals 0

    .line 44
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static integerSum(II)I
    .locals 0

    .line 45
    add-int/2addr p0, p1

    return p0
.end method

.method public static iterableForEach(Ljava/lang/Iterable;Lshim/function/Consumer;)V
    .locals 1

    .line 16
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Lshim/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static listSort(Ljava/util/List;Ljava/util/Comparator;)V
    .locals 0

    .line 18
    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method public static longHashCode(J)I
    .locals 2

    .line 46
    const/16 v0, 0x20

    ushr-long v0, p0, v0

    xor-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method

.method public static mapCompute(Ljava/util/Map;Ljava/lang/Object;Lshim/function/BiFunction;)Ljava/lang/Object;
    .locals 1

    .line 9
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Lshim/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_0

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-object p2
.end method

.method public static mapComputeIfAbsent(Ljava/util/Map;Ljava/lang/Object;Lshim/function/Function;)Ljava/lang/Object;
    .locals 1

    .line 8
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-interface {p2, p1}, Lshim/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public static mapComputeIfPresent(Ljava/util/Map;Ljava/lang/Object;Lshim/function/BiFunction;)Ljava/lang/Object;
    .locals 1

    .line 10
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p2, p1, v0}, Lshim/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-object p2
.end method

.method public static mapForEach(Ljava/util/Map;Lshim/function/BiConsumer;)V
    .locals 2

    .line 11
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Lshim/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static mapGetOrDefault(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 7
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    move-object p2, p0

    :cond_0
    return-object p2
.end method

.method public static mapMerge(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;Lshim/function/BiFunction;)Ljava/lang/Object;
    .locals 1

    .line 12
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p3, v0, p2}, Lshim/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    :goto_0
    if-nez p2, :cond_1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    return-object p2
.end method

.method public static mapPutIfAbsent(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 13
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public static mapRemove(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 1

    .line 15
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p2, :cond_0

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    :goto_0
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static mapReplace(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 14
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static mathFloorMod(II)I
    .locals 1

    .line 47
    rem-int/2addr p0, p1

    xor-int v0, p0, p1

    if-gez v0, :cond_0

    if-eqz p0, :cond_0

    add-int/2addr p0, p1

    :cond_0
    return p0
.end method

.method public static methodGetParameterCount(Ljava/lang/reflect/Method;)I
    .locals 0

    .line 50
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p0

    array-length p0, p0

    return p0
.end method

.method public static objectsNonNull(Ljava/lang/Object;)Z
    .locals 0

    .line 49
    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static shortToUnsignedInt(S)I
    .locals 1

    .line 48
    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public static stringJoin(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
    .locals 3

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static stringJoin(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 3

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_0
    aget-object v2, p1, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static threadLocalWithInitial(Lshim/function/Supplier;)Ljava/lang/ThreadLocal;
    .locals 1

    .line 30
    new-instance v0, Lshim/ShimJava$10;

    invoke-direct {v0, p0}, Lshim/ShimJava$10;-><init>(Lshim/function/Supplier;)V

    return-object v0
.end method
