package shim.util;
import shim.function.Consumer;
import shim.function.Function;
public final class Optional {
  private final Object v;
  private Optional(Object v){this.v=v;}
  public static Optional empty(){return new Optional(null);}
  public static Optional of(Object v){if(v==null)throw new NullPointerException();return new Optional(v);}
  public static Optional ofNullable(Object v){return new Optional(v);}
  public boolean isPresent(){return v!=null;}
  public Object get(){if(v==null)throw new java.util.NoSuchElementException();return v;}
  public void ifPresent(Consumer c){if(v!=null)c.accept(v);}
  public Optional map(Function f){return v==null?empty():ofNullable(f.apply(v));}
  public Object orElse(Object o){return v!=null?v:o;}
}
