/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.car
 * 原始类名 : Reflection
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/car.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Reflection.java */
/* loaded from: classes3.dex */
public class Reflection {
    private static final cas dPD;
    static final String dPE = " (Kotlin reflection is not available)";
    private static final kotlin.reflect.c[] dPF;

    static {
        cas casVar = null;
        try {
            casVar = (cas) Class.forName("kotlin.reflect.jvm.internal.ReflectionFactoryImpl").newInstance();
        } catch (ClassCastException | ClassNotFoundException | IllegalAccessException | InstantiationException unused) {
        }
        if (casVar == null) {
            casVar = new ReflectionFactory();
        }
        dPD = casVar;
        dPF = new kotlin.reflect.c[0];
    }

    public static kotlin.reflect.c aF(Class cls) {
        return dPD.aF(cls);
    }

    public static kotlin.reflect.c k(Class cls, String str) {
        return dPD.k(cls, str);
    }

    public static kotlin.reflect.e l(Class cls, String str) {
        return dPD.l(cls, str);
    }

    public static kotlin.reflect.c aG(Class cls) {
        return dPD.aG(cls);
    }

    public static kotlin.reflect.c m(Class cls, String str) {
        return dPD.m(cls, str);
    }

    public static kotlin.reflect.c[] c(Class[] clsArr) {
        int length = clsArr.length;
        if (length == 0) {
            return dPF;
        }
        kotlin.reflect.c[] cVarArr = new kotlin.reflect.c[length];
        for (int i = 0; i < length; i++) {
            cVarArr[i] = aG(clsArr[i]);
        }
        return cVarArr;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static String a(bzt bztVar) {
        return dPD.a(bztVar);
    }

    public static kotlin.reflect.f a(bzn bznVar) {
        return dPD.a(bznVar);
    }

    public static kotlin.reflect.l a(cak cakVar) {
        return dPD.a(cakVar);
    }

    public static kotlin.reflect.h a(cab cabVar) {
        return dPD.a(cabVar);
    }

    public static kotlin.reflect.m a(cam camVar) {
        return dPD.a(camVar);
    }

    public static kotlin.reflect.i a(cad cadVar) {
        return dPD.a(cadVar);
    }

    public static kotlin.reflect.n a(cao caoVar) {
        return dPD.a(caoVar);
    }

    public static kotlin.reflect.j a(caf cafVar) {
        return dPD.a(cafVar);
    }
}
