
import os,re,json
missing=[tuple(x) for x in json.load(open("logs/missing-java-methods.json"))]
# mapping (typ,name,sig,is_static) -> (shim_name, shim_sig)
def shim_sig(typ,sig,is_static):
    return sig if is_static else f"({typ}{sig[1:]}"
name_map={
 ("Ljava/util/HashMap;","getOrDefault"):"mapGetOrDefault",
 ("Ljava/util/Map;","getOrDefault"):"mapGetOrDefault",
 ("Ljava/util/AbstractMap;","getOrDefault"):"mapGetOrDefault",
 ("Ljava/util/HashMap;","computeIfAbsent"):"mapComputeIfAbsent",
 ("Ljava/util/LinkedHashMap;","computeIfAbsent"):"mapComputeIfAbsent",
 ("Ljava/util/concurrent/ConcurrentHashMap;","computeIfAbsent"):"mapComputeIfAbsent",
 ("Ljava/util/concurrent/ConcurrentHashMap;","compute"):"mapCompute",
 ("Ljava/util/concurrent/ConcurrentHashMap;","computeIfPresent"):"mapComputeIfPresent",
 ("Ljava/util/HashMap;","forEach"):"mapForEach",
 ("Ljava/util/Map;","forEach"):"mapForEach",
 ("Ljava/util/concurrent/ConcurrentHashMap;","forEach"):"mapForEach",
 ("Ljava/util/HashMap;","merge"):"mapMerge",
 ("Ljava/util/HashMap;","putIfAbsent"):"mapPutIfAbsent",
 ("Ljava/util/Map;","replace"):"mapReplace",
 ("Ljava/util/HashMap;","remove"):"mapRemove",
 ("Ljava/lang/Iterable;","forEach"):"iterableForEach",
 ("Ljava/util/ArrayList;","forEach"):"iterableForEach",
 ("Ljava/util/ArrayList;","removeIf"):"collectionRemoveIf",
 ("Ljava/util/Collection;","removeIf"):"collectionRemoveIf",
 ("Ljava/util/ArrayList;","sort"):"listSort",
 ("Ljava/util/List;","sort"):"listSort",
 ("Ljava/util/Comparator;","comparing"):"comparatorComparing",
 ("Ljava/util/Comparator;","comparingInt"):"comparatorComparingInt",
 ("Ljava/util/Comparator;","comparingLong"):"comparatorComparingLong",
 ("Ljava/util/Comparator;","naturalOrder"):"comparatorNaturalOrder",
 ("Ljava/util/Comparator;","reversed"):"comparatorReversed",
 ("Ljava/util/Comparator;","thenComparing"):"comparatorThenComparing",
 ("Ljava/util/Comparator;","thenComparingInt"):"comparatorThenComparingInt",
 ("Ljava/util/Comparator;","thenComparingLong"):"comparatorThenComparingLong",
 ("Ljava/util/Map$Entry;","comparingByKey"):"entryComparingByKey",
 ("Ljava/lang/String;","join"):"stringJoin",
 ("Ljava/lang/ThreadLocal;","withInitial"):"threadLocalWithInitial",
 ("Ljava/util/concurrent/atomic/AtomicInteger;","getAndUpdate"):"atomicGetAndUpdate",
 ("Ljava/util/concurrent/atomic/AtomicInteger;","updateAndGet"):"atomicUpdateAndGet",
 ("Ljava/util/concurrent/atomic/AtomicReference;","updateAndGet"):"atomicRefUpdateAndGet",
 ("Ljava/nio/ByteBuffer;","clear"):"byteBufferClear",
 ("Ljava/nio/ByteBuffer;","flip"):"byteBufferFlip",
 ("Ljava/nio/ByteBuffer;","limit"):"byteBufferLimit",
 ("Ljava/nio/ByteBuffer;","position"):"byteBufferPosition",
 ("Ljava/nio/ByteBuffer;","rewind"):"byteBufferRewind",
 ("Ljava/lang/Boolean;","hashCode"):"booleanHashCode",
 ("Ljava/lang/Double;","hashCode"):"doubleHashCode",
 ("Ljava/lang/Float;","hashCode"):"floatHashCode",
 ("Ljava/lang/Float;","isFinite"):"floatIsFinite",
 ("Ljava/lang/Integer;","hashCode"):"integerHashCode",
 ("Ljava/lang/Integer;","max"):"integerMax",
 ("Ljava/lang/Integer;","sum"):"integerSum",
 ("Ljava/lang/Long;","hashCode"):"longHashCode",
 ("Ljava/lang/Math;","floorMod"):"mathFloorMod",
 ("Ljava/lang/Short;","toUnsignedInt"):"shortToUnsignedInt",
 ("Ljava/util/Objects;","nonNull"):"objectsNonNull",
 ("Ljava/lang/reflect/Method;","getParameterCount"):"methodGetParameterCount",
 ("Ljava/io/File;","toPath"):"fileToPath",
 ("Ljava/util/Date;","toInstant"):"dateToInstant",
 ("Ljava/util/Collection;","stream"):"collectionStream",
}
# ShimJava signatures differ for some: map methods take Map not HashMap etc.
sig_override={
 "mapGetOrDefault":"(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
 "mapComputeIfAbsent":"(Ljava/util/Map;Ljava/lang/Object;Lshim/function/Function;)Ljava/lang/Object;",
 "mapCompute":"(Ljava/util/Map;Ljava/lang/Object;Lshim/function/BiFunction;)Ljava/lang/Object;",
 "mapComputeIfPresent":"(Ljava/util/Map;Ljava/lang/Object;Lshim/function/BiFunction;)Ljava/lang/Object;",
 "mapForEach":"(Ljava/util/Map;Lshim/function/BiConsumer;)V",
 "mapMerge":"(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;Lshim/function/BiFunction;)Ljava/lang/Object;",
 "mapPutIfAbsent":"(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
 "mapReplace":"(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
 "mapRemove":"(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Z",
 "iterableForEach":"(Ljava/lang/Iterable;Lshim/function/Consumer;)V",
 "collectionRemoveIf":"(Ljava/util/Collection;Lshim/function/Predicate;)Z",
 "listSort":"(Ljava/util/List;Ljava/util/Comparator;)V",
 "comparatorReversed":"(Ljava/util/Comparator;)Ljava/util/Comparator;",
 "comparatorThenComparing":"(Ljava/util/Comparator;Lshim/function/Function;)Ljava/util/Comparator;",
 "comparatorThenComparingInt":"(Ljava/util/Comparator;Lshim/function/ToIntFunction;)Ljava/util/Comparator;",
 "comparatorThenComparingLong":"(Ljava/util/Comparator;Lshim/function/ToLongFunction;)Ljava/util/Comparator;",
 "fileToPath":"(Ljava/io/File;)Ljava/lang/Object;",
 "dateToInstant":"(Ljava/util/Date;)Ljava/lang/Object;",
 "collectionStream":"(Ljava/util/Collection;)Ljava/lang/Object;",
}
invoke_pat=re.compile(r"invoke-(static|virtual|interface|direct|super)(/range)?\s+(\{[^}]*\}),\s*(L[^;]+;)->([^\s(]+)(\([^)]*\)\S+)")
missing_set=set(missing)
total=0; unmapped=set()
for root in ["smali-out/smali","smali-out/smali_classes2","smali-out/smali_classes3"]:
    for dirpath,_,names in os.walk(root):
        if "shim" in dirpath: continue
        for n in names:
            if not n.endswith(".smali"): continue
            p=os.path.join(dirpath,n); s=open(p,errors="ignore").read()
            def repl(m):
                global total
                kind,rng,regs,typ,name,sig=m.groups()
                key=(typ,name,sig,kind=="static")
                if key not in missing_set: return m.group(0)
                shim_name=name_map.get((typ,name))
                if not shim_name:
                    unmapped.add(key); return m.group(0)
                total+=1
                ssig=sig_override.get(shim_name, shim_sig(typ,sig,kind=="static"))
                return f"invoke-static{rng or ''} {regs}, Lshim/ShimJava;->{shim_name}{ssig}"
            s2=invoke_pat.sub(repl,s)
            if s2!=s: open(p,"w").write(s2)
print("rewritten",total,"unmapped",unmapped)
