package shim.time;
import shim.time.format.DateTimeFormatter;
import shim.time.temporal.TemporalAccessor;
public final class LocalDateTime implements TemporalAccessor {
  private final long milli;
  public LocalDateTime(long m){milli=m;}
  public String format(DateTimeFormatter f){return f.format(this);}
  public String toString(){return new java.util.Date(milli).toString();}
}
