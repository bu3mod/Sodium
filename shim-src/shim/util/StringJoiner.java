package shim.util;
public final class StringJoiner {
  private final CharSequence delim;
  private final StringBuilder sb=new StringBuilder();
  private boolean first=true;
  public StringJoiner(CharSequence d){delim=d;}
  public StringJoiner add(CharSequence s){if(!first)sb.append(delim);first=false;sb.append(s);return this;}
  public String toString(){return sb.toString();}
}
