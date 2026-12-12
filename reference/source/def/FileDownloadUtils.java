/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.apf
 * 原始类名 : FileDownloadUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/apf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.ActivityManager;
import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.os.Environment;
import android.os.PowerManager;
import android.os.Process;
import android.os.StatFs;
import android.text.TextUtils;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import java.io.File;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* compiled from: FileDownloadUtils.java */
/* loaded from: classes3.dex */
public class FileDownloadUtils {
    private static int bBR = 65536;
    private static long bBS = 2000;
    private static String bBT = null;
    private static Boolean bBU = null;
    private static final String bBV = "filedownloader";
    private static final String bBW = ".old_file_converted";
    private static Boolean bBX = null;
    private static final Pattern bBY = Pattern.compile("attachment;\\s*filename\\*\\s*=\\s*\"*([^\"]*)'\\S*'([^\"]*)\"*");
    private static final Pattern bBZ = Pattern.compile("attachment;\\s*filename\\s*=\\s*\"*([^\"\\n]*)\"*");
    private static final String bCa = "FileDownloader";

    public static boolean dM(String str) {
        return true;
    }

    public static void iU(int i) throws IllegalAccessException {
        if (bH(apb.getAppContext())) {
            bBR = i;
            return;
        }
        throw new IllegalAccessException("This value is used in the :filedownloader process, so set this value in your process is without effect. You can add 'process.non-separate=true' in 'filedownloader.properties' to share the main process to FileDownloadService. Or you can configure this value in 'filedownloader.properties' by 'download.min-progress-step'.");
    }

    public static void bT(long j) throws IllegalAccessException {
        if (bH(apb.getAppContext())) {
            bBS = j;
            return;
        }
        throw new IllegalAccessException("This value is used in the :filedownloader process, so set this value in your process is without effect. You can add 'process.non-separate=true' in 'filedownloader.properties' to share the main process to FileDownloadService. Or you can configure this value in 'filedownloader.properties' by 'download.min-progress-time'.");
    }

    public static int VC() {
        return bBR;
    }

    public static long VD() {
        return bBS;
    }

    public static String VE() {
        if (!TextUtils.isEmpty(bBT)) {
            return bBT;
        }
        if (apb.getAppContext().getExternalCacheDir() == null) {
            return Environment.getDownloadCacheDirectory().getAbsolutePath();
        }
        return apb.getAppContext().getExternalCacheDir().getAbsolutePath();
    }

    public static String dN(String str) {
        return L(VE(), dO(str));
    }

    public static String dO(String str) {
        return dR(str);
    }

    public static String L(String str, String str2) {
        if (str2 == null) {
            throw new IllegalStateException("can't generate real path, the file name is null");
        }
        if (str != null) {
            return h("%s%s%s", str, File.separator, str2);
        }
        throw new IllegalStateException("can't generate real path, the directory is null");
    }

    public static void dP(String str) {
        bBT = str;
    }

    public static String dQ(String str) {
        return h("%s.temp", str);
    }

    public static int M(String str, String str2) {
        return aof.TO().TP().b(str, str2, false);
    }

    public static int b(String str, String str2, boolean z) {
        return aof.TO().TP().b(str, str2, z);
    }

    public static String dR(String str) {
        try {
            byte[] digest = MessageDigest.getInstance("MD5").digest(str.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder(digest.length * 2);
            for (byte b : digest) {
                int i = b & com.liulishuo.filedownloader.model.b.bAr;
                if (i < 16) {
                    sb.append("0");
                }
                sb.append(Integer.toHexString(i));
            }
            return sb.toString();
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException("Huh, UTF-8 should be supported?", e);
        } catch (NoSuchAlgorithmException e2) {
            throw new RuntimeException("Huh, MD5 should be supported?", e2);
        }
    }

    public static String VF() {
        return cs(true);
    }

    public static String cs(boolean z) {
        return a(new Throwable().getStackTrace(), z);
    }

    public static String a(StackTraceElement[] stackTraceElementArr, boolean z) {
        if (stackTraceElementArr == null || stackTraceElementArr.length < 4) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 3; i < stackTraceElementArr.length; i++) {
            if (stackTraceElementArr[i].getClassName().contains(amn.APPLICATION_ID)) {
                sb.append("[");
                sb.append(stackTraceElementArr[i].getClassName().substring(amn.APPLICATION_ID.length()));
                sb.append(":");
                sb.append(stackTraceElementArr[i].getMethodName());
                if (z) {
                    sb.append("(");
                    sb.append(stackTraceElementArr[i].getLineNumber());
                    sb.append(")]");
                } else {
                    sb.append("]");
                }
            }
        }
        return sb.toString();
    }

