/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqf
 * 原始类名 : DexDownLoadRequest
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Map;

/* compiled from: DexDownLoadRequest.java */
/* loaded from: classes3.dex */
final class DexDownLoadRequest extends Request {
    private aqb bCD;

    aqf(aqb aqbVar) {
        this.bCD = aqbVar;
    }

    @Override // def.aqv
    public final Map<String, String> a() {
        return null;
    }

    @Override // def.aqv
    public final String b() {
        return this.bCD.a();
    }

    @Override // def.aqv
    public final Map<String, String> c() {
        return null;
    }
}
