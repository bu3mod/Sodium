package shim;
import java.io.*;
public class Shim {
    public static void fixEditableText(Object editText) {
        try {
            java.lang.reflect.Field f = android.widget.TextView.class.getDeclaredField("mText");
            f.setAccessible(true);
            Object t = f.get(editText);
            if (!(t instanceof android.text.Editable)) {
                t = new android.text.SpannableStringBuilder(t == null ? "" : (CharSequence) t);
                f.set(editText, t);
            }
            try {
                java.lang.reflect.Field ft = android.widget.TextView.class.getDeclaredField("mTransformed");
                ft.setAccessible(true);
                if (ft.get(editText) == null) ft.set(editText, t);
            } catch (Exception ignored) {}
        } catch (Exception e) {}
    }
    public static android.text.Editable getEditableText(Object editText) {
        try {
            java.lang.reflect.Field f = android.widget.TextView.class.getDeclaredField("mText");
            f.setAccessible(true);
            Object t = f.get(editText);
            if (t instanceof android.text.Editable) return (android.text.Editable) t;
            return new android.text.SpannableStringBuilder(t == null ? "" : (CharSequence) t);
        } catch (Exception e) {
            return new android.text.SpannableStringBuilder("");
        }
    }
    public static String getProcessName() {
        try {
            FileInputStream in = new FileInputStream("/proc/self/cmdline");
            byte[] buf = new byte[256];
            int n = in.read(buf);
            in.close();
            if (n > 0) {
                int end = 0;
                while (end < n && buf[end] != 0) end++;
                return new String(buf, 0, end, "UTF-8");
            }
        } catch (Exception e) {}
        return "org.chromium.chrome";
    }
 
    public static long getLongVersionCode(android.content.pm.PackageInfo pi) { return pi.versionCode; }
    public static java.io.File getDataDir(android.content.Context c) { return new java.io.File(c.getApplicationInfo().dataDir); }
    public static java.io.File getNoBackupFilesDir(android.content.Context c) { java.io.File f=new java.io.File(c.getApplicationInfo().dataDir,"no_backup"); f.mkdirs(); return f; }
    public static java.io.File getCodeCacheDir(android.content.Context c) { java.io.File f=new java.io.File(c.getCacheDir(),"code_cache"); f.mkdirs(); return f; }
    public static android.content.Context createDeviceProtectedStorageContext(android.content.Context c) { return c; }
    public static int checkSelfPermission(android.content.Context c,String p) { return c.getPackageManager().checkPermission(p,c.getPackageName()); }
    public static int getColor(android.content.Context c,int id) { return c.getResources().getColor(id); }
    public static android.content.res.ColorStateList getColorStateList(android.content.Context c,int id) { return c.getResources().getColorStateList(id); }
    public static android.graphics.drawable.Drawable getDrawable(android.content.Context c,int id) { try { return c.getResources().getDrawable(id); } catch (Exception e) { return new android.graphics.drawable.ColorDrawable(0); } }
    public static boolean is64Bit() { return false; }
    public static void log(String m){ android.util.Log.e("shimlog",m,new Throwable()); startWatchdog(); }
    private static boolean watchdogStarted;
    private static synchronized void startWatchdog(){
        if (watchdogStarted) return; watchdogStarted=true;
        new Thread(new Runnable(){ public void run(){
            try { Thread.sleep(3000); } catch (Exception e) {}
            java.util.Map<Thread,StackTraceElement[]> all = Thread.getAllStackTraces();
            for (java.util.Map.Entry<Thread,StackTraceElement[]> e : all.entrySet()) {
                android.util.Log.e("shimwatch","THREAD "+e.getKey().getName()+" "+e.getKey().getState(),null);
                StackTraceElement[] st=e.getValue();
                for (int i=0;i<st.length && i<12;i++) android.util.Log.e("shimwatch","  at "+st[i],null);
            }
        }}).start();
    }

    public static boolean displayIsWideColorGamut(Object d){ return false; }
    public static Object displayGetMode(Object d){ return null; }
    public static Object displayGetSupportedModes(Object d){ return null; }
    public static boolean displayIsHdr(Object d){ return false; }
    public static void logThrowable(Object t){ android.util.Log.e("shimcatch","caught",(Throwable)t); }
    public static void logInt(String m,int v){ android.util.Log.e("shimlog",m+"="+v); }
}
