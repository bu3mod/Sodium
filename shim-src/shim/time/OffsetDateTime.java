package shim.time;
public final class OffsetDateTime {
  private final long milli;
  public OffsetDateTime(long m){milli=m;}
  public LocalDateTime toLocalDateTime(){return new LocalDateTime(milli);}
}
