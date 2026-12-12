/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ckl
 * 原始类名 : LoggerFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ckl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.concurrent.LinkedBlockingQueue;

/* compiled from: LoggerFactory.java */
/* loaded from: classes3.dex */
public final class LoggerFactory {
    static final int UNINITIALIZED = 0;
    static final String eeN = "http://www.slf4j.org/codes.html";
    static final String eeO = "http://www.slf4j.org/codes.html#StaticLoggerBinder";
    static final String eeP = "http://www.slf4j.org/codes.html#multiple_bindings";
    static final String eeQ = "http://www.slf4j.org/codes.html#null_LF";
    static final String eeR = "http://www.slf4j.org/codes.html#version_mismatch";
    static final String eeS = "http://www.slf4j.org/codes.html#substituteLogger";
    static final String eeT = "http://www.slf4j.org/codes.html#loggerNameMismatch";
    static final String eeU = "http://www.slf4j.org/codes.html#replay";
    static final String eeV = "http://www.slf4j.org/codes.html#unsuccessfulInit";
    static final String eeW = "org.slf4j.LoggerFactory could not be successfully initialized. See also http://www.slf4j.org/codes.html#unsuccessfulInit";
    static final int eeX = 1;
    static final int eeY = 2;
    static final int eeZ = 3;
    static final int efa = 4;
    static volatile int efb = 0;
    static final String eff = "java.vendor.url";
    static cla efc = new SubstituteLoggerFactory();
    static ckw efd = new NOPLoggerFactory();
    static final String efe = "slf4j.detectLoggerNameMismatch";
    static boolean efg = clb.pO(efe);
    private static final String[] efh = {"1.6", "1.7"};
    private static String efi = "org/slf4j/impl/StaticLoggerBinder.class";

    private ckl() {
    }

    static void reset() {
        efb = 0;
    }

    private static final void bam() {
        ban();
        if (efb == 3) {
            bar();
        }
    }

    private static boolean pL(String str) {
        if (str == null) {
            return false;
        }
        return str.contains("org/slf4j/impl/StaticLoggerBinder") || str.contains("org.slf4j.impl.StaticLoggerBinder");
    }

    private static final void ban() {
        Set<URL> set = null;
        try {
            if (!bat()) {
                set = bas();
                s(set);
            }
            cle.baR();
            efb = 3;
            t(set);
            bao();
            bap();
            efc.clear();
        } catch (Exception e) {
            U(e);
            throw new IllegalStateException("Unexpected initialization failure", e);
        } catch (NoClassDefFoundError e2) {
            if (pL(e2.getMessage())) {
                efb = 4;
                clb.pP("Failed to load class \"org.slf4j.impl.StaticLoggerBinder\".");
                clb.pP("Defaulting to no-operation (NOP) logger implementation");
                clb.pP("See http://www.slf4j.org/codes.html#StaticLoggerBinder for further details.");
                return;
            }
            U(e2);
            throw e2;
        } catch (NoSuchMethodError e3) {
            String message = e3.getMessage();
            if (message != null && message.contains("org.slf4j.impl.StaticLoggerBinder.getSingleton()")) {
                efb = 2;
                clb.pP("slf4j-api 1.6.x (or later) is incompatible with this binding.");
                clb.pP("Your binding is version 1.5.5 or earlier.");
                clb.pP("Upgrade your binding to version 1.6.x.");
            }
            throw e3;
        }
    }

    private static void bao() {
        synchronized (efc) {
            efc.baN();
            for (ckz ckzVar : efc.baL()) {
                ckzVar.a(pG(ckzVar.getName()));
            }
        }
    }

    static void U(Throwable th) {
        efb = 2;
        clb.l("Failed to instantiate SLF4J LoggerFactory", th);
    }

    private static void bap() {
        LinkedBlockingQueue<org.slf4j.event.d> baM = efc.baM();
        int size = baM.size();
        ArrayList<org.slf4j.event.d> arrayList = new ArrayList(128);
        int i = 0;
        while (baM.drainTo(arrayList, 128) != 0) {
            for (org.slf4j.event.d dVar : arrayList) {
                a(dVar);
                int i2 = i + 1;
                if (i == 0) {
                    a(dVar, size);
                }
                i = i2;
            }
            arrayList.clear();
        }
    }

