package shim.time;
public class ZoneId {
  protected final String id;
  protected ZoneId(String i){id=i;}
  public static ZoneId systemDefault(){return new ZoneId(java.util.TimeZone.getDefault().getID());}
  public static ZoneId of(String i){return new ZoneId(i);}
  public String toString(){return id;}
}
