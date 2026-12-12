/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ana
 * 原始类名 : FileDownloadMonitor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ana.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: FileDownloadMonitor.java */
/* loaded from: classes3.dex */
public class FileDownloadMonitor {
    private static a bwa;

    /* compiled from: FileDownloadMonitor.java */
    public interface R {
        void a(int i, boolean z, amx amxVar);

        void f(amm ammVar);

        void g(amm ammVar);

        void h(amm ammVar);

        void i(amm ammVar);
    }

    public static void a(a aVar) {
        bwa = aVar;
    }

    public static void SL() {
        bwa = null;
    }

    public static a SM() {
        return bwa;
    }

    public static boolean isValid() {
        return SM() != null;
    }
}
