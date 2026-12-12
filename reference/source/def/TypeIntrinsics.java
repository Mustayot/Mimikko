/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cax
 * 原始类名 : TypeIntrinsics
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cax.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.cbe;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.Map;
import java.util.Set;

/* compiled from: TypeIntrinsics.java */
/* loaded from: classes3.dex */
public class TypeIntrinsics {
    private static <T extends Throwable> T P(T t) {
        return (T) bzs.a(t, cax.class.getName());
    }

    public static void l(Object obj, String str) {
        nl((obj == null ? "null" : obj.getClass().getName()) + " cannot be cast to " + str);
    }

    public static void nl(String str) {
        throw a(new ClassCastException(str));
    }

    public static ClassCastException a(ClassCastException classCastException) {
        throw ((ClassCastException) P(classCastException));
    }

    public static boolean df(Object obj) {
        return (obj instanceof Iterator) && (!(obj instanceof cay) || (obj instanceof cbb));
    }

    public static Iterator dg(Object obj) {
        if ((obj instanceof cay) && !(obj instanceof cbb)) {
            l(obj, "kotlin.collections.MutableIterator");
        }
        return dh(obj);
    }

    public static Iterator m(Object obj, String str) {
        if ((obj instanceof cay) && !(obj instanceof cbb)) {
            nl(str);
        }
        return dh(obj);
    }

    public static Iterator dh(Object obj) {
        try {
            return (Iterator) obj;
        } catch (ClassCastException e) {
            throw a(e);
        }
    }

    public static boolean di(Object obj) {
        return (obj instanceof ListIterator) && (!(obj instanceof cay) || (obj instanceof cbd));
    }

    public static ListIterator dj(Object obj) {
        if ((obj instanceof cay) && !(obj instanceof cbd)) {
            l(obj, "kotlin.collections.MutableListIterator");
        }
        return dk(obj);
    }

    public static ListIterator n(Object obj, String str) {
        if ((obj instanceof cay) && !(obj instanceof cbd)) {
            nl(str);
        }
        return dk(obj);
    }

    public static ListIterator dk(Object obj) {
        try {
            return (ListIterator) obj;
        } catch (ClassCastException e) {
            throw a(e);
        }
    }

    public static boolean dl(Object obj) {
        return (obj instanceof Iterable) && (!(obj instanceof cay) || (obj instanceof cba));
    }

    public static Iterable dm(Object obj) {
        if ((obj instanceof cay) && !(obj instanceof cba)) {
            l(obj, "kotlin.collections.MutableIterable");
        }
        return dn(obj);
    }

    public static Iterable o(Object obj, String str) {
        if ((obj instanceof cay) && !(obj instanceof cba)) {
            nl(str);
        }
        return dn(obj);
    }

    public static Iterable dn(Object obj) {
        try {
            return (Iterable) obj;
        } catch (ClassCastException e) {
            throw a(e);
        }
    }

    /* renamed from: do, reason: not valid java name */
    public static boolean m378do(Object obj) {
        return (obj instanceof Collection) && (!(obj instanceof cay) || (obj instanceof caz));
    }

    public static Collection dp(Object obj) {
        if ((obj instanceof cay) && !(obj instanceof caz)) {
            l(obj, "kotlin.collections.MutableCollection");
        }
        return dq(obj);
    }

    public static Collection p(Object obj, String str) {
        if ((obj instanceof cay) && !(obj instanceof caz)) {
            nl(str);
        }
        return dq(obj);
    }

    public static Collection dq(Object obj) {
        try {
            return (Collection) obj;
        } catch (ClassCastException e) {
            throw a(e);
        }
    }

    public static boolean dr(Object obj) {
        return (obj instanceof List) && (!(obj instanceof cay) || (obj instanceof cbc));
    }

    public static List ds(Object obj) {
        if ((obj instanceof cay) && !(obj instanceof cbc)) {
            l(obj, "kotlin.collections.MutableList");
        }
        return dt(obj);
    }

    public static List q(Object obj, String str) {
        if ((obj instanceof cay) && !(obj instanceof cbc)) {
            nl(str);
        }
        return dt(obj);
    }

