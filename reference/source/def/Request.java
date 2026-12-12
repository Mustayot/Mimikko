/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqv
 * 原始类名 : Request
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.net.Proxy;
import java.util.Map;

/* compiled from: Request.java */
/* loaded from: classes3.dex */
public abstract class Request {
    int c = 20000;
    int d = 20000;
    Proxy bDr = null;

    public abstract Map<String, String> a();

    public final void a(int i) {
        this.c = i;
    }

    public abstract String b();

    public final void b(int i) {
        this.d = i;
    }

    public final void b(Proxy proxy) {
        this.bDr = proxy;
    }

    public abstract Map<String, String> c();

    public byte[] d() {
        return null;
    }
}
