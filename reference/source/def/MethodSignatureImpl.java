/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chl
 * 原始类名 : MethodSignatureImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Set;

/* compiled from: MethodSignatureImpl.java */
/* loaded from: classes3.dex */
class MethodSignatureImpl extends CodeSignatureImpl implements org.aspectj.lang.reflect.t {
    private Method method;
    Class returnType;

    chl(int i, String str, Class cls, Class[] clsArr, String[] strArr, Class[] clsArr2, Class cls2) {
        super(i, str, cls, clsArr, strArr, clsArr2);
        this.returnType = cls2;
    }

    chl(String str) {
        super(str);
    }

    @Override // org.aspectj.lang.reflect.t
    public Class getReturnType() {
        if (this.returnType == null) {
            this.returnType = sO(6);
        }
        return this.returnType;
    }

    @Override // def.chm
    protected String a(cho choVar) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(choVar.sR(getModifiers()));
        if (choVar.ebV) {
            stringBuffer.append(choVar.aV(getReturnType()));
        }
        if (choVar.ebV) {
            stringBuffer.append(" ");
        }
        stringBuffer.append(choVar.n(aWs(), aWt()));
        stringBuffer.append(".");
        stringBuffer.append(getName());
        choVar.e(stringBuffer, getParameterTypes());
        choVar.f(stringBuffer, getExceptionTypes());
        return stringBuffer.toString();
    }

    @Override // org.aspectj.lang.reflect.t
    public Method aWH() {
        if (this.method == null) {
            Class aWs = aWs();
            try {
                this.method = aWs.getDeclaredMethod(getName(), getParameterTypes());
            } catch (NoSuchMethodException unused) {
                HashSet hashSet = new HashSet();
                hashSet.add(aWs);
                this.method = a(aWs, getName(), getParameterTypes(), hashSet);
            }
        }
        return this.method;
    }

    private Method a(Class cls, String str, Class[] clsArr, Set set) {
        if (cls == null) {
            return null;
        }
        if (!set.contains(cls)) {
            set.add(cls);
            try {
                return cls.getDeclaredMethod(str, clsArr);
            } catch (NoSuchMethodException unused) {
            }
        }
        Method a = a(cls.getSuperclass(), str, clsArr, set);
        if (a != null) {
            return a;
        }
        Class<?>[] interfaces = cls.getInterfaces();
        if (interfaces != null) {
            for (Class<?> cls2 : interfaces) {
                Method a2 = a(cls2, str, clsArr, set);
                if (a2 != null) {
                    return a2;
                }
            }
        }
        return null;
    }
}
