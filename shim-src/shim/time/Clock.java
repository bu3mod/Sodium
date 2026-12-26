package shim.time;
public abstract class Clock {
  public static Clock systemUTC(){return new Clock(){public long millis(){return System.currentTimeMillis();}};}
  public abstract long millis();
}
