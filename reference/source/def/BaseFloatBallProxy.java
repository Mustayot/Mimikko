/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axt
 * 原始类名 : BaseFloatBallProxy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/axt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;

/* compiled from: BaseFloatBallProxy.java */
/* loaded from: classes.dex */
public abstract class BaseFloatBallProxy implements com.mimikko.mimikkoui.float_ball.e {
    protected int btl;
    protected Context mContext;

    public axt(@NonNull Context context) {
        this.mContext = context.getApplicationContext();
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void kO(int i) {
        this.btl = i;
    }
}
