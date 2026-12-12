/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amx
 * 原始类名 : FileDownloadListener
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: FileDownloadListener.java */
/* loaded from: classes3.dex */
public abstract class FileDownloadListener {
    protected abstract void a(amm ammVar, int i, int i2);

    protected void a(amm ammVar, String str, boolean z, int i, int i2) {
    }

    protected abstract void a(amm ammVar, Throwable th);

    protected void a(amm ammVar, Throwable th, int i, int i2) {
    }

    protected void b(amm ammVar) {
    }

    protected abstract void b(amm ammVar, int i, int i2);

    protected void c(amm ammVar) throws Throwable {
    }

    protected abstract void c(amm ammVar, int i, int i2);

    protected abstract void d(amm ammVar);

    protected abstract void e(amm ammVar);

    protected boolean isInvalid() {
        return false;
    }

    public amx() {
    }

    public amx(int i) {
        apc.d(this, "not handle priority any more", new Object[0]);
    }
}