    public static List dt(Object obj) {
        try {
            return (List) obj;
        } catch (ClassCastException e) {
            throw a(e);
        }
    }

    public static boolean du(Object obj) {
        return (obj instanceof Set) && (!(obj instanceof cay) || (obj instanceof cbf));
    }

    public static Set dv(Object obj) {
        if ((obj instanceof cay) && !(obj instanceof cbf)) {
            l(obj, "kotlin.collections.MutableSet");
        }
        return dw(obj);
    }

    public static Set r(Object obj, String str) {
        if ((obj instanceof cay) && !(obj instanceof cbf)) {
            nl(str);
        }
        return dw(obj);
    }

    public static Set dw(Object obj) {
        try {
            return (Set) obj;
        } catch (ClassCastException e) {
            throw a(e);
        }
    }

    public static boolean dx(Object obj) {
        return (obj instanceof Map) && (!(obj instanceof cay) || (obj instanceof cbe));
    }

    public static Map dy(Object obj) {
        if ((obj instanceof cay) && !(obj instanceof cbe)) {
            l(obj, "kotlin.collections.MutableMap");
        }
        return dz(obj);
    }

    public static Map s(Object obj, String str) {
        if ((obj instanceof cay) && !(obj instanceof cbe)) {
            nl(str);
        }
        return dz(obj);
    }

    public static Map dz(Object obj) {
        try {
            return (Map) obj;
        } catch (ClassCastException e) {
            throw a(e);
        }
    }

    public static boolean dA(Object obj) {
        return (obj instanceof Map.Entry) && (!(obj instanceof cay) || (obj instanceof cbe.a));
    }

    public static Map.Entry dB(Object obj) {
        if ((obj instanceof cay) && !(obj instanceof cbe.a)) {
            l(obj, "kotlin.collections.MutableMap.MutableEntry");
        }
        return dC(obj);
    }

    public static Map.Entry t(Object obj, String str) {
        if ((obj instanceof cay) && !(obj instanceof cbe.a)) {
            nl(str);
        }
        return dC(obj);
    }

    public static Map.Entry dC(Object obj) {
        try {
            return (Map.Entry) obj;
        } catch (ClassCastException e) {
            throw a(e);
        }
    }

    public static int dD(Object obj) {
        if (obj instanceof FunctionBase) {
            return ((bzl) obj).getArity();
        }
        if (obj instanceof bxo) {
            return 0;
        }
        if (obj instanceof bxp) {
            return 1;
        }
        if (obj instanceof bya) {
            return 2;
        }
        if (obj instanceof bye) {
            return 3;
        }
        if (obj instanceof byf) {
            return 4;
        }
        if (obj instanceof byg) {
            return 5;
        }
        if (obj instanceof byh) {
            return 6;
        }
        if (obj instanceof byi) {
            return 7;
        }
        if (obj instanceof byj) {
            return 8;
        }
        if (obj instanceof byk) {
            return 9;
        }
        if (obj instanceof bxq) {
            return 10;
        }
        if (obj instanceof bxr) {
            return 11;
        }
        if (obj instanceof bxs) {
            return 12;
        }
        if (obj instanceof bxt) {
            return 13;
        }
        if (obj instanceof bxu) {
            return 14;
        }
        if (obj instanceof bxv) {
            return 15;
        }
        if (obj instanceof bxw) {
            return 16;
        }
        if (obj instanceof bxx) {
            return 17;
        }
        if (obj instanceof bxy) {
            return 18;
        }
        if (obj instanceof bxz) {
            return 19;
        }
        if (obj instanceof byb) {
            return 20;
        }
        if (obj instanceof byc) {
            return 21;
        }
        return obj instanceof byd ? 22 : -1;
    }

    public static boolean d(Object obj, int i) {
        return (obj instanceof kotlin.g) && dD(obj) == i;
    }

    public static Object e(Object obj, int i) {
        if (obj != null && !d(obj, i)) {
            l(obj, "kotlin.jvm.functions.Function" + i);
        }
        return obj;
    }

    public static Object a(Object obj, int i, String str) {
        if (obj != null && !d(obj, i)) {
            nl(str);
        }
        return obj;
    }
}
