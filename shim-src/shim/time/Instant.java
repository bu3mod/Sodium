package shim.time;
public final class Instant {
  private final long milli;
  public Instant(long m){milli=m;}
  public long toEpochMilli(){return milli;}
  public OffsetDateTime atOffset(ZoneOffset o){return new OffsetDateTime(milli);}
}
