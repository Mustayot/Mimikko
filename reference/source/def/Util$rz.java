/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.rz
 * 原始类名 : Util
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/rz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.os.Build;
import android.os.Looper;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Queue;

/* compiled from: Util.java */
/* loaded from: classes.dex */
public final class Util {
    private static final int aJQ = 31;
    private static final int aJR = 17;
    private static final char[] aJS = "0123456789abcdef".toCharArray();
    private static final char[] aJT = new char[64];

    private static boolean dc(int i) {
        return i > 0 || i == Integer.MIN_VALUE;
    }

    public static int hashCode(int i, int i2) {
        return (i2 * 31) + i;
    }

    private rz() {
    }

    @NonNull
    public static String x(@NonNull byte[] bArr) {
        String a;
        synchronized (aJT) {
            a = a(bArr, aJT);
        }
        return a;
    }

    @NonNull
    private static String a(@NonNull byte[] bArr, @NonNull char[] cArr) {
        for (int i = 0; i < bArr.length; i++) {
            int i2 = bArr[i] & com.liulishuo.filedownloader.model.b.bAr;
            int i3 = i * 2;
            cArr[i3] = aJS[i2 >>> 4];
            cArr[i3 + 1] = aJS[i2 & 15];
        }
        return new String(cArr);
    }

    @Deprecated
    public static int p(@NonNull Bitmap bitmap) {
        return z(bitmap);
    }

    @TargetApi(19)
    public static int z(@NonNull Bitmap bitmap) {
        if (bitmap.isRecycled()) {
            throw new IllegalStateException("Cannot obtain size for recycled Bitmap: " + bitmap + "[" + bitmap.getWidth() + "x" + bitmap.getHeight() + "] " + bitmap.getConfig());
        }
        if (Build.VERSION.SDK_INT >= 19) {
            try {
                return bitmap.getAllocationByteCount();
            } catch (NullPointerException unused) {
            }
        }
        return bitmap.getHeight() * bitmap.getRowBytes();
    }

    public static int i(int i, int i2, @Nullable Bitmap.Config config) {
        return i * i2 * f(config);
    }

    private static int f(@Nullable Bitmap.Config config) {
        if (config == null) {
            config = Bitmap.Config.ARGB_8888;
        }
        switch (AnonymousClass1.aBD[config.ordinal()]) {
            case 1:
                return 1;
            case 2:
            case 3:
                return 2;
            case 4:
                return 8;
            default:
                return 4;
        }
    }

    /* compiled from: Util.java */
    /* renamed from: def.rz$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] aBD = new int[Bitmap.Config.values().length];

        static {
            try {
                aBD[Bitmap.Config.ALPHA_8.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                aBD[Bitmap.Config.RGB_565.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                aBD[Bitmap.Config.ARGB_4444.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                aBD[Bitmap.Config.RGBA_F16.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                aBD[Bitmap.Config.ARGB_8888.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    public static boolean ay(int i, int i2) {
        return dc(i) && dc(i2);
    }

    public static void BF() {
        if (!BH()) {
            throw new IllegalArgumentException("You must call this method on the main thread");
        }
    }

    public static void BG() {
        if (!BI()) {
            throw new IllegalArgumentException("You must call this method on a background thread");
        }
    }

    public static boolean BH() {
        return Looper.myLooper() == Looper.getMainLooper();
    }

    public static boolean BI() {
        return !BH();
    }

    @NonNull
    public static <T> Queue<T> dd(int i) {
        return new ArrayDeque(i);
    }

    @NonNull
    public static <T> List<T> d(@NonNull Collection<T> collection) {
        ArrayList arrayList = new ArrayList(collection.size());
        for (T t : collection) {
            if (t != null) {
                arrayList.add(t);
            }
        }
        return arrayList;
    }

    public static boolean f(@Nullable Object obj, @Nullable Object obj2) {
        if (obj == null) {
            return obj2 == null;
        }
        return obj.equals(obj2);
    }

    public static boolean g(@Nullable Object obj, @Nullable Object obj2) {
        if (obj == null) {
            return obj2 == null;
        }
        if (obj instanceof Model) {
            return ((ob) obj).N(obj2);
        }
        return obj.equals(obj2);
    }

    public static int hashCode(int i) {
        return hashCode(i, 17);
    }

    public static int hashCode(float f) {
        return j(f, 17);
    }

    public static int j(float f, int i) {
        return hashCode(Float.floatToIntBits(f), i);
    }

    public static int c(@Nullable Object obj, int i) {
        return hashCode(obj == null ? 0 : obj.hashCode(), i);
    }

    public static int f(boolean z, int i) {
        return hashCode(z ? 1 : 0, i);
    }

    public static int hashCode(boolean z) {
        return f(z, 17);
    }
}
