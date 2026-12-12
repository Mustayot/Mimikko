/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.apy
 * 原始类名 : UpdateLogDBOperation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/apy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import java.util.List;

/* compiled from: UpdateLogDBOperation.java */
/* loaded from: classes3.dex */
public final class UpdateLogDBOperation {
    private Context b;
    private apn bCC;

    public apy(Context context) {
        this.b = context;
        this.bCC = bO(this.b);
    }

    private static apn bO(Context context) {
        try {
            return new DBOperation(context, apn.V(apu.class));
        } catch (Throwable th) {
            atb.b(th, "UpdateLogDB", "getDB");
            return null;
        }
    }

    public final apz VK() {
        try {
            if (this.bCC == null) {
                this.bCC = bO(this.b);
            }
            List g = this.bCC.g("1=1", apz.class);
            if (g.size() > 0) {
                return (apz) g.get(0);
            }
            return null;
        } catch (Throwable th) {
            atb.b(th, "UpdateLogDB", "getUpdateLog");
            return null;
        }
    }

    public final void a(apz apzVar) {
        if (apzVar == null) {
            return;
        }
        try {
            if (this.bCC == null) {
                this.bCC = bO(this.b);
            }
            List g = this.bCC.g("1=1", apz.class);
            if (g != null && g.size() != 0) {
                this.bCC.a("1=1", apzVar);
                return;
            }
            this.bCC.a((apn) apzVar);
        } catch (Throwable th) {
            atb.b(th, "UpdateLogDB", "updateLog");
        }
    }
}
