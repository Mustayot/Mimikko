/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ni
 * 原始类名 : MemorySizeCalculator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ni.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.TargetApi;
import android.app.ActivityManager;
import android.content.Context;
import android.os.Build;
import android.support.annotation.VisibleForTesting;
import android.text.format.Formatter;
import android.util.DisplayMetrics;
import android.util.Log;

/* compiled from: MemorySizeCalculator.java */
/* loaded from: classes.dex */
public final class MemorySizeCalculator {
    private static final String TAG = "MemorySizeCalculator";

    @VisibleForTesting
    static final int aBZ = 4;
    private static final int aCa = 2;
    private final int aCb;
    private final int aCc;
    private final int aCd;
    private final Context context;

    /* compiled from: MemorySizeCalculator.java */
    interface DefaultTaskExecutor {
        int yy();

        int yz();
    }

    ni(a aVar) {
        int i;
        this.context = aVar.context;
        if (a(aVar.aCj)) {
            i = aVar.aCp / 2;
        } else {
            i = aVar.aCp;
        }
        this.aCd = i;
        int a2 = a(aVar.aCj, aVar.aCn, aVar.aCo);
        float yy = aVar.aCk.yy() * aVar.aCk.yz() * 4;
        int round = Math.round(aVar.aCm * yy);
        int round2 = Math.round(yy * aVar.aCl);
        int i2 = a2 - this.aCd;
        int i3 = round2 + round;
        if (i3 <= i2) {
            this.aCc = round2;
            this.aCb = round;
        } else {
            float f = i2 / (aVar.aCm + aVar.aCl);
            this.aCc = Math.round(aVar.aCl * f);
            this.aCb = Math.round(f * aVar.aCm);
        }
        if (Log.isLoggable(TAG, 3)) {
            StringBuilder sb = new StringBuilder();
            sb.append("Calculation complete, Calculated memory cache size: ");
            sb.append(cA(this.aCc));
            sb.append(", pool size: ");
            sb.append(cA(this.aCb));
            sb.append(", byte array size: ");
            sb.append(cA(this.aCd));
            sb.append(", memory class limited? ");
            sb.append(i3 > a2);
            sb.append(", max size: ");
            sb.append(cA(a2));
            sb.append(", memoryClass: ");
            sb.append(aVar.aCj.getMemoryClass());
            sb.append(", isLowMemoryDevice: ");
            sb.append(a(aVar.aCj));
            Log.d(TAG, sb.toString());
        }
    }

    public int yu() {
        return this.aCc;
    }

    public int yv() {
        return this.aCb;
    }

    public int yw() {
        return this.aCd;
    }

    private static int a(ActivityManager activityManager, float f, float f2) {
        float memoryClass = activityManager.getMemoryClass() * 1024 * 1024;
        if (a(activityManager)) {
            f = f2;
        }
        return Math.round(memoryClass * f);
    }

    private String cA(int i) {
        return Formatter.formatFileSize(this.context, i);
    }

    @TargetApi(19)
    static boolean a(ActivityManager activityManager) {
        if (Build.VERSION.SDK_INT >= 19) {
            return activityManager.isLowRamDevice();
        }
        return true;
    }

    /* compiled from: MemorySizeCalculator.java */
    public static final class R {

        @VisibleForTesting
        static final int aCe = 2;
        static final int aCf;
        static final float aCg = 0.4f;
        static final float aCh = 0.33f;
        static final int aCi = 4194304;
        ActivityManager aCj;
        c aCk;
        float aCm;
        final Context context;
        float aCl = 2.0f;
        float aCn = 0.4f;
        float aCo = aCh;
        int aCp = 4194304;

        static {
            aCf = Build.VERSION.SDK_INT < 26 ? 4 : 1;
        }

        public a(Context context) {
            this.aCm = aCf;
            this.context = context;
            this.aCj = (ActivityManager) context.getSystemService("activity");
            this.aCk = new ArchTaskExecutor(context.getResources().getDisplayMetrics());
            if (Build.VERSION.SDK_INT < 26 || !ni.a(this.aCj)) {
                return;
            }
            this.aCm = 0.0f;
        }

        public a ad(float f) {
            rx.b(f >= 0.0f, "Memory cache screens must be greater than or equal to 0");
            this.aCl = f;
            return this;
        }

        public a ae(float f) {
            rx.b(f >= 0.0f, "Bitmap pool screens must be greater than or equal to 0");
            this.aCm = f;
            return this;
        }

        public a af(float f) {
            rx.b(f >= 0.0f && f <= 1.0f, "Size multiplier must be between 0 and 1");
            this.aCn = f;
            return this;
        }

        public a ag(float f) {
            rx.b(f >= 0.0f && f <= 1.0f, "Low memory max size multiplier must be between 0 and 1");
            this.aCo = f;
            return this;
        }

        public a cB(int i) {
            this.aCp = i;
            return this;
        }

        @VisibleForTesting
        a b(ActivityManager activityManager) {
            this.aCj = activityManager;
            return this;
        }

        @VisibleForTesting
        a a(c cVar) {
            this.aCk = cVar;
            return this;
        }

        public ni yx() {
            return new MemorySizeCalculator(this);
        }
    }

    /* compiled from: MemorySizeCalculator.java */
    private static final class ArchTaskExecutor implements DefaultTaskExecutor {
        private final DisplayMetrics aCq;

        b(DisplayMetrics displayMetrics) {
            this.aCq = displayMetrics;
        }

        @Override // def.ni.c
        public int yy() {
            return this.aCq.widthPixels;
        }

        @Override // def.ni.c
        public int yz() {
            return this.aCq.heightPixels;
        }
    }
}
