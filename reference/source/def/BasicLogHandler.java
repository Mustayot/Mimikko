/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.atb
 * 原始类名 : BasicLogHandler
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/atb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import java.lang.Thread;

/* compiled from: BasicLogHandler.java */
/* loaded from: classes3.dex */
public class BasicLogHandler {
    protected static atb bGM;
    protected Thread.UncaughtExceptionHandler bCO;
    protected boolean c = true;

    public static void b(Throwable th, String str, String str2) {
        th.printStackTrace();
        if (bGM != null) {
            bGM.a(th, 1, str, str2);
        }
    }

    protected void a(Context context, ast astVar, boolean z) {
    }

    protected void a(Throwable th, int i, String str, String str2) {
    }

    protected void b(ast astVar, String str, String str2) {
    }
}
