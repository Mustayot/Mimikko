/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avr
 * 原始类名 : SdkUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Build;

/* compiled from: SdkUtil.java */
/* loaded from: classes3.dex */
public class SdkUtil {
    public static final boolean Jp;
    public static final boolean Jq;
    public static final boolean Jr;
    public static final boolean Js;
    public static final boolean Jt;
    public static final boolean Ju;
    public static final boolean Jv;
    public static final boolean Jw;
    public static final boolean Jx;
    public static final boolean Jy;

    static {
        Jp = Build.VERSION.SDK_INT >= 27;
        Jq = Build.VERSION.SDK_INT >= 26;
        Jr = Build.VERSION.SDK_INT >= 25;
        Js = Build.VERSION.SDK_INT >= 24;
        Jt = Build.VERSION.SDK_INT >= 23;
        Ju = Build.VERSION.SDK_INT >= 22;
        Jv = Build.VERSION.SDK_INT >= 21;
        Jw = Build.VERSION.SDK_INT >= 19;
        Jx = Build.VERSION.SDK_INT == 19;
        Jy = Build.VERSION.SDK_INT >= 17;
    }
}