    private static void a(org.slf4j.event.d dVar, int i) {
        if (dVar.baE().baI()) {
            tf(i);
        } else {
            if (dVar.baE().baK()) {
                return;
            }
            baq();
        }
    }

    private static void a(org.slf4j.event.d dVar) {
        if (dVar == null) {
            return;
        }
        ckz baE = dVar.baE();
        String name = baE.getName();
        if (baE.baJ()) {
            throw new IllegalStateException("Delegate logger cannot be null at this state.");
        }
        if (baE.baK()) {
            return;
        }
        if (baE.baI()) {
            baE.a(dVar);
        } else {
            clb.pP(name);
        }
    }

    private static void baq() {
        clb.pP("The following set of substitute loggers may have been accessed");
        clb.pP("during the initialization phase. Logging calls during this");
        clb.pP("phase were not honored. However, subsequent logging calls to these");
        clb.pP("loggers will work as normally expected.");
        clb.pP("See also http://www.slf4j.org/codes.html#substituteLogger");
    }

    private static void tf(int i) {
        clb.pP("A number (" + i + ") of logging calls during the initialization phase have been intercepted and are");
        clb.pP("now being replayed. These are subject to the filtering rules of the underlying logging system.");
        clb.pP("See also http://www.slf4j.org/codes.html#replay");
    }

    private static final void bar() {
        try {
            String str = cle.efZ;
            boolean z = false;
            for (String str2 : efh) {
                if (str.startsWith(str2)) {
                    z = true;
                }
            }
            if (z) {
                return;
            }
            clb.pP("The requested version " + str + " by your slf4j binding is not compatible with " + Arrays.asList(efh).toString());
            clb.pP("See http://www.slf4j.org/codes.html#version_mismatch for further details.");
        } catch (NoSuchFieldError unused) {
        } catch (Throwable th) {
            clb.l("Unexpected problem occured during version sanity check", th);
        }
    }

    static Set<URL> bas() {
        Enumeration<URL> resources;
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        try {
            ClassLoader classLoader = ckl.class.getClassLoader();
            if (classLoader == null) {
                resources = ClassLoader.getSystemResources(efi);
            } else {
                resources = classLoader.getResources(efi);
            }
            while (resources.hasMoreElements()) {
                linkedHashSet.add(resources.nextElement());
            }
        } catch (IOException e) {
            clb.l("Error getting resources from path", e);
        }
        return linkedHashSet;
    }

    private static boolean r(Set<URL> set) {
        return set.size() > 1;
    }

    private static void s(Set<URL> set) {
        if (r(set)) {
            clb.pP("Class path contains multiple SLF4J bindings.");
            Iterator<URL> it = set.iterator();
            while (it.hasNext()) {
                clb.pP("Found binding in [" + it.next() + "]");
            }
            clb.pP("See http://www.slf4j.org/codes.html#multiple_bindings for an explanation.");
        }
    }

    private static boolean bat() {
        String pN = clb.pN(eff);
        if (pN == null) {
            return false;
        }
        return pN.toLowerCase().contains("android");
    }

    private static void t(Set<URL> set) {
        if (set == null || !r(set)) {
            return;
        }
        clb.pP("Actual binding is of type [" + cle.baR().baT() + "]");
    }

    public static ckk pG(String str) {
        return bau().pG(str);
    }

    public static ckk bg(Class<?> cls) {
        Class<?> baQ;
        ckk pG = pG(cls.getName());
        if (efg && (baQ = clb.baQ()) != null && m(cls, baQ)) {
            clb.pP(String.format("Detected logger name mismatch. Given name: \"%s\"; computed name: \"%s\".", pG.getName(), baQ.getName()));
            clb.pP("See http://www.slf4j.org/codes.html#loggerNameMismatch for an explanation");
        }
        return pG;
    }

    private static boolean m(Class<?> cls, Class<?> cls2) {
        return !cls2.isAssignableFrom(cls);
    }

    public static cki bau() {
        if (efb == 0) {
            synchronized (ckl.class) {
                if (efb == 0) {
                    efb = 1;
                    bam();
                }
            }
        }
        switch (efb) {
            case 1:
                return efc;
            case 2:
                throw new IllegalStateException(eeW);
            case 3:
                return cle.baR().baS();
            case 4:
                return efd;
            default:
                throw new IllegalStateException("Unreachable code");
        }
    }
}
