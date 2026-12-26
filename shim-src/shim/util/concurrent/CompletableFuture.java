package shim.util.concurrent;
import shim.function.BiConsumer;
import shim.function.Consumer;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
public class CompletableFuture {
  private boolean done; private Object result; private Throwable error;
  private final List<Runnable> callbacks=new ArrayList<Runnable>();
  public CompletableFuture(){}
  public static CompletableFuture completedFuture(Object v){CompletableFuture f=new CompletableFuture();f.complete(v);return f;}
  public static CompletableFuture allOf(CompletableFuture[] fs){
    final CompletableFuture out=new CompletableFuture();
    if(fs.length==0){out.complete(null);return out;}
    final int[] remaining={fs.length};
    for(CompletableFuture f:fs){
      f.whenComplete(new BiConsumer(){public void accept(Object v,Object e){
        synchronized(remaining){ if(--remaining[0]==0) out.complete(null); }
      }});
    }
    return out;
  }
  public synchronized boolean isDone(){return done;}
  public boolean complete(Object v){return finish(v,null);}
  public boolean completeExceptionally(Throwable t){return finish(null,t);}
  private boolean finish(Object v,Throwable t){
    List<Runnable> cbs;
    synchronized(this){
      if(done) return false;
      done=true; result=v; error=t;
      cbs=new ArrayList<Runnable>(callbacks); callbacks.clear();
      notifyAll();
    }
    for(Runnable r:cbs){ try{r.run();}catch(Throwable ignored){} }
    return true;
  }
  public Object get() throws Exception {
    synchronized(this){ while(!done) wait(); }
    if(error!=null) throw new java.util.concurrent.ExecutionException(error);
    return result;
  }
  public Object get(long timeout, TimeUnit unit) throws Exception {
    long ms=unit.toMillis(timeout);
    synchronized(this){ if(!done) wait(ms); }
    if(!isDone()) throw new java.util.concurrent.TimeoutException();
    return get();
  }
  public Object join(){
    try{return get();}catch(Exception e){throw new RuntimeException(e);}
  }
  private void onDone(final Runnable r){
    boolean runNow;
    synchronized(this){ runNow=done; if(!done) callbacks.add(r); }
    if(runNow) r.run();
  }
  public CompletableFuture thenAccept(final Consumer c){
    final CompletableFuture out=new CompletableFuture();
    onDone(new Runnable(){public void run(){
      if(error!=null) out.completeExceptionally(error);
      else { try{c.accept(result);out.complete(null);}catch(Throwable t){out.completeExceptionally(t);} }
    }});
    return out;
  }
  public CompletableFuture thenRun(final Runnable r){
    final CompletableFuture out=new CompletableFuture();
    onDone(new Runnable(){public void run(){
      if(error!=null) out.completeExceptionally(error);
      else { try{r.run();out.complete(null);}catch(Throwable t){out.completeExceptionally(t);} }
    }});
    return out;
  }
  public CompletableFuture whenComplete(final BiConsumer c){
    final CompletableFuture out=new CompletableFuture();
    onDone(new Runnable(){public void run(){
      try{c.accept(result,error);}catch(Throwable ignored){}
      if(error!=null) out.completeExceptionally(error); else out.complete(result);
    }});
    return out;
  }
}
