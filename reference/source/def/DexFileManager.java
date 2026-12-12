/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqg
 * 原始类名 : DexFileManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import java.util.List;

/* compiled from: DexFileManager.java */
/* loaded from: classes3.dex */
final class DexFileManager implements Runnable {
    private /* synthetic */ Context a;
    private /* synthetic */ String b;
    private /* synthetic */ String c;

    aqg(Context context, String str, String str2) {
        this.a = context;
        this.b = str;
        this.c = str2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            apn apnVar = new DBOperation(this.a, aqk.VN());
            List<aql> g = apnVar.g(aql.a(this.b), aql.class);
            if (g == null || g.size() <= 0) {
                return;
            }
            for (aql aqlVar : g) {
                if (!this.c.equalsIgnoreCase(aqlVar.d())) {
                    aqb.b(this.a, apnVar, aqlVar.a());
                }
            }
        } catch (Throwable th) {
            atb.b(th, "FileManager", "clearUnSuitableV");
        }
    }
}
