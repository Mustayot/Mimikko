/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.asb
 * 原始类名 : ReportEntity
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/asb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.autonavi.aps.amapapi.model.AMapLocationServer;

/* compiled from: ReportEntity.java */
/* loaded from: classes3.dex */
public final class ReportEntity {
    private long a = 0;
    private long b = 0;
    private AMapLocationServer bFt = null;

    public final AMapLocationServer WG() {
        return this.bFt;
    }

    public final long a() {
        return this.a;
    }

    public final void a(long j) {
        this.a = j;
    }

    public final void a(AMapLocationServer aMapLocationServer) {
        this.bFt = aMapLocationServer;
    }

    public final long b() {
        return this.b;
    }

    public final void b(long j) {
        this.b = j;
    }
}
