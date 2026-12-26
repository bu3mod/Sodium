package android.content;
import android.content.pm.*;
import android.content.res.*;
import java.io.File;
public abstract class Context {
    public abstract Resources getResources();
    public abstract ApplicationInfo getApplicationInfo();
    public abstract File getFilesDir();
    public abstract File getCacheDir();
    public abstract PackageManager getPackageManager();
    public abstract String getPackageName();
    public abstract int checkPermission(String p,int pid,int uid);
}
