package shim.time;
public final class ZoneOffset extends ZoneId {
  public static final ZoneOffset UTC = new ZoneOffset("Z");
  private ZoneOffset(String i){super(i);}
}
