/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhr
 * 原始类名 : TimeRecorder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bhr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.SystemClock;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.util.concurrent.ConcurrentHashMap;

/* compiled from: TimeRecorder.java */
/* loaded from: classes.dex */
public class TimeRecorder {
    private static final String TAG = "TimeRecorder";
    private static boolean aci = bgl.aB("TimeRecorder");
    private static long cQW = 0;
    public static final String cTJ = "TimeRecorder";
    private static ConcurrentHashMap<String, Long> cTK;
    private static ConcurrentHashMap<String, a> cTL;

    public static void setDebug(boolean z) {
        aci = z;
    }

    private static void G(@NonNull String str) {
        bgl.d("TimeRecorder", str);
    }

    public static void iu(@NonNull String str) {
        if (aci) {
            auk();
            a aVar = cTL.get(str);
            if (aVar == null) {
                aVar = new R();
                cTL.put(str, aVar);
                aVar.cTM = 0L;
                aVar.count = 0;
            }
            aVar.nanoTime = System.nanoTime();
        }
    }

    public static void iv(@NonNull String str) {
        if (aci) {
            auk();
            a aVar = cTL.get(str);
            if (aVar == null || aVar.nanoTime == 0) {
                return;
            }
            aVar.cTM += System.nanoTime() - aVar.nanoTime;
            aVar.nanoTime = 0L;
            aVar.count++;
        }
    }

    public static void iw(@NonNull String str) {
        ae(str, null);
    }

    public static void ae(@NonNull String str, @Nullable String str2) {
        if (aci) {
            auk();
            a aVar = cTL.get(str);
            if (aVar == null || aVar.count <= 0) {
                return;
            }
            StringBuilder sb = new StringBuilder();
            sb.append(str);
            sb.append(" ");
            if (str2 == null) {
                str2 = "";
            }
            sb.append(str2);
            sb.append(" time spent=");
            sb.append(cF(aVar.cTM));
            sb.append(", count=");
            sb.append(aVar.count);
            sb.append(", per time spent=");
            sb.append(cF(aVar.cTM / aVar.count));
            sb.append("ms");
            G(sb.toString());
            cTL.remove(str);
        }
    }

    public static long cF(long j) {
        return j / 1000000;
    }

    public static void begin() {
        if (aci) {
            cQW = currentTimeMillis();
        }
    }

    public static long aui() {
        if (aci) {
            return currentTimeMillis() - cQW;
        }
        return 0L;
    }

    public static void ix(@NonNull String str) {
        if (aci) {
            auj();
            cTK.put(str, Long.valueOf(currentTimeMillis()));
        }
    }

    public static void end(@NonNull String str) {
        af(str, null);
    }

    public static void af(@NonNull String str, @Nullable String str2) {
        if (aci) {
            auj();
            Long l = cTK.get(str);
            if (l == null) {
                return;
            }
            StringBuilder sb = new StringBuilder();
            sb.append(str);
            sb.append(" ");
            if (str2 == null) {
                str2 = "";
            }
            sb.append(str2);
            sb.append(" time spent=");
            sb.append(currentTimeMillis() - l.longValue());
            sb.append("ms");
            G(sb.toString());
            cTK.remove(str);
        }
    }

    private static long currentTimeMillis() {
        return SystemClock.uptimeMillis();
    }

    private static void auj() {
        if (aci && cTK == null) {
            cTK = new ConcurrentHashMap<>();
        }
    }

    private static void auk() {
        if (aci && cTL == null) {
            cTL = new ConcurrentHashMap<>();
        }
    }

    /* compiled from: TimeRecorder.java */
    /* loaded from: classes3.dex */
    private static class R {
        long cTM;
        int count;
        long nanoTime;

        private a() {
        }
    }
}
