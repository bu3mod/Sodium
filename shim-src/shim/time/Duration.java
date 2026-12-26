package shim.time;
import shim.time.temporal.TemporalUnit;
public final class Duration {
  public static final Duration ZERO = new Duration(0);
  private final long nanos;
  private Duration(long n){nanos=n;}
  public static Duration ofNanos(long n){return new Duration(n);}
  public static Duration ofMillis(long m){return new Duration(m*1000000L);}
  public static Duration ofSeconds(long s){return new Duration(s*1000000000L);}
  public static Duration ofSeconds(long s,long n){return new Duration(s*1000000000L+n);}
  public static Duration ofMinutes(long m){return ofSeconds(m*60);}
  public static Duration ofHours(long h){return ofSeconds(h*3600);}
  public static Duration ofDays(long d){return ofSeconds(d*86400);}
  public static Duration of(long amount, TemporalUnit unit){return new Duration(amount*unit.getDuration().nanos);}
  public long toMillis(){return nanos/1000000L;}
  public long getSeconds(){return nanos/1000000000L;}
  public long toDays(){return getSeconds()/86400L;}
  public Duration plusNanos(long n){return new Duration(nanos+n);}
  public String toString(){return "PT"+getSeconds()+"S";}
}
