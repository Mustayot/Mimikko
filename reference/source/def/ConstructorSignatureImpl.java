/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.che
 * 原始类名 : ConstructorSignatureImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/che.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Constructor;

/* compiled from: ConstructorSignatureImpl.java */
/* loaded from: classes3.dex */
class ConstructorSignatureImpl extends CodeSignatureImpl implements org.aspectj.lang.reflect.g {
    private Constructor ebw;

    @Override // def.chm, def.cfu
    public String getName() {
        return "<init>";
    }

    che(int i, Class cls, Class[] clsArr, String[] strArr, Class[] clsArr2) {
        super(i, "<init>", cls, clsArr, strArr, clsArr2);
    }

    che(String str) {
        super(str);
    }

    @Override // def.chm
    protected String a(cho choVar) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(choVar.sR(getModifiers()));
        stringBuffer.append(choVar.n(aWs(), aWt()));
        choVar.e(stringBuffer, getParameterTypes());
        choVar.f(stringBuffer, getExceptionTypes());
        return stringBuffer.toString();
    }

    @Override // org.aspectj.lang.reflect.g
    public Constructor aWD() {
        if (this.ebw == null) {
            try {
                this.ebw = aWs().getDeclaredConstructor(getParameterTypes());
            } catch (Exception unused) {
            }
        }
        return this.ebw;
    }
}
