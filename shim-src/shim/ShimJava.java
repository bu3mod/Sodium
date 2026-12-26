package shim;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;
import shim.function.*;
public class ShimJava {
    public static Object mapGetOrDefault(Map m,Object k,Object d){ Object v=m.get(k); return v!=null?v:d; }
    public static Object mapComputeIfAbsent(Map m,Object k,Function f){ Object v=m.get(k); if(v==null){ v=f.apply(k); if(v!=null) m.put(k,v); } return v; }
    public static Object mapCompute(Map m,Object k,BiFunction f){ Object v=f.apply(k,m.get(k)); if(v==null) m.remove(k); else m.put(k,v); return v; }
    public static Object mapComputeIfPresent(Map m,Object k,BiFunction f){ Object old=m.get(k); if(old==null) return null; Object v=f.apply(k,old); if(v==null) m.remove(k); else m.put(k,v); return v; }
    public static void mapForEach(Map m,BiConsumer c){ for(Object e:m.entrySet()){ Map.Entry en=(Map.Entry)e; c.accept(en.getKey(),en.getValue()); } }
    public static Object mapMerge(Map m,Object k,Object v,BiFunction f){ Object old=m.get(k); Object nv=(old==null)?v:f.apply(old,v); if(nv==null) m.remove(k); else m.put(k,nv); return nv; }
    public static Object mapPutIfAbsent(Map m,Object k,Object v){ Object old=m.get(k); if(old==null) m.put(k,v); return old; }
    public static Object mapReplace(Map m,Object k,Object v){ if(!m.containsKey(k)) return null; return m.put(k,v); }
    public static boolean mapRemove(Map m,Object k,Object v){ if(m.containsKey(k) && (v==null?m.get(k)==null:v.equals(m.get(k)))){ m.remove(k); return true; } return false; }
    public static void iterableForEach(Iterable it,Consumer c){ for(Object o:it) c.accept(o); }
    public static boolean collectionRemoveIf(Collection col,Predicate p){ boolean changed=false; Iterator it=col.iterator(); while(it.hasNext()){ if(p.test(it.next())){ it.remove(); changed=true; } } return changed; }
    public static void listSort(List l,Comparator c){ Collections.sort(l,c); }
    public static Comparator comparatorComparing(final Function f,final Comparator c){ return new Comparator(){ public int compare(Object a,Object b){ return c.compare(f.apply(a),f.apply(b)); } }; }
    public static Comparator comparatorComparingInt(final ToIntFunction f){ return new Comparator(){ public int compare(Object a,Object b){ int x=f.applyAsInt(a),y=f.applyAsInt(b); return x<y?-1:(x>y?1:0); } }; }
    public static Comparator comparatorComparingLong(final ToLongFunction f){ return new Comparator(){ public int compare(Object a,Object b){ long x=f.applyAsLong(a),y=f.applyAsLong(b); return x<y?-1:(x>y?1:0); } }; }
    public static Comparator comparatorNaturalOrder(){ return new Comparator(){ public int compare(Object a,Object b){ return ((Comparable)a).compareTo(b); } }; }
    public static Comparator comparatorReversed(final Comparator c){ return new Comparator(){ public int compare(Object a,Object b){ return c.compare(b,a); } }; }
    public static Comparator comparatorThenComparing(final Comparator c,final Function f){ return new Comparator(){ public int compare(Object a,Object b){ int r=c.compare(a,b); if(r!=0) return r; Object x=f.apply(a),y=f.apply(b); return ((Comparable)x).compareTo(y); } }; }
    public static Comparator comparatorThenComparingInt(final Comparator c,final ToIntFunction f){ return new Comparator(){ public int compare(Object a,Object b){ int r=c.compare(a,b); if(r!=0) return r; int x=f.applyAsInt(a),y=f.applyAsInt(b); return x<y?-1:(x>y?1:0); } }; }
    public static Comparator comparatorThenComparingLong(final Comparator c,final ToLongFunction f){ return new Comparator(){ public int compare(Object a,Object b){ int r=c.compare(a,b); if(r!=0) return r; long x=f.applyAsLong(a),y=f.applyAsLong(b); return x<y?-1:(x>y?1:0); } }; }
    public static Comparator entryComparingByKey(){ return new Comparator(){ public int compare(Object a,Object b){ Object x=((Map.Entry)a).getKey(),y=((Map.Entry)b).getKey(); return ((Comparable)x).compareTo(y); } }; }
    public static String stringJoin(CharSequence delim,Iterable parts){ StringBuilder sb=new StringBuilder(); boolean first=true; for(Object o:parts){ if(!first) sb.append(delim); first=false; sb.append(o); } return sb.toString(); }
    public static String stringJoin(CharSequence delim,CharSequence[] parts){ StringBuilder sb=new StringBuilder(); for(int i=0;i<parts.length;i++){ if(i>0) sb.append(delim); sb.append(parts[i]); } return sb.toString(); }
    public static ThreadLocal threadLocalWithInitial(final Supplier s){ return new ThreadLocal(){ protected Object initialValue(){ return s.get(); } }; }
    public static int atomicGetAndUpdate(AtomicInteger a,IntUnaryOperator f){ while(true){ int cur=a.get(); int nxt=f.applyAsInt(cur); if(a.compareAndSet(cur,nxt)) return cur; } }
    public static int atomicUpdateAndGet(AtomicInteger a,IntUnaryOperator f){ while(true){ int cur=a.get(); int nxt=f.applyAsInt(cur); if(a.compareAndSet(cur,nxt)) return nxt; } }
    public static Object atomicRefUpdateAndGet(AtomicReference a,UnaryOperator f){ while(true){ Object cur=a.get(); Object nxt=f.apply(cur); if(a.compareAndSet(cur,nxt)) return nxt; } }
    public static java.nio.ByteBuffer byteBufferClear(java.nio.ByteBuffer b){ ((java.nio.Buffer)b).clear(); return b; }
    public static java.nio.ByteBuffer byteBufferFlip(java.nio.ByteBuffer b){ ((java.nio.Buffer)b).flip(); return b; }
    public static java.nio.ByteBuffer byteBufferLimit(java.nio.ByteBuffer b,int l){ ((java.nio.Buffer)b).limit(l); return b; }
    public static java.nio.ByteBuffer byteBufferPosition(java.nio.ByteBuffer b,int p){ ((java.nio.Buffer)b).position(p); return b; }
    public static java.nio.ByteBuffer byteBufferRewind(java.nio.ByteBuffer b){ ((java.nio.Buffer)b).rewind(); return b; }
    public static int booleanHashCode(boolean v){ return v?1231:1237; }
    public static int doubleHashCode(double v){ long l=Double.doubleToLongBits(v); return (int)(l^(l>>>32)); }
    public static int floatHashCode(float v){ return Float.floatToIntBits(v); }
    public static boolean floatIsFinite(float v){ return !Float.isNaN(v) && !Float.isInfinite(v); }
    public static int integerHashCode(int v){ return v; }
    public static int integerMax(int a,int b){ return Math.max(a,b); }
    public static int integerSum(int a,int b){ return a+b; }
    public static int longHashCode(long v){ return (int)(v^(v>>>32)); }
    public static int mathFloorMod(int x,int y){ int r=x%y; if((r^y)<0 && r!=0) r+=y; return r; }
    public static int shortToUnsignedInt(short v){ return v & 0xffff; }
    public static boolean objectsNonNull(Object o){ return o!=null; }
    public static int methodGetParameterCount(java.lang.reflect.Method m){ return m.getParameterTypes().length; }
    public static Object fileToPath(java.io.File f){ return null; }
    public static Object dateToInstant(java.util.Date d){ return null; }
    public static Object collectionStream(Collection c){ return null; }
}
