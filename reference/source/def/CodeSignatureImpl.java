/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chd
 * 原始类名 : CodeSignatureImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: CodeSignatureImpl.java */
/* loaded from: classes3.dex */
abstract class CodeSignatureImpl extends MemberSignatureImpl implements org.aspectj.lang.reflect.f {
    String[] eay;
    Class[] ebu;
    Class[] ebv;

    chd(int i, String str, Class cls, Class[] clsArr, String[] strArr, Class[] clsArr2) {
        super(i, str, cls);
        this.ebu = clsArr;
        this.eay = strArr;
        this.ebv = clsArr2;
    }

    chd(String str) {
        super(str);
    }

    @Override // org.aspectj.lang.reflect.f
    public Class[] getParameterTypes() {
        if (this.ebu == null) {
            this.ebu = sQ(3);
        }
        return this.ebu;
    }

    @Override // org.aspectj.lang.reflect.f
    public String[] aWj() {
        if (this.eay == null) {
            this.eay = sP(4);
        }
        return this.eay;
    }

    @Override // org.aspectj.lang.reflect.f
    public Class[] getExceptionTypes() {
        if (this.ebv == null) {
            this.ebv = sQ(5);
        }
        return this.ebv;
    }
}
