/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgw
 * 原始类名 : FileUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Environment;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.RawRes;
import android.support.v4.media.session.PlaybackStateCompat;
import android.text.TextUtils;
import java.io.BufferedWriter;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.Locale;

/* compiled from: FileUtils.java */
/* loaded from: classes3.dex */
public class FileUtils {
    public static final int BUFFER_SIZE = 1024;
    private static final String TAG = "FileUtils";
    public static final String cTb = "UTF-8";
    public static char cTc = '/';
    public static final int cgE = 1024;
    public static final int cgF = 1048576;
    public static final int cgG = 1073741824;

    public static void e(InputStream inputStream, OutputStream outputStream) throws IOException {
        if (inputStream == null || outputStream == null) {
            return;
        }
        byte[] bArr = new byte[1024];
        while (true) {
            int read = inputStream.read(bArr);
            if (read != -1) {
                outputStream.write(bArr, 0, read);
            } else {
                outputStream.flush();
                return;
            }
        }
    }

    public static void a(InputStream inputStream, File file) throws IOException {
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        e(inputStream, fileOutputStream);
        inputStream.close();
        fileOutputStream.close();
    }

    public static String E(InputStream inputStream) throws IOException {
        return d(inputStream, "UTF-8");
    }

    public static String d(InputStream inputStream, String str) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        e(inputStream, byteArrayOutputStream);
        String str2 = new String(byteArrayOutputStream.toByteArray(), str);
        inputStream.close();
        return str2;
    }

    public static String l(File file, String str) throws IOException {
        if (!file.isFile() || !file.exists()) {
            return null;
        }
        FileInputStream fileInputStream = new FileInputStream(file);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        e(fileInputStream, byteArrayOutputStream);
        String str2 = new String(byteArrayOutputStream.toByteArray(), str);
        fileInputStream.close();
        byteArrayOutputStream.close();
        return str2;
    }

    public static String V(File file) throws IOException {
        return l(file, "UTF-8");
    }

    public static String ig(String str) throws IOException {
        return l(new File(str), "UTF-8");
    }

    public static String X(Context context, String str) throws IOException {
        return E(context.getAssets().open(str));
    }

    public static String I(Context context, @RawRes int i) throws IOException {
        return E(context.getResources().openRawResource(i));
    }

    public static boolean W(File file) {
        return file != null && file.isDirectory();
    }

    public static boolean X(File file) {
        return file != null && file.exists() && file.isFile();
    }

    public static boolean ih(@Nullable String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        File file = new File(str);
        return file.exists() && file.isFile();
    }

    public static boolean Y(File file) {
        return file != null && file.exists();
    }

    public static boolean Z(File file) {
        if (W(file)) {
            return true;
        }
        return file.mkdirs();
    }

    public static void m(File file, String str) throws IOException {
        a(file, str, false);
    }

    public static void ad(@NonNull String str, String str2) throws IOException {
        a(new File(str), str2, false);
    }

    public static void e(String str, String str2, boolean z) throws IOException {
        a(new File(str), str2, z);
    }

    public static void a(File file, String str, boolean z) throws IOException {
        if (!file.exists()) {
            file.createNewFile();
        }
        BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file, z));
        bufferedWriter.write(str);
        bufferedWriter.close();
    }

    public static String ga(Context context) {
        return context.getApplicationContext().getFilesDir().getAbsolutePath();
    }

    public static String asm() {
        if (Environment.getExternalStorageState().equals("mounted")) {
            return Environment.getExternalStorageDirectory().toString();
        }
        return Environment.getDownloadCacheDirectory().toString();
    }

    public static boolean ii(String str) {
        return new File(str).exists();
    }

    @NonNull
    public static String e(String... strArr) {
        return k(strArr);
    }

    public static String k(String... strArr) {
        if (strArr == null || strArr.length == 0) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (String str : strArr) {
            if (ij(str)) {
                return "";
            }
            if (sb.length() > 0 && sb.charAt(sb.length() - 1) != cTc) {
                sb.append(cTc);
            }
            if (str.charAt(0) == cTc) {
                str = str.substring(1);
            }
            sb.append(str);
        }
        return sb.toString();
    }

    private static boolean ij(String str) {
        return str == null || str.isEmpty();
    }

    public static String ik(String str) {
        int lastIndexOf;
        return (str == null || str.length() <= 0 || (lastIndexOf = str.lastIndexOf(46)) <= -1 || lastIndexOf >= str.length() + (-1)) ? str : str.substring(lastIndexOf + 1);
    }

    public static String getName(String str) {
        return new File(str).getName();
    }

    public static boolean deleteFile(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        return deleteFile(new File(str));
    }

    public static boolean deleteFile(File file) {
        File[] listFiles;
        if (file.isDirectory() && (listFiles = file.listFiles()) != null) {
            for (File file2 : listFiles) {
                deleteFile(file2);
            }
        }
        if (file.exists()) {
            try {
                return file.delete();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0, types: [boolean] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v3, types: [java.io.Closeable] */
    public static String a(@Nullable Bitmap bitmap, @NonNull String str, @Nullable String str2, @Nullable Bitmap.CompressFormat compressFormat) {
        FileOutputStream fileOutputStream;
        if (bitmap == null || bitmap.isRecycled()) {
            return null;
        }
        if (TextUtils.isEmpty(str2)) {
            if (compressFormat == Bitmap.CompressFormat.PNG) {
                str2 = System.currentTimeMillis() + ".png";
            } else if (compressFormat == Bitmap.CompressFormat.WEBP) {
                str2 = System.currentTimeMillis() + ".webp";
            } else {
                str2 = System.currentTimeMillis() + ".jpg";
            }
        }
        if (compressFormat == null) {
            if (str2.endsWith(".png")) {
                compressFormat = Bitmap.CompressFormat.PNG;
            } else if (str2.endsWith(".webp")) {
                compressFormat = Bitmap.CompressFormat.WEBP;
            } else {
                compressFormat = Bitmap.CompressFormat.JPEG;
            }
        }
        File file = new File(str);
        ?? exists = file.exists();
        if (exists == 0) {
            file.mkdirs();
        }
        File file2 = new File(str, str2);
        try {
            try {
                fileOutputStream = new FileOutputStream(file2);
                try {
                    bitmap.compress(compressFormat, 100, fileOutputStream);
                    String absolutePath = file2.getAbsolutePath();
                    bgy.b(fileOutputStream);
                    return absolutePath;
                } catch (FileNotFoundException e) {
                    e = e;
                    bgl.e(TAG, "saveBitmap dirPath=" + str + ", name=" + str2, e);
                    bgy.b(fileOutputStream);
                    return null;
                }
            } catch (Throwable th) {
                th = th;
                bgy.b(exists);
                throw th;
            }
        } catch (FileNotFoundException e2) {
            e = e2;
            fileOutputStream = null;
        } catch (Throwable th2) {
            th = th2;
            exists = 0;
            bgy.b(exists);
            throw th;
        }
    }

    public static String a(@NonNull Bitmap bitmap, @NonNull String str) {
        File file = new File(str);
        return a(bitmap, file.getParent(), file.getName(), null);
    }

    public static String a(@NonNull Bitmap bitmap, @NonNull String str, @Nullable String str2) {
        return a(bitmap, str, str2, null);
    }

    public static String hv(String str) {
        int lastIndexOf;
        if (TextUtils.isEmpty(str) || str.length() <= 0 || (lastIndexOf = str.lastIndexOf(46)) <= -1 || lastIndexOf >= str.length() - 1) {
            return null;
        }
        return str.substring(lastIndexOf + 1);
    }

    public static String hw(String str) {
        int lastIndexOf;
        return (str == null || str.length() <= 0 || (lastIndexOf = str.lastIndexOf(46)) <= -1 || lastIndexOf >= str.length()) ? str : str.substring(0, lastIndexOf);
    }

    public static String il(String str) {
        String str2;
        try {
            str2 = URLEncoder.encode(new String(str.toString().getBytes("UTF-8")), "UTF-8");
        } catch (UnsupportedEncodingException e) {
            e.printStackTrace();
            str2 = "";
        }
        return str2.replace(ckn.ANY_NON_NULL_MARKER, "%20");
    }

    public static void Y(@NonNull Context context, @NonNull String str) {
        context.sendBroadcast(new Intent("android.intent.action.MEDIA_SCANNER_SCAN_FILE", Uri.parse("file://" + str)));
    }

    public static boolean gb(@NonNull Context context) {
        return "mounted".equals(Environment.getExternalStorageState());
    }

    public static File gc(@NonNull Context context) {
        return t(context, null);
    }

    public static File t(@NonNull Context context, String str) {
        File externalCacheDir = gb(context) ? context.getExternalCacheDir() : context.getCacheDir();
        if (TextUtils.isEmpty(str)) {
            return externalCacheDir;
        }
        File file = new File(externalCacheDir, str);
        if (!file.exists()) {
            file.mkdirs();
        }
        return file;
    }

    public static File Z(@NonNull Context context, String str) {
        File externalFilesDir;
        if (gb(context) && (externalFilesDir = context.getExternalFilesDir(str)) != null && (externalFilesDir.exists() || externalFilesDir.mkdirs())) {
            return externalFilesDir;
        }
        File file = new File(context.getFilesDir(), str);
        if (!file.exists()) {
            file.mkdirs();
        }
        return file;
    }

    public static String cC(long j) {
        if (j >= 1024) {
            return j < PlaybackStateCompat.ACTION_SET_CAPTIONING_ENABLED ? String.format(Locale.getDefault(), "%.1fKB", Float.valueOf(j / 1024.0f)) : j < 1073741824 ? String.format(Locale.getDefault(), "%.1fMB", Float.valueOf(j / 1048576.0f)) : String.format(Locale.getDefault(), "%.1fGB", Float.valueOf(j / 1.07374182E9f));
        }
        return j + "B";
    }

    public static String aa(@NonNull File file) {
        return cC(X(file) ? file.length() : 0L);
    }
}
