/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chn
 * 原始类名 : SourceLocationImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: SourceLocationImpl.java */
/* loaded from: classes3.dex */
class SourceLocationImpl implements org.aspectj.lang.reflect.ab {
    Class ebS;
    int ebT;
    String fA;

    @Override // org.aspectj.lang.reflect.ab
    public int aEP() {
        return -1;
    }

    chn(Class cls, String str, int i) {
        this.ebS = cls;
        this.fA = str;
        this.ebT = i;
    }

    @Override // org.aspectj.lang.reflect.ab
    public Class aWI() {
        return this.ebS;
    }

    @Override // org.aspectj.lang.reflect.ab
    public String getFileName() {
        return this.fA;
    }

    @Override // org.aspectj.lang.reflect.ab
    public int aWJ() {
        return this.ebT;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(getFileName());
        stringBuffer.append(":");
        stringBuffer.append(aWJ());
        return stringBuffer.toString();
    }
}
