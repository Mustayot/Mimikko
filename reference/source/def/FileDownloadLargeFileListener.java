/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amt
 * 原始类名 : FileDownloadLargeFileListener
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: FileDownloadLargeFileListener.java */
/* loaded from: classes3.dex */
public abstract class FileDownloadLargeFileListener extends FileDownloadListener {
    @Override // def.amx
    protected void a(amm ammVar, int i, int i2) {
    }

    protected abstract void a(amm ammVar, long j, long j2);

    @Override // def.amx
    protected void a(amm ammVar, String str, boolean z, int i, int i2) {
    }

    protected void a(amm ammVar, String str, boolean z, long j, long j2) {
    }

    @Override // def.amx
    protected void a(amm ammVar, Throwable th, int i, int i2) {
    }

    protected void a(amm ammVar, Throwable th, int i, long j) {
    }

    @Override // def.amx
    protected void b(amm ammVar, int i, int i2) {
    }

    protected abstract void b(amm ammVar, long j, long j2);

    @Override // def.amx
    protected void c(amm ammVar, int i, int i2) {
    }

    protected abstract void c(amm ammVar, long j, long j2);

    public amt() {
    }

    public amt(int i) {
        super(i);
    }
}
