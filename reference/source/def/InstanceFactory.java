/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqc
 * 原始类名 : InstanceFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;

/* compiled from: InstanceFactory.java */
/* loaded from: classes3.dex */
final class InstanceFactory implements Runnable {
    private /* synthetic */ Context a;
    private /* synthetic */ String b;

    aqc(Context context, String str) {
        this.a = context;
        this.b = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            aqb.a(new DBOperation(this.a, aqk.VN()), this.a, this.b);
        } catch (Throwable th) {
            atb.b(th, "InstanceFactory", "rollBack");
        }
    }
}
