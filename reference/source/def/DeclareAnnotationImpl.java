/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cey
 * 原始类名 : DeclareAnnotationImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cey.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.annotation.Annotation;
import org.aspectj.lang.reflect.DeclareAnnotation;

/* compiled from: DeclareAnnotationImpl.java */
/* loaded from: classes3.dex */
public class DeclareAnnotationImpl implements DeclareAnnotation {
    private Annotation dZU;
    private String dZV;
    private org.aspectj.lang.reflect.c<?> dZW;
    private DeclareAnnotation.Kind dZX;
    private org.aspectj.lang.reflect.ac dZY;
    private org.aspectj.lang.reflect.aa dZZ;

    public cey(org.aspectj.lang.reflect.c<?> cVar, String str, String str2, Annotation annotation, String str3) {
        this.dZW = cVar;
        if (str.equals("at_type")) {
            this.dZX = DeclareAnnotation.Kind.Type;
        } else if (str.equals("at_field")) {
            this.dZX = DeclareAnnotation.Kind.Field;
        } else if (str.equals("at_method")) {
            this.dZX = DeclareAnnotation.Kind.Method;
        } else {
            if (!str.equals("at_constructor")) {
                throw new IllegalStateException("Unknown declare annotation kind: " + str);
            }
            this.dZX = DeclareAnnotation.Kind.Constructor;
        }
        if (this.dZX == DeclareAnnotation.Kind.Type) {
            this.dZY = new TypePatternImpl(str2);
        } else {
            this.dZZ = new SignaturePatternImpl(str2);
        }
        this.dZU = annotation;
        this.dZV = str3;
    }

    @Override // org.aspectj.lang.reflect.DeclareAnnotation
    public org.aspectj.lang.reflect.c<?> aVp() {
        return this.dZW;
    }

    @Override // org.aspectj.lang.reflect.DeclareAnnotation
    public DeclareAnnotation.Kind aVU() {
        return this.dZX;
    }

    @Override // org.aspectj.lang.reflect.DeclareAnnotation
    public org.aspectj.lang.reflect.aa aVV() {
        return this.dZZ;
    }

    @Override // org.aspectj.lang.reflect.DeclareAnnotation
    public org.aspectj.lang.reflect.ac aVW() {
        return this.dZY;
    }

    @Override // org.aspectj.lang.reflect.DeclareAnnotation
    public Annotation aVX() {
        return this.dZU;
    }

    @Override // org.aspectj.lang.reflect.DeclareAnnotation
    public String aVY() {
        return this.dZV;
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("declare @");
        switch (aVU()) {
            case Type:
                stringBuffer.append("type : ");
                stringBuffer.append(aVW().aWi());
                break;
            case Method:
                stringBuffer.append("method : ");
                stringBuffer.append(aVV().aWi());
                break;
            case Field:
                stringBuffer.append("field : ");
                stringBuffer.append(aVV().aWi());
                break;
            case Constructor:
                stringBuffer.append("constructor : ");
                stringBuffer.append(aVV().aWi());
                break;
        }
        stringBuffer.append(" : ");
        stringBuffer.append(aVY());
        return stringBuffer.toString();
    }
}
