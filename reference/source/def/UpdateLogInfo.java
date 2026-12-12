/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.apz
 * 原始类名 : UpdateLogInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/apz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: UpdateLogInfo.java */
@apo(a = atc.a)
/* loaded from: classes3.dex */
public class UpdateLogInfo {

    @app(a = "c1", b = 2)
    private int a;

    @app(a = "c2", b = 2)
    private int b;

    @app(a = "c3", b = 2)
    private int c;

    public final void a(boolean z) {
        this.a = z ? 1 : 0;
    }

    public final boolean a() {
        return this.a == 1;
    }

    public final void b(boolean z) {
        this.b = z ? 1 : 0;
    }

    public final boolean b() {
        return this.b == 1;
    }

    public final void c(boolean z) {
        this.c = z ? 1 : 0;
    }

    public final boolean c() {
        return this.c == 1;
    }
}
