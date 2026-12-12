/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqs
 * 原始类名 : DownloadManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: DownloadManager.java */
/* loaded from: classes3.dex */
public final class DownloadManager {
    private aqt bDk;
    private aqv bDl;

    /* compiled from: DownloadManager.java */
    public interface R {
        void b();

        void c();

        void d(byte[] bArr, long j);
    }

    public aqs(aqv aqvVar) {
        this(aqvVar, 0L, -1L);
    }

    private aqs(aqv aqvVar, long j, long j2) {
        this.bDl = aqvVar;
        this.bDk = new HttpUrlUtil(this.bDl.c, this.bDl.d, aqvVar.bDr == null ? null : aqvVar.bDr);
        this.bDk.b(-1L);
        this.bDk.a(0L);
    }

    public final void a(a aVar) {
        this.bDk.a(this.bDl.b(), this.bDl.a(), this.bDl.c(), aVar);
    }
}
