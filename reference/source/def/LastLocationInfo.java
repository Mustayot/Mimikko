/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ars
 * 原始类名 : LastLocationInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ars.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.amap.api.location.AMapLocation;

/* compiled from: LastLocationInfo.java */
@apo(a = "c")
/* loaded from: classes3.dex */
public class LastLocationInfo {

    @app(a = "a2", b = 6)
    private String a;

    @app(a = "a3", b = 5)
    private long b;
    private AMapLocation bEX;

    @app(a = "a4", b = 6)
    private String c;

    public final AMapLocation Wv() {
        return this.bEX;
    }

    public final void a(long j) {
        this.b = j;
    }

    public final void a(String str) {
        this.c = str;
    }

    public final String b() {
        return this.c;
    }

    public final void b(AMapLocation aMapLocation) {
        this.bEX = aMapLocation;
    }

    public final void b(String str) {
        this.a = str;
    }

    public final String c() {
        return this.a;
    }

    public final long d() {
        return this.b;
    }
}
