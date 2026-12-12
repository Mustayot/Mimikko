/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayx
 * 原始类名 : MimikkoInvalidAppWidgetsFilter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Build;
import java.util.HashMap;

/* compiled from: MimikkoInvalidAppWidgetsFilter.java */
/* loaded from: classes3.dex */
public class MimikkoInvalidAppWidgetsFilter {
    private static volatile ayx csF = null;
    private static final String csI = "huawei";
    private HashMap<String, a> csG = new HashMap<>(4);
    private String csH;

    /* compiled from: MimikkoInvalidAppWidgetsFilter.java */
    public interface R {
        boolean gz(String str);
    }

    private ayx() {
        this.csH = Build.MANUFACTURER;
        if (this.csH != null) {
            this.csH = this.csH.toLowerCase();
        }
        this.csG.put(csI, new HuaweiFilter());
    }

    public static ayx alY() {
        if (csF == null) {
            synchronized (ayx.class) {
                if (csF == null) {
                    csF = new MimikkoInvalidAppWidgetsFilter();
                }
            }
        }
        return csF;
    }

    public boolean gA(String str) {
        if (this.csH == null || !this.csH.contains(csI)) {
            return false;
        }
        return this.csG.get(csI).gz(str);
    }
}
