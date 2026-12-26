package shim.time.temporal;
import shim.time.Duration;
public enum ChronoUnit implements TemporalUnit {
  NANOS(1L), MICROS(1000L), MILLIS(1000000L), SECONDS(1000000000L),
  MINUTES(60L*1000000000L), HOURS(3600L*1000000000L), DAYS(86400L*1000000000L),
  WEEKS(7L*86400L*1000000000L), MONTHS(30L*86400L*1000000000L), YEARS(365L*86400L*1000000000L);
  private final long nanos;
  ChronoUnit(long n){nanos=n;}
  public Duration getDuration(){ return Duration.ofNanos(nanos); }
}
