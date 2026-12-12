/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cff
 * 原始类名 : InterTypeFieldDeclarationImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cff.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import java.lang.reflect.Type;

/* compiled from: InterTypeFieldDeclarationImpl.java */
/* loaded from: classes3.dex */
public class InterTypeFieldDeclarationImpl extends InterTypeDeclarationImpl implements org.aspectj.lang.reflect.p {
    private org.aspectj.lang.reflect.c<?> eaq;
    private Type ear;
    private String name;

    public cff(org.aspectj.lang.reflect.c<?> cVar, String str, int i, String str2, org.aspectj.lang.reflect.c<?> cVar2, Type type) {
        super(cVar, str, i);
        this.name = str2;
        this.eaq = cVar2;
        this.ear = type;
    }

    public cff(org.aspectj.lang.reflect.c<?> cVar, org.aspectj.lang.reflect.c<?> cVar2, Field field) {
        super(cVar, cVar2, field.getModifiers());
        this.name = field.getName();
        this.eaq = org.aspectj.lang.reflect.d.aQ(field.getType());
        Type genericType = field.getGenericType();
        if (genericType instanceof Class) {
            this.ear = org.aspectj.lang.reflect.d.aQ((Class) genericType);
        } else {
            this.ear = genericType;
        }
    }

    @Override // org.aspectj.lang.reflect.p
    public String getName() {
        return this.name;
    }

    @Override // org.aspectj.lang.reflect.p
    public org.aspectj.lang.reflect.c<?> aWf() {
        return this.eaq;
    }

    @Override // org.aspectj.lang.reflect.p
    public Type getGenericType() {
        return this.ear;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(Modifier.toString(getModifiers()));
        stringBuffer.append(" ");
        stringBuffer.append(aWf().toString());
        stringBuffer.append(" ");
        stringBuffer.append(this.eao);
        stringBuffer.append(".");
        stringBuffer.append(getName());
        return stringBuffer.toString();
    }
}
