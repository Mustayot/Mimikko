/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfl
 * 原始类名 : SignaturePatternImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: SignaturePatternImpl.java */
/* loaded from: classes3.dex */
public class SignaturePatternImpl implements org.aspectj.lang.reflect.aa {
    private String eaz;

    public cfl(String str) {
        this.eaz = str;
    }

    @Override // org.aspectj.lang.reflect.aa
    public String aWi() {
        return this.eaz;
    }

    public String toString() {
        return aWi();
    }
}
