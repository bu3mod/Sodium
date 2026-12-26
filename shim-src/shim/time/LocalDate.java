package shim.time;
import shim.time.chrono.ChronoLocalDate;
import java.util.Calendar;
public final class LocalDate implements ChronoLocalDate {
  private final int y,m,d;
  private LocalDate(int y,int m,int d){this.y=y;this.m=m;this.d=d;}
  public static LocalDate now(ZoneId z){Calendar c=Calendar.getInstance();return new LocalDate(c.get(Calendar.YEAR),c.get(Calendar.MONTH)+1,c.get(Calendar.DAY_OF_MONTH));}
  public static LocalDate of(int y,int m,int d){return new LocalDate(y,m,d);}
  public static LocalDate of(int y,Month m,int d){return new LocalDate(y,m.getValue(),d);}
  public static LocalDate parse(CharSequence s){String[] p=s.toString().split("-");return new LocalDate(Integer.parseInt(p[0]),Integer.parseInt(p[1]),Integer.parseInt(p[2]));}
  public int getYear(){return y;}
  public int getMonthValue(){return m;}
  public int getDayOfMonth(){return d;}
  public LocalDate withMonth(int mm){return new LocalDate(y,mm,d);}
  public boolean isBefore(ChronoLocalDate o){return toString().compareTo(o.toString())<0;}
  public ZonedDateTime atStartOfDay(ZoneId z){Calendar c=Calendar.getInstance();c.set(y,m-1,d,0,0,0);c.set(Calendar.MILLISECOND,0);return new ZonedDateTime(c.getTimeInMillis());}
  public String toString(){return String.format("%04d-%02d-%02d",y,m,d);}
}
