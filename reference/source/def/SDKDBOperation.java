/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.apx
 * 原始类名 : SDKDBOperation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/apx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import java.util.Iterator;
import java.util.List;

/* compiled from: SDKDBOperation.java */
/* loaded from: classes3.dex */
public final class SDKDBOperation {
    private Context b;
    private apn bCC;

    public apx(Context context, boolean z) {
        this.b = context;
        this.bCC = e(this.b, z);
    }

    private static apn e(Context context, boolean z) {
        try {
            return new DBOperation(context, apn.V(apu.class));
        } catch (Throwable th) {
            if (z) {
                th.printStackTrace();
            } else {
                atb.b(th, "SDKDB", "getDB");
            }
            return null;
        }
    }

    public final List<ast> a() {
        try {
            return this.bCC.a(ast.g(), ast.class, true);
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    public final void a(ast astVar) {
        if (astVar == null) {
            return;
        }
        try {
            boolean z = false;
            if (this.bCC == null) {
                this.bCC = e(this.b, false);
            }
            String a = ast.a(astVar.a());
            List g = this.bCC.g(a, ast.class);
            if (g != null && g.size() != 0) {
                Iterator it = g.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        z = true;
                        break;
                    } else if (((ast) it.next()).equals(astVar)) {
                        break;
                    }
                }
                if (z) {
                    this.bCC.a(a, astVar);
                    return;
                }
                return;
            }
            this.bCC.a((apn) astVar);
        } catch (Throwable th) {
            atb.b(th, "SDKDB", "insert");
            th.printStackTrace();
        }
    }
}
