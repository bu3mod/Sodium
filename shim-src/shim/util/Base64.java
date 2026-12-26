package shim.util;
public final class Base64 {
  public static final class Encoder {
    private boolean pad=true;
    public Encoder withoutPadding(){pad=false;return this;}
    public String encodeToString(byte[] b){
      int flags=android.util.Base64.URL_SAFE|android.util.Base64.NO_WRAP;
      if(!pad) flags|=android.util.Base64.NO_PADDING;
      return android.util.Base64.encodeToString(b,flags);
    }
    public byte[] encode(byte[] b){return encodeToString(b).getBytes();}
  }
  public static final class Decoder {
    public byte[] decode(String s){return android.util.Base64.decode(s,android.util.Base64.URL_SAFE);}
    public byte[] decode(byte[] b){return android.util.Base64.decode(b,android.util.Base64.URL_SAFE);}
  }
  public static Encoder getUrlEncoder(){return new Encoder();}
  public static Decoder getUrlDecoder(){return new Decoder();}
  public static Encoder getEncoder(){return new Encoder();}
  public static Decoder getDecoder(){return new Decoder();}
}
