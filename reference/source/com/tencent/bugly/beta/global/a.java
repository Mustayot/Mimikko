package com.tencent.bugly.beta.global;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PaintFlagsDrawFilter;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Parcelable;
import android.support.v4.media.session.PlaybackStateCompat;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.tencent.bugly.proguard.an;
import com.tencent.bugly.proguard.ap;
import com.tencent.bugly.proguard.p;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.Map;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class a {
    public static int a(Context context) {
        NetworkInfo activeNetworkInfo;
        TelephonyManager telephonyManager;
        try {
            activeNetworkInfo = ((ConnectivityManager) context.getSystemService("connectivity")).getActiveNetworkInfo();
        } catch (Exception e) {
            if (!an.a(e)) {
                e.printStackTrace();
            }
        }
        if (activeNetworkInfo == null) {
            return 0;
        }
        if (activeNetworkInfo.getType() == 1) {
            return 1;
        }
        if (activeNetworkInfo.getType() == 0 && (telephonyManager = (TelephonyManager) context.getSystemService("phone")) != null) {
            switch (telephonyManager.getNetworkType()) {
                case 1:
                case 2:
                case 4:
                case 7:
                case 11:
                    return 2;
                case 3:
                case 5:
                case 6:
                case 8:
                case 9:
                case 10:
                case 12:
                case 14:
                case 15:
                    return 3;
                case 13:
                    return 4;
                default:
                    return 0;
            }
        }
        return 0;
    }

    public static int a(Context context, float f) {
        return (int) ((f * context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    public static BitmapDrawable a(Bitmap bitmap, int i, int i2, float f) {
        int i3 = (int) (e.E.B.widthPixels * e.E.B.heightPixels * 0.8f);
        if (bitmap == null || i * i2 > i3) {
            return null;
        }
        Bitmap createBitmap = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint = new Paint();
        Rect rect = new Rect(0, 0, i, i2);
        RectF rectF = new RectF(rect);
        canvas.setDrawFilter(new PaintFlagsDrawFilter(0, 3));
        canvas.drawARGB(0, 0, 0, 0);
        paint.setColor(-16777216);
        canvas.drawRoundRect(rectF, f, f, paint);
        canvas.drawRect(0.0f, f, i, i2, paint);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
        canvas.drawBitmap(bitmap, new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()), rect, paint);
        return new BitmapDrawable(createBitmap);
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x0053 A[Catch: Exception -> 0x003a, TryCatch #0 {Exception -> 0x003a, blocks: (B:11:0x0014, B:15:0x001f, B:17:0x002e, B:20:0x004b, B:22:0x0053, B:24:0x005c, B:25:0x006d, B:29:0x009c, B:40:0x00da, B:42:0x00e2, B:44:0x00f2, B:48:0x00fe, B:51:0x00dd, B:55:0x00b6, B:57:0x00c1, B:59:0x0066, B:63:0x003f), top: B:9:0x0012 }] */
    /* JADX WARN: Removed duplicated region for block: B:44:0x00f2 A[Catch: Exception -> 0x003a, TryCatch #0 {Exception -> 0x003a, blocks: (B:11:0x0014, B:15:0x001f, B:17:0x002e, B:20:0x004b, B:22:0x0053, B:24:0x005c, B:25:0x006d, B:29:0x009c, B:40:0x00da, B:42:0x00e2, B:44:0x00f2, B:48:0x00fe, B:51:0x00dd, B:55:0x00b6, B:57:0x00c1, B:59:0x0066, B:63:0x003f), top: B:9:0x0012 }] */
    /* JADX WARN: Removed duplicated region for block: B:46:0x00fb  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x00ed  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static Bitmap a(Context context, int i, Object... objArr) {
        File file;
        int intValue;
        int i2;
        File file2;
        BitmapFactory.Options options;
        int min;
        int i3;
        if (objArr != null && objArr.length > 0) {
            int i4 = 1;
            if (i == 0 || i == 1) {
                try {
                    if (i == 0) {
                        if (TextUtils.isEmpty((String) objArr[0])) {
                            return null;
                        }
                        file = new File((String) objArr[0]);
                        if (!file.exists() || file.length() > PlaybackStateCompat.ACTION_SET_CAPTIONING_ENABLED) {
                            return null;
                        }
                    } else {
                        if (i == 1) {
                            intValue = ((Integer) objArr[0]).intValue();
                            file = null;
                            i2 = e.E.B.widthPixels;
                            if (i2 <= 0) {
                                options = new BitmapFactory.Options();
                                options.inJustDecodeBounds = true;
                                if (i == 0) {
                                    BitmapFactory.decodeFile(file.getPath(), options);
                                } else if (i == 1) {
                                    BitmapFactory.decodeResource(context.getResources(), intValue, options);
                                }
                                int i5 = (int) (i2 * (options.outHeight / options.outWidth));
                                int min2 = Math.min(i2, i5);
                                double d = options.outWidth;
                                double d2 = options.outHeight;
                                int i6 = i2 * i5;
                                if (i6 != -1) {
                                    Double.isNaN(d);
                                    Double.isNaN(d2);
                                    double d3 = i2;
                                    Double.isNaN(d3);
                                    double d4 = (d * d2) / d3;
                                    double d5 = i5;
                                    Double.isNaN(d5);
                                    i4 = (int) Math.ceil(Math.sqrt(d4 * d5));
                                }
                                if (min2 == -1) {
                                    min = 128;
                                    file2 = file;
                                } else {
                                    file2 = file;
                                    double d6 = min2;
                                    Double.isNaN(d);
                                    Double.isNaN(d6);
                                    double floor = Math.floor(d / d6);
                                    Double.isNaN(d2);
                                    Double.isNaN(d6);
                                    min = (int) Math.min(floor, Math.floor(d2 / d6));
                                }
                                if (i6 == -1 && min2 == -1) {
                                    min = 1;
                                } else if (min2 == -1) {
                                    min = i4;
                                }
                                if (min <= 8) {
                                    i3 = 1;
                                    while (i3 < min) {
                                        i3 <<= 1;
                                    }
                                } else {
                                    i3 = ((min + 7) / 8) * 8;
                                }
                                options.inSampleSize = i3;
                                options.inJustDecodeBounds = false;
                                options.inInputShareable = true;
                                options.inPurgeable = true;
                            } else {
                                file2 = file;
                                options = null;
                            }
                            if (i != 0) {
                                return BitmapFactory.decodeFile(file2.getPath(), options);
                            }
                            if (i == 1) {
                                return BitmapFactory.decodeResource(context.getResources(), intValue, options);
                            }
                            return null;
                        }
                        file = null;
                    }
                    intValue = 0;
                    i2 = e.E.B.widthPixels;
                    if (i2 <= 0) {
                    }
                    if (i != 0) {
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                    return null;
                }
            }
        }
        return null;
    }

    public static boolean a(Context context, File file, String str) {
        if (file != null) {
            try {
                if (file.exists() && file.getName().endsWith(".apk")) {
                    String a = ap.a(file, "MD5");
                    if (!TextUtils.isEmpty(str) && !TextUtils.equals(str.toUpperCase(), a)) {
                        an.a("md5 error [file md5: %s] [target md5: %s]", a, str);
                        return false;
                    }
                    Runtime.getRuntime().exec("chmod 777 " + file.getAbsolutePath());
                    Intent intent = new Intent("android.intent.action.VIEW");
                    if (Build.VERSION.SDK_INT >= 24) {
                        intent.addFlags(1);
                        if (Class.forName("android.support.v4.content.FileProvider") == null) {
                            an.e("can't find class android.support.v4.content.FileProvider", new Object[0]);
                            return false;
                        }
                        Uri uri = (Uri) ap.a("android.support.v4.content.FileProvider", "getUriForFile", null, new Class[]{Context.class, String.class, File.class}, new Object[]{context, com.tencent.bugly.crashreport.common.info.a.a(context).d + ".fileProvider", file});
                        if (uri == null) {
                            an.e("file location is " + file.toString(), new Object[0]);
                            an.e("install failed, contentUri is null!", new Object[0]);
                            return false;
                        }
                        an.c("contentUri is " + uri, new Object[0]);
                        intent.setDataAndType(uri, com.mimikko.mimikkoui.analytics.bugly.a.bRi);
                    } else {
                        intent.setDataAndType(Uri.fromFile(file), com.mimikko.mimikkoui.analytics.bugly.a.bRi);
                    }
                    intent.addFlags(CommonNetImpl.FLAG_AUTH);
                    context.startActivity(intent);
                    a("installApkMd5", a);
                    return true;
                }
            } catch (Exception e) {
                if (!an.b(e)) {
                    e.printStackTrace();
                }
            }
        }
        return false;
    }

    public static boolean a(File file, String str, String str2) {
        if (file != null) {
            try {
                if (file.exists()) {
                    String a = ap.a(file, str2);
                    if (!TextUtils.isEmpty(str) && TextUtils.equals(str.toUpperCase(), a)) {
                        return true;
                    }
                    an.a("checkFileUniqueId failed [file  uniqueId %s] [target uniqueId %s]", a, str);
                    return false;
                }
            } catch (Exception unused) {
                an.e("checkFileUniqueId exception", new Object[0]);
            }
        }
        return false;
    }

    /* JADX WARN: Removed duplicated region for block: B:37:0x0061 A[Catch: IOException -> 0x005d, TRY_LEAVE, TryCatch #8 {IOException -> 0x005d, blocks: (B:44:0x0059, B:37:0x0061), top: B:43:0x0059 }] */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0059 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static boolean a(File file, File file2) {
        FileOutputStream fileOutputStream;
        boolean z = false;
        if (file != null) {
            FileInputStream fileInputStream = null;
            try {
                try {
                } catch (IOException e) {
                    e.printStackTrace();
                }
            } catch (Exception e2) {
                e = e2;
                fileOutputStream = null;
            } catch (Throwable th) {
                th = th;
                fileOutputStream = null;
            }
            if (file.exists() && !file.isDirectory()) {
                FileInputStream fileInputStream2 = new FileInputStream(file);
                try {
                    fileOutputStream = new FileOutputStream(file2, false);
                } catch (Exception e3) {
                    e = e3;
                    fileOutputStream = null;
                } catch (Throwable th2) {
                    th = th2;
                    fileOutputStream = null;
                }
                try {
                    byte[] bArr = new byte[1048576];
                    while (true) {
                        int read = fileInputStream2.read(bArr);
                        if (read <= 0) {
                            break;
                        }
                        fileOutputStream.write(bArr, 0, read);
                    }
                    z = true;
                    fileInputStream2.close();
                    fileOutputStream.close();
                } catch (Exception e4) {
                    e = e4;
                    fileInputStream = fileInputStream2;
                    try {
                        e.printStackTrace();
                        if (fileInputStream != null) {
                            fileInputStream.close();
                        }
                        if (fileOutputStream != null) {
                            fileOutputStream.close();
                        }
                        return z;
                    } catch (Throwable th3) {
                        th = th3;
                        if (fileInputStream != null) {
                            try {
                                fileInputStream.close();
                            } catch (IOException e5) {
                                e5.printStackTrace();
                                throw th;
                            }
                        }
                        if (fileOutputStream != null) {
                            fileOutputStream.close();
                        }
                        throw th;
                    }
                } catch (Throwable th4) {
                    th = th4;
                    fileInputStream = fileInputStream2;
                    if (fileInputStream != null) {
                    }
                    if (fileOutputStream != null) {
                    }
                    throw th;
                }
                return z;
            }
        }
        return false;
    }

    public static Bitmap a(Drawable drawable) {
        Bitmap createBitmap;
        if (drawable instanceof BitmapDrawable) {
            BitmapDrawable bitmapDrawable = (BitmapDrawable) drawable;
            if (bitmapDrawable.getBitmap() != null) {
                return bitmapDrawable.getBitmap();
            }
        }
        if (drawable.getIntrinsicWidth() <= 0 || drawable.getIntrinsicHeight() <= 0) {
            createBitmap = Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
        } else {
            createBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
        }
        Canvas canvas = new Canvas(createBitmap);
        drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        drawable.draw(canvas);
        return createBitmap;
    }

    public static void a(File file) {
        File[] listFiles;
        if (file == null || !file.exists() || !file.isDirectory() || (listFiles = file.listFiles()) == null || listFiles.length <= 0) {
            return;
        }
        for (File file2 : listFiles) {
            if (!file2.delete()) {
                an.e("cannot delete file:%s", file2.getAbsolutePath());
            }
        }
    }

    public static synchronized <T extends Parcelable> boolean a(String str, T t) {
        synchronized (a.class) {
            boolean z = false;
            if (t == null) {
                return false;
            }
            byte[] a = ap.a(t);
            if (a != null) {
                if (p.a.a(1002, str, a)) {
                    z = true;
                }
            }
            return z;
        }
    }

    public static synchronized <T extends Parcelable> T a(String str, Parcelable.Creator<T> creator) {
        synchronized (a.class) {
            Map<String, byte[]> c = p.a.c();
            if (c == null) {
                return null;
            }
            byte[] bArr = c.get(str);
            if (bArr != null && bArr.length > 0) {
                return (T) ap.a(bArr, creator);
            }
            return null;
        }
    }

    public static synchronized boolean a(String str) {
        boolean c;
        synchronized (a.class) {
            c = p.a.c(str);
        }
        return c;
    }

    public static String b(String str) {
        return new com.tencent.bugly.beta.utils.c(str).a();
    }

    public static void a(String str, String str2) {
        if (e.E.A != null) {
            e.E.A.edit().putString(str, str2).apply();
        }
    }

    public static void a(String str, boolean z) {
        if (e.E.A != null) {
            e.E.A.edit().putBoolean(str, z).apply();
        }
    }

    public static String b(String str, String str2) {
        return e.E.A != null ? e.E.A.getString(str, str2) : str2;
    }

    public static boolean b(String str, boolean z) {
        return e.E.A != null ? e.E.A.getBoolean(str, z) : z;
    }

    public static String a(Context context, String str) {
        Object obj;
        try {
            ApplicationInfo applicationInfo = context.getPackageManager().getApplicationInfo(context.getPackageName(), 128);
            if (applicationInfo != null && applicationInfo.metaData != null && (obj = applicationInfo.metaData.get(str)) != null) {
                return String.valueOf(obj);
            }
            return null;
        } catch (Exception e) {
            an.c(a.class, "getManifestMetaDataValue exception:" + e.getMessage(), new Object[0]);
            return null;
        }
    }
}
