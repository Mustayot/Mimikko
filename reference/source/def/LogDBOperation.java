/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.apv
 * 原始类名 : LogDBOperation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/apv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import java.util.List;

/* compiled from: LogDBOperation.java */
/* loaded from: classes3.dex */
public final class LogDBOperation {
    private apn bCC;

    public apv(Context context) {
        try {
            this.bCC = new DBOperation(context, apn.V(apu.class));
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    private void i(String str, Class<? extends LogInfo> cls) {
        this.bCC.f(apw.b(str), cls);
    }

    public final void a(apw apwVar) {
        if (apwVar == null) {
            return;
        }
        String b = apw.b(apwVar.b());
        List a = this.bCC.a(b, (Class) apwVar.getClass(), true);
        if (a == null || a.size() == 0) {
            this.bCC.a((apn) apwVar, true);
            return;
        }
        apw apwVar2 = (apw) a.get(0);
        if (apwVar.a() == 0) {
            apwVar2.b(apwVar2.c() + 1);
        } else {
            apwVar2.b(0);
        }
        this.bCC.a(b, (Object) apwVar2, true);
    }

    public final void b(apw apwVar) {
        try {
            this.bCC.a(apw.b(apwVar.b()), apwVar);
        } catch (Throwable th) {
            atb.b(th, "LogDB", "updateLogInfo");
        }
    }

    public final void f(String str, Class<? extends LogInfo> cls) {
        try {
            i(str, cls);
        } catch (Throwable th) {
            atb.b(th, "LogDB", "delLog");
        }
    }

    public final List<? extends LogInfo> g(int i, Class<? extends LogInfo> cls) {
        try {
            return this.bCC.g(apw.iV(i), cls);
        } catch (Throwable th) {
            atb.b(th, "LogDB", "ByState");
            return null;
        }
    }

    public final void h(String str, Class<? extends LogInfo> cls) {
        try {
            i(str, cls);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
