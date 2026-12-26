package shim.time.format;
import shim.time.temporal.TemporalAccessor;
import java.util.Locale;
public final class DateTimeFormatter {
  public static final DateTimeFormatter ISO_LOCAL_DATE = new DateTimeFormatter();
  public static DateTimeFormatter ofPattern(String p, Locale l){return new DateTimeFormatter();}
  public String format(TemporalAccessor t){return t==null?"":t.toString();}
}
