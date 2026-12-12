/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bzs
 * 原始类名 : Intrinsics
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bzs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Arrays;
import java.util.List;

/* compiled from: Intrinsics.java */
/* loaded from: classes3.dex */
public class Intrinsics {
    public static int compare(int i, int i2) {
        if (i < i2) {
            return -1;
        }
        return i == i2 ? 0 : 1;
    }

    public static int compare(long j, long j2) {
        if (j < j2) {
            return -1;
        }
        return j == j2 ? 0 : 1;
    }

    private bzs() {
    }

    public static String h(String str, Object obj) {
        return str + obj;
    }

    public static void da(Object obj) {
        if (obj == null) {
            aPe();
        }
    }

    public static void b(Object obj, String str) {
        if (obj == null) {
            nb(str);
        }
    }

    public static void aPe() {
        throw ((kotlin.i) P(new kotlin.i()));
    }

    public static void nb(String str) {
        throw ((kotlin.i) P(new kotlin.i(str)));
    }

    public static void nc(String str) {
        throw ((kotlin.ap) P(new kotlin.ap(str)));
    }

    public static void nd(String str) {
        nc("lateinit property " + str + " has not been initialized");
    }

    public static void aPf() {
        throw ((AssertionError) P(new AssertionError()));
    }

    public static void ne(String str) {
        throw ((AssertionError) P(new AssertionError(str)));
    }

    public static void aPg() {
        throw ((IllegalArgumentException) P(new IllegalArgumentException()));
    }

    public static void nf(String str) {
        throw ((IllegalArgumentException) P(new IllegalArgumentException(str)));
    }

    public static void aPh() {
        throw ((IllegalStateException) P(new IllegalStateException()));
    }

    public static void ng(String str) {
        throw ((IllegalStateException) P(new IllegalStateException(str)));
    }

    public static void f(Object obj, String str) {
        if (obj != null) {
            return;
        }
        throw ((IllegalStateException) P(new IllegalStateException(str + " must not be null")));
    }

    public static void g(Object obj, String str) {
        if (obj == null) {
            throw ((IllegalStateException) P(new IllegalStateException(str)));
        }
    }

    public static void a(Object obj, String str, String str2) {
        if (obj != null) {
            return;
        }
        throw ((IllegalStateException) P(new IllegalStateException("Method specified as non-null returned null: " + str + "." + str2)));
    }

    public static void h(Object obj, String str) {
        if (obj == null) {
            throw ((IllegalStateException) P(new IllegalStateException(str)));
        }
    }

    public static void b(Object obj, String str, String str2) {
        if (obj != null) {
            return;
        }
        throw ((IllegalStateException) P(new IllegalStateException("Field specified as non-null is null: " + str + "." + str2)));
    }

    public static void i(Object obj, String str) {
        if (obj == null) {
            throw ((IllegalStateException) P(new IllegalStateException(str)));
        }
    }

    public static void j(Object obj, String str) {
        if (obj == null) {
            nh(str);
        }
    }

    public static void k(Object obj, String str) {
        if (obj == null) {
            throw ((IllegalArgumentException) P(new IllegalArgumentException(str)));
        }
    }

    private static void nh(String str) {
        StackTraceElement stackTraceElement = Thread.currentThread().getStackTrace()[3];
        throw ((IllegalArgumentException) P(new IllegalArgumentException("Parameter specified as non-null is null: method " + stackTraceElement.getClassName() + "." + stackTraceElement.getMethodName() + ", parameter " + str)));
    }

    public static boolean n(Object obj, Object obj2) {
        if (obj == null) {
            return obj2 == null;
        }
        return obj.equals(obj2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static boolean a(Double d, Double d2) {
        if (d == null) {
            if (d2 != null) {
                return false;
            }
        } else if (d2 == null || d.doubleValue() != d2.doubleValue()) {
            return false;
        }
        return true;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static boolean a(Double d, double d2) {
        return d != null && d.doubleValue() == d2;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static boolean a(double d, Double d2) {
        return d2 != null && d == d2.doubleValue();
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static boolean a(Float f, Float f2) {
        if (f == null) {
            if (f2 != null) {
                return false;
            }
        } else if (f2 == null || f.floatValue() != f2.floatValue()) {
            return false;
        }
        return true;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static boolean a(Float f, float f2) {
        return f != null && f.floatValue() == f2;
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    public static boolean a(float f, Float f2) {
        return f2 != null && f == f2.floatValue();
    }

    public static void aPi() {
        ni("This function has a reified type parameter and thus can only be inlined at compilation time, not called directly.");
    }

    public static void ni(String str) {
        throw new UnsupportedOperationException(str);
    }

    public static void C(int i, String str) {
        aPi();
    }

    public static void g(int i, String str, String str2) {
        ni(str2);
    }

    public static void aPj() {
        aPi();
    }

    public static void nj(String str) {
        ni(str);
    }

    public static void nk(String str) throws ClassNotFoundException {
        String replace = str.replace('/', '.');
        try {
            Class.forName(replace);
        } catch (ClassNotFoundException e) {
            throw ((ClassNotFoundException) P(new ClassNotFoundException("Class " + replace + " is not found. Please update the Kotlin runtime to the latest version", e)));
        }
    }

    public static void ay(String str, String str2) throws ClassNotFoundException {
        String replace = str.replace('/', '.');
        try {
            Class.forName(replace);
        } catch (ClassNotFoundException e) {
            throw ((ClassNotFoundException) P(new ClassNotFoundException("Class " + replace + " is not found: this code requires the Kotlin runtime of version at least " + str2, e)));
        }
    }

    private static <T extends Throwable> T P(T t) {
        return (T) a(t, bzs.class.getName());
    }

    static <T extends Throwable> T a(T t, String str) {
        StackTraceElement[] stackTrace = t.getStackTrace();
        int length = stackTrace.length;
        int i = -1;
        for (int i2 = 0; i2 < length; i2++) {
            if (str.equals(stackTrace[i2].getClassName())) {
                i = i2;
            }
        }
        List subList = Arrays.asList(stackTrace).subList(i + 1, length);
        t.setStackTrace((StackTraceElement[]) subList.toArray(new StackTraceElement[subList.size()]));
        return t;
    }
}
