/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfp
 * 原始类名 : Aspects
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;

/* compiled from: Aspects.java */
/* loaded from: classes3.dex */
public class Aspects {
    private static final Class[] eaD = new Class[0];
    private static final Class[] eaE = {Object.class};
    private static final Class[] eaF = {Class.class};
    private static final Object[] eaG = new Object[0];
    private static final String eaH = "aspectOf";
    private static final String eaI = "hasAspect";

    public static <T> T aI(Class<T> cls) throws NoAspectBoundException {
        try {
            return (T) aK(cls).invoke(null, eaG);
        } catch (InvocationTargetException e) {
            throw new NoAspectBoundException(cls.getName(), e);
        } catch (Exception e2) {
            throw new NoAspectBoundException(cls.getName(), e2);
        }
    }

    public static <T> T o(Class<T> cls, Object obj) throws NoAspectBoundException {
        try {
            return (T) aL(cls).invoke(null, obj);
        } catch (InvocationTargetException e) {
            throw new NoAspectBoundException(cls.getName(), e);
        } catch (Exception e2) {
            throw new NoAspectBoundException(cls.getName(), e2);
        }
    }

    public static <T> T k(Class<T> cls, Class<?> cls2) throws NoAspectBoundException {
        try {
            return (T) aM(cls).invoke(null, cls2);
        } catch (InvocationTargetException e) {
            throw new NoAspectBoundException(cls.getName(), e);
        } catch (Exception e2) {
            throw new NoAspectBoundException(cls.getName(), e2);
        }
    }

    public static boolean aJ(Class<?> cls) throws NoAspectBoundException {
        try {
            return ((Boolean) aN(cls).invoke(null, eaG)).booleanValue();
        } catch (Exception unused) {
            return false;
        }
    }

    public static boolean p(Class<?> cls, Object obj) throws NoAspectBoundException {
        try {
            return ((Boolean) aO(cls).invoke(null, obj)).booleanValue();
        } catch (Exception unused) {
            return false;
        }
    }

    public static boolean l(Class<?> cls, Class<?> cls2) throws NoAspectBoundException {
        try {
            return ((Boolean) aP(cls).invoke(null, cls2)).booleanValue();
        } catch (Exception unused) {
            return false;
        }
    }

    private static Method aK(Class<?> cls) throws NoSuchMethodException {
        return a(cls.getDeclaredMethod(eaH, eaD), cls);
    }

    private static Method aL(Class<?> cls) throws NoSuchMethodException {
        return a(cls.getDeclaredMethod(eaH, eaE), cls);
    }

    private static Method aM(Class<?> cls) throws NoSuchMethodException {
        return a(cls.getDeclaredMethod(eaH, eaF), cls);
    }

    private static Method a(Method method, Class<?> cls) throws NoSuchMethodException {
        method.setAccessible(true);
        if (method.isAccessible() && Modifier.isPublic(method.getModifiers()) && Modifier.isStatic(method.getModifiers())) {
            return method;
        }
        throw new NoSuchMethodException(cls.getName() + ".aspectOf(..) is not accessible public static");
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
        throw new NoSuchMethodException(cls.getName() + ".hasAspect(..) is not accessible public static");
    }
}
