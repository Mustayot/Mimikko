/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfq
 * 原始类名 : Aspects14
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;

/* compiled from: Aspects14.java */
/* loaded from: classes3.dex */
public class Aspects14 {
    private static final Class[] eaD = new Class[0];
    private static final Class[] eaE;
    private static final Class[] eaF;
    private static final Object[] eaG;
    private static final String eaH = "aspectOf";
    private static final String eaI = "hasAspect";
    static Class eaJ;
    static Class eaK;

    static {
        Class cls;
        Class cls2;
        Class[] clsArr = new Class[1];
        if (eaJ == null) {
            cls = ph("java.lang.Object");
            eaJ = cls;
        } else {
            cls = eaJ;
        }
        clsArr[0] = cls;
        eaE = clsArr;
        Class[] clsArr2 = new Class[1];
        if (eaK == null) {
            cls2 = ph("java.lang.Class");
            eaK = cls2;
        } else {
            cls2 = eaK;
        }
        clsArr2[0] = cls2;
        eaF = clsArr2;
        eaG = new Object[0];
    }

    static Class ph(String str) {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException e) {
            throw new NoClassDefFoundError(e.getMessage());
        }
    }

    public static Object aI(Class cls) throws NoAspectBoundException {
        try {
            return aK(cls).invoke(null, eaG);
        } catch (InvocationTargetException e) {
            throw new NoAspectBoundException(cls.getName(), e);
        } catch (Exception e2) {
            throw new NoAspectBoundException(cls.getName(), e2);
        }
    }

    public static Object o(Class cls, Object obj) throws NoAspectBoundException {
        try {
            return aL(cls).invoke(null, obj);
        } catch (InvocationTargetException e) {
            throw new NoAspectBoundException(cls.getName(), e);
        } catch (Exception e2) {
            throw new NoAspectBoundException(cls.getName(), e2);
        }
    }

    public static Object k(Class cls, Class cls2) throws NoAspectBoundException {
        try {
            return aM(cls).invoke(null, cls2);
        } catch (InvocationTargetException e) {
            throw new NoAspectBoundException(cls.getName(), e);
        } catch (Exception e2) {
            throw new NoAspectBoundException(cls.getName(), e2);
        }
    }

    public static boolean aJ(Class cls) throws NoAspectBoundException {
        try {
            return ((Boolean) aN(cls).invoke(null, eaG)).booleanValue();
        } catch (Exception unused) {
            return false;
        }
    }

    public static boolean p(Class cls, Object obj) throws NoAspectBoundException {
        try {
            return ((Boolean) aO(cls).invoke(null, obj)).booleanValue();
        } catch (Exception unused) {
            return false;
        }
    }

    public static boolean l(Class cls, Class cls2) throws NoAspectBoundException {
        try {
            return ((Boolean) aP(cls).invoke(null, cls2)).booleanValue();
        } catch (Exception unused) {
            return false;
        }
    }

    private static Method aK(Class cls) throws NoSuchMethodException {
        return a(cls.getDeclaredMethod(eaH, eaD), cls);
    }

    private static Method aL(Class cls) throws NoSuchMethodException {
        return a(cls.getDeclaredMethod(eaH, eaE), cls);
    }

    private static Method aM(Class cls) throws NoSuchMethodException {
        return a(cls.getDeclaredMethod(eaH, eaF), cls);
    }

    private static Method a(Method method, Class cls) throws NoSuchMethodException {
        method.setAccessible(true);
        if (method.isAccessible() && Modifier.isPublic(method.getModifiers()) && Modifier.isStatic(method.getModifiers())) {
            return method;
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(cls.getName());
        stringBuffer.append(".aspectOf(..) is not accessible public static");
        throw new NoSuchMethodException(stringBuffer.toString());
    }

    private static Method aN(Class cls) throws NoSuchMethodException {
        return b(cls.getDeclaredMethod(eaI, eaD), cls);
    }

    private static Method aO(Class cls) throws NoSuchMethodException {
        return b(cls.getDeclaredMethod(eaI, eaE), cls);
    }

    private static Method aP(Class cls) throws NoSuchMethodException {
        return b(cls.getDeclaredMethod(eaI, eaF), cls);
    }

    private static Method b(Method method, Class cls) throws NoSuchMethodException {
        method.setAccessible(true);
        if (method.isAccessible() && Modifier.isPublic(method.getModifiers()) && Modifier.isStatic(method.getModifiers())) {
            return method;
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(cls.getName());
        stringBuffer.append(".hasAspect(..) is not accessible public static");
        throw new NoSuchMethodException(stringBuffer.toString());
    }
}
