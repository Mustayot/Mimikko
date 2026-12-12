/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.apj
 * 原始类名 : CrashLogProcessor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/apj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Looper;
import def.AuthConfigManager;
import java.util.Date;
import java.util.List;

/* compiled from: CrashLogProcessor.java */
/* loaded from: classes3.dex */
public final class CrashLogProcessor extends LogProcessor {
    private static boolean a = true;

    protected apj(int i) {
        super(i);
    }

    @Override // def.apl
    protected final String a(String str) {
        return ass.b.c(str + asy.a(new Date().getTime()));
    }

    @Override // def.apl
    protected final String a(List<ast> list) {
        return null;
    }

    @Override // def.apl
    protected final boolean a(Context context) {
        if (!a) {
            return false;
        }
        a = false;
        synchronized (Looper.getMainLooper()) {
            apy apyVar = new UpdateLogDBOperation(context);
            apz VK = apyVar.VK();
            if (VK == null) {
                return true;
            }
            if (!VK.a()) {
                return false;
            }
            VK.a(false);
            apyVar.a(VK);
            return true;
        }
    }
}