    public static boolean bH(Context context) {
        if (bBU != null) {
            return bBU.booleanValue();
        }
        boolean z = false;
        if (!apd.Vw().bBA) {
            int myPid = Process.myPid();
            ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
            if (activityManager == null) {
                apc.d(apf.class, "fail to get the activity manager!", new Object[0]);
                return false;
            }
            List<ActivityManager.RunningAppProcessInfo> runningAppProcesses = activityManager.getRunningAppProcesses();
            if (runningAppProcesses == null || runningAppProcesses.isEmpty()) {
                apc.d(apf.class, "The running app process info list from ActivityManager is null or empty, maybe current App is not running.", new Object[0]);
                return false;
            }
            Iterator<ActivityManager.RunningAppProcessInfo> it = runningAppProcesses.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                ActivityManager.RunningAppProcessInfo next = it.next();
                if (next.pid == myPid) {
                    z = next.processName.endsWith(":filedownloader");
                    break;
                }
            }
        } else {
            z = true;
        }
        bBU = Boolean.valueOf(z);
        return bBU.booleanValue();
    }

    public static String[] dS(String str) {
        String[] split = str.split("\n");
        String[] strArr = new String[split.length * 2];
        for (int i = 0; i < split.length; i++) {
            String[] split2 = split[i].split(": ");
            int i2 = i * 2;
            strArr[i2] = split2[0];
            strArr[i2 + 1] = split2[1];
        }
        return strArr;
    }

    public static long dT(String str) {
        StatFs statFs = new StatFs(str);
        if (Build.VERSION.SDK_INT >= 18) {
            return statFs.getAvailableBytes();
        }
        return statFs.getAvailableBlocks() * statFs.getBlockSize();
    }

    public static String h(String str, Object... objArr) {
        return String.format(Locale.ENGLISH, str, objArr);
    }

    public static void bI(Context context) {
        File bK = bK(context);
        try {
            bK.getParentFile().mkdirs();
            bK.createNewFile();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static boolean bJ(Context context) {
        if (bBX == null) {
            bBX = Boolean.valueOf(bK(context).exists());
        }
        return bBX.booleanValue();
    }

    public static File bK(Context context) {
        return new File(context.getFilesDir().getAbsolutePath() + File.separator + "filedownloader", bBW);
    }

    public static long dU(String str) {
        if (str == null) {
            return -1L;
        }
        String[] split = str.split(atp.bKk);
        if (split.length >= 2) {
            try {
                return Long.parseLong(split[1]);
            } catch (NumberFormatException unused) {
                apc.d(apf.class, "parse instance length failed with %s", str);
            }
        }
        return -1L;
    }

    public static String dV(String str) {
        Matcher matcher;
        if (str == null) {
            return null;
        }
        try {
            matcher = bBY.matcher(str);
        } catch (UnsupportedEncodingException | IllegalStateException unused) {
        }
        if (matcher.find()) {
            return URLDecoder.decode(matcher.group(2), matcher.group(1));
        }
        Matcher matcher2 = bBZ.matcher(str);
        if (matcher2.find()) {
            return matcher2.group(1);
        }
        return null;
    }

    public static String a(String str, boolean z, String str2) {
        if (str == null) {
            return null;
        }
        if (!z) {
            return str;
        }
        if (str2 == null) {
            return null;
        }
        return L(str, str2);
    }

    public static String dW(String str) {
        int length = str.length();
        int i = (File.separatorChar == '\\' && length > 2 && str.charAt(1) == ':') ? 2 : 0;
        int lastIndexOf = str.lastIndexOf(File.separatorChar);
        int i2 = (lastIndexOf != -1 || i <= 0) ? lastIndexOf : 2;
        if (i2 == -1 || str.charAt(length - 1) == File.separatorChar) {
            return null;
        }
        if (str.indexOf(File.separatorChar) == i2 && str.charAt(i) == File.separatorChar) {
            return str.substring(0, i2 + 1);
        }
        return str.substring(0, i2);
    }

    public static String dX(String str) {
        return "FileDownloader-" + str;
    }

    public static boolean VG() {
        ConnectivityManager connectivityManager = (ConnectivityManager) apb.getAppContext().getSystemService("connectivity");
        if (connectivityManager == null) {
            apc.d(apf.class, "failed to get connectivity manager!", new Object[0]);
            return true;
        }
        NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
        return activeNetworkInfo == null || activeNetworkInfo.getType() != 1;
    }

    public static boolean dY(String str) {
        return apb.getAppContext().checkCallingOrSelfPermission(str) == 0;
    }

    public static long dZ(String str) {
        if (str == null) {
            return -1L;
        }
        try {
            return Long.parseLong(str);
        } catch (NumberFormatException unused) {
            return -1L;
        }
    }

    public static String a(int i, anv anvVar) {
        if (anvVar == null) {
            throw new RuntimeException("connection is null when findEtag");
        }
        String responseHeaderField = anvVar.getResponseHeaderField("Etag");
        if (apc.bBo) {
            apc.c(apf.class, "etag find %s for task(%d)", responseHeaderField, Integer.valueOf(i));
        }
        return responseHeaderField;
    }

    public static boolean b(int i, anv anvVar) {
        if (i == 206 || i == 1) {
            return true;
        }
        return "bytes".equals(anvVar.getResponseHeaderField("Accept-Ranges"));
    }

    public static long f(anv anvVar) {
        long g = g(anvVar);
        if (g < 0) {
            apc.d(apf.class, "don't get instance length fromContent-Range header", new Object[0]);
            g = -1;
        }
        if (g == 0 && apd.Vw().bBE) {
            return -1L;
        }
        return g;
    }

    public static long g(anv anvVar) {
        return dU(h(anvVar));
    }

    private static String h(anv anvVar) {
        return anvVar.getResponseHeaderField("Content-Range");
    }

    public static long c(int i, anv anvVar) {
        long dZ = dZ(anvVar.getResponseHeaderField("Content-Length"));
        String responseHeaderField = anvVar.getResponseHeaderField("Transfer-Encoding");
        if (dZ >= 0) {
            return dZ;
        }
        if (responseHeaderField != null && responseHeaderField.equals("chunked")) {
            return -1L;
        }
        if (apd.Vw().bBz) {
            if (!apc.bBo) {
                return -1L;
            }
            apc.c(apf.class, "%d response header is not legal but HTTP lenient is true, so handle as the case of transfer encoding chunk", Integer.valueOf(i));
            return -1L;
        }
        throw new FileDownloadGiveUpRetryException("can't know the size of the download file, and its Transfer-Encoding is not Chunked either.\nyou can ignore such exception by add http.lenient=true to the filedownloader.properties");
    }

    public static long i(anv anvVar) {
        long ea = ea(h(anvVar));
        if (ea < 0) {
            return -1L;
        }
        return ea;
    }

    public static long ea(String str) {
        if (str == null || str.length() == 0) {
            return -1L;
        }
        try {
            Matcher matcher = Pattern.compile("bytes (\\d+)-(\\d+)/\\d+").matcher(str);
            if (matcher.find()) {
                return (Long.parseLong(matcher.group(2)) - Long.parseLong(matcher.group(1))) + 1;
            }
        } catch (Exception e) {
            apc.a(apf.class, e, "parse content length from content range error", new Object[0]);
        }
        return -1L;
    }

    public static String a(anv anvVar, String str) throws FileDownloadSecurityException {
        String dV = dV(anvVar.getResponseHeaderField(HttpHeaders.CONTENT_DISPOSITION));
        if (TextUtils.isEmpty(dV)) {
            return dO(str);
        }
        if (dV.contains("../")) {
            throw new FileDownloadSecurityException(h("The filename [%s] from the response is not allowable, because it contains '../', which can raise the directory traversal vulnerability", dV));
        }
        return dV;
    }

    public static aow eb(String str) throws IOException {
        if (TextUtils.isEmpty(str)) {
            throw new RuntimeException("found invalid internal destination path, empty");
        }
        if (!dM(str)) {
            throw new RuntimeException(h("found invalid internal destination filename %s", str));
        }
        File file = new File(str);
        if (file.exists() && file.isDirectory()) {
            throw new RuntimeException(h("found invalid internal destination path[%s], & path is directory[%B]", str, Boolean.valueOf(file.isDirectory())));
        }
        if (!file.exists() && !file.createNewFile()) {
            throw new IOException(h("create new file error  %s", file.getAbsolutePath()));
        }
        return aof.TO().L(file);
    }

    public static boolean b(int i, FileDownloadModel fileDownloadModel) {
        return a(i, fileDownloadModel, (Boolean) null);
    }

    public static boolean a(int i, FileDownloadModel fileDownloadModel, Boolean bool) {
        if (fileDownloadModel == null) {
            if (apc.bBo) {
                apc.c(apf.class, "can't continue %d model == null", Integer.valueOf(i));
            }
            return false;
        }
        if (fileDownloadModel.Ug() == null) {
            if (apc.bBo) {
                apc.c(apf.class, "can't continue %d temp path == null", Integer.valueOf(i));
            }
            return false;
        }
        return a(i, fileDownloadModel, fileDownloadModel.Ug(), bool);
    }

    public static boolean a(int i, FileDownloadModel fileDownloadModel, String str, Boolean bool) {
        if (str == null) {
            if (!apc.bBo) {
                return false;
            }
            apc.c(apf.class, "can't continue %d path = null", Integer.valueOf(i));
            return false;
        }
        File file = new File(str);
        boolean exists = file.exists();
        boolean isDirectory = file.isDirectory();
        if (!exists || isDirectory) {
            if (!apc.bBo) {
                return false;
            }
            apc.c(apf.class, "can't continue %d file not suit, exists[%B], directory[%B]", Integer.valueOf(i), Boolean.valueOf(exists), Boolean.valueOf(isDirectory));
            return false;
        }
        long length = file.length();
        long UK = fileDownloadModel.UK();
        if (fileDownloadModel.UM() <= 1 && UK == 0) {
            if (!apc.bBo) {
                return false;
            }
            apc.c(apf.class, "can't continue %d the downloaded-record is zero.", Integer.valueOf(i));
            return false;
        }
        long total = fileDownloadModel.getTotal();
        if (length < UK || (total != -1 && (length > total || UK >= total))) {
            if (!apc.bBo) {
                return false;
            }
            apc.c(apf.class, "can't continue %d dirty data fileLength[%d] sofar[%d] total[%d]", Integer.valueOf(i), Long.valueOf(length), Long.valueOf(UK), Long.valueOf(total));
            return false;
        }
        if (bool == null || bool.booleanValue() || total != length) {
            return true;
        }
        if (!apc.bBo) {
            return false;
        }
        apc.c(apf.class, "can't continue %d, because of the output stream doesn't support seek, but the task has already pre-allocated, so we only can download it from the very beginning.", Integer.valueOf(i));
        return false;
    }

    public static void N(String str, String str2) {
        ec(str2);
        ed(str);
    }

    public static void ec(String str) {
        if (str != null) {
            File file = new File(str);
            if (file.exists()) {
                file.delete();
            }
        }
    }

    public static void ed(String str) {
        if (str != null) {
            File file = new File(str);
            if (file.exists()) {
                file.delete();
            }
        }
    }

    public static boolean r(long j, long j2) {
        return j > ((long) VC()) && j2 > VD();
    }

    public static String VH() {
        return h("FileDownloader/%s", amn.VERSION_NAME);
    }

    private static boolean bL(Context context) {
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses;
        PowerManager powerManager;
        ActivityManager activityManager = (ActivityManager) context.getApplicationContext().getSystemService("activity");
        if (activityManager == null || (runningAppProcesses = activityManager.getRunningAppProcesses()) == null || (powerManager = (PowerManager) context.getSystemService("power")) == null) {
            return false;
        }
        if (Build.VERSION.SDK_INT > 19) {
            if (!powerManager.isInteractive()) {
                return false;
            }
        } else if (!powerManager.isScreenOn()) {
            return false;
        }
        String packageName = context.getApplicationContext().getPackageName();
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
            if (runningAppProcessInfo.processName.equals(packageName) && runningAppProcessInfo.importance == 100) {
                return true;
            }
        }
        return false;
    }

    public static boolean bM(Context context) {
        return Build.VERSION.SDK_INT >= 26 && !bL(context);
    }
}
