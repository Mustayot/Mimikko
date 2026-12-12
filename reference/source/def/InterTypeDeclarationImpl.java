/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfe
 * 原始类名 : InterTypeDeclarationImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfe.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: InterTypeDeclarationImpl.java */
/* loaded from: classes3.dex */
public class InterTypeDeclarationImpl implements org.aspectj.lang.reflect.o {
    private int aVm;
    private org.aspectj.lang.reflect.c<?> dZW;
    protected String eao;
    private org.aspectj.lang.reflect.c<?> eap;

    public cfe(org.aspectj.lang.reflect.c<?> cVar, String str, int i) {
        this.dZW = cVar;
        this.eao = str;
        this.aVm = i;
        try {
            this.eap = (org.aspectj.lang.reflect.c) cfm.o(str, cVar.aVv());
        } catch (ClassNotFoundException unused) {
        }
    }

    public cfe(org.aspectj.lang.reflect.c<?> cVar, org.aspectj.lang.reflect.c<?> cVar2, int i) {
        this.dZW = cVar;
        this.eap = cVar2;
        this.eao = cVar2.getName();
        this.aVm = i;
    }

    @Override // org.aspectj.lang.reflect.o
    public org.aspectj.lang.reflect.c<?> aVp() {
        return this.dZW;
    }

    @Override // org.aspectj.lang.reflect.o
    public org.aspectj.lang.reflect.c<?> aWe() throws ClassNotFoundException {
        if (this.eap == null) {
            throw new ClassNotFoundException(this.eao);
        }
        return this.eap;
    }

    @Override // org.aspectj.lang.reflect.o
    public int getModifiers() {
        return this.aVm;
    }
}
