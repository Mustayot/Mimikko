/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bls
 * 原始类名 : Counter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bls.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Calendar;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;

/* compiled from: Counter.java */
/* loaded from: classes3.dex */
public class Counter {
    private static ConcurrentMap<String, Long> dvr = new ConcurrentHashMap();

    public static void I(String str, int i) {
        Calendar calendar = Calendar.getInstance(Locale.getDefault());
        calendar.add(13, i);
        dvr.put(str, Long.valueOf(calendar.getTimeInMillis()));
    }

    public static long lx(String str) {
        if (!dvr.containsKey(str)) {
            return 0L;
        }
        return (dvr.get(str).longValue() - Calendar.getInstance(Locale.getDefault()).getTimeInMillis()) / 1000;
    }
}
