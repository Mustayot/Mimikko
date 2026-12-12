/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.clb
 * 原始类名 : Util
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/clb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.sonic.sdk.SonicSession;

/* compiled from: Util.java */
/* loaded from: classes3.dex */
public final class Util {
    private static a efT = null;
    private static boolean efU = false;

    private clb() {
    }

    public static String pN(String str) {
        if (str == null) {
            throw new IllegalArgumentException("null input");
        }
        try {
            return System.getProperty(str);
        } catch (SecurityException unused) {
            return null;
        }
    }

    public static boolean pO(String str) {
        String pN = pN(str);
        if (pN == null) {
            return false;
        }
        return pN.equalsIgnoreCase(SonicSession.OFFLINE_MODE_TRUE);
    }

    /* compiled from: Util.java */
    private static final class R extends SecurityManager {
        private a() {
        }

        @Override // java.lang.SecurityManager
        protected Class<?>[] getClassContext() {
            return super.getClassContext();
        }
    }

    private static a baO() {
        if (efT != null) {
            return efT;
        }
        if (efU) {
            return null;
        }
        efT = baP();
        efU = true;
        return efT;
    }

    private static a baP() {
        try {
            return new R();
        } catch (SecurityException unused) {
            return null;
        }
    }

    public static Class<?> baQ() {
        int i;
        a baO = baO();
        if (baO == null) {
            return null;
        }
        Class<?>[] classContext = baO.getClassContext();
        String name = clb.class.getName();
        int i2 = 0;
        while (i2 < classContext.length && !name.equals(classContext[i2].getName())) {
            i2++;
        }
        if (i2 >= classContext.length || (i = i2 + 2) >= classContext.length) {
            throw new IllegalStateException("Failed to find org.slf4j.helpers.Util or its caller in the stack; this should not happen");
        }
        return classContext[i];
    }

    public static final void l(String str, Throwable th) {
        System.err.println(str);
        System.err.println("Reported exception:");
        th.printStackTrace();
    }

    public static final void pP(String str) {
        System.err.println("SLF4J: " + str);
    }
}
