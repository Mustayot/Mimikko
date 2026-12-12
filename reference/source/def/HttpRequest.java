/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aru
 * 原始类名 : HttpRequest
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aru.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Map;

/* compiled from: HttpRequest.java */
/* loaded from: classes3.dex */
public final class HttpRequest extends Request {
    private Map<String, String> a = null;
    private Map<String, String> b = null;
    private String f = "";
    private byte[] g = null;

    @Override // def.aqv
    public final Map<String, String> a() {
        return this.a;
    }

    public final void a(String str) {
        this.f = str;
    }

    @Override // def.aqv
    public final String b() {
        return this.f;
    }

    @Override // def.aqv
    public final Map<String, String> c() {
        return this.b;
    }

    @Override // def.aqv
    public final byte[] d() {
        return null;
    }

    public final void q(Map<String, String> map) {
        this.a = map;
    }

    public final void r(Map<String, String> map) {
        this.b = map;
    }
}
