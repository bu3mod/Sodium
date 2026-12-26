package shim.time;
import shim.time.chrono.ChronoZonedDateTime;
public final class ZonedDateTime implements ChronoZonedDateTime {
  private final long milli;
  public ZonedDateTime(long m){milli=m;}
  public Instant toInstant(){return new Instant(milli);}
}
