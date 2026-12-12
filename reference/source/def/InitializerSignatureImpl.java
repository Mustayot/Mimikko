/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chh
 * 原始类名 : InitializerSignatureImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Constructor;
import java.lang.reflect.Modifier;

/* compiled from: InitializerSignatureImpl.java */
/* loaded from: classes3.dex */
class InitializerSignatureImpl extends CodeSignatureImpl implements org.aspectj.lang.reflect.m {
    private Constructor ebw;

    chh(int i, Class cls) {
        super(i, Modifier.isStatic(i) ? "<clinit>" : "<init>", cls, chm.eaD, chm.EMPTY_STRING_ARRAY, chm.eaD);
    }

    chh(String str) {
        super(str);
    }

    @Override // def.chm, def.cfu
    public String getName() {
        return Modifier.isStatic(getModifiers()) ? "<clinit>" : "<init>";
    }

    @Override // def.chm
    protected String a(cho choVar) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(choVar.sR(getModifiers()));
        stringBuffer.append(choVar.n(aWs(), aWt()));
        stringBuffer.append(".");
        stringBuffer.append(getName());
        return stringBuffer.toString();
    }

    @Override // org.aspectj.lang.reflect.m
    public Constructor aWG() {
        if (this.ebw == null) {
            try {
                this.ebw = aWs().getDeclaredConstructor(getParameterTypes());
            } catch (Exception unused) {
            }
        }
        return this.ebw;
    }
}
