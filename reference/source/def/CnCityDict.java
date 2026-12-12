/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.zo
 * 原始类名 : CnCityDict
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/zo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;

/* compiled from: CnCityDict.java */
/* loaded from: classes.dex */
public final class CnCityDict extends AndroidAssetDict {
    static volatile zo aTf;

    @Override // def.zk
    protected String Ha() {
        return "cncity.txt";
    }

    public zo(Context context) {
        super(context);
    }

    public static zo bq(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("context == null");
        }
        if (aTf == null) {
            synchronized (zo.class) {
                if (aTf == null) {
                    aTf = new CnCityDict(context);
                }
            }
        }
        return aTf;
    }
}
