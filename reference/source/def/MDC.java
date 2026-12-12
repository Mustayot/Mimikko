/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ckm
 * 原始类名 : MDC
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ckm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.Closeable;
import java.util.Map;

/* compiled from: MDC.java */
/* loaded from: classes3.dex */
public class MDC {
    static final String efj = "http://www.slf4j.org/codes.html#null_MDCA";
    static final String efk = "http://www.slf4j.org/codes.html#no_static_mdc_binder";
    static clj efl;

    /* compiled from: MDC.java */
    public static class R implements Closeable {
        private final String key;

        private a(String str) {
            this.key = str;
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            ckm.remove(this.key);
        }
    }

    private ckm() {
    }

    private static clj bav() throws NoClassDefFoundError {
        try {
            return clf.baU().baV();
        } catch (NoSuchMethodError unused) {
            return clf.egc.baV();
        }
    }

    static {
        try {
            efl = bav();
        } catch (Exception e) {
            clb.l("MDC binding unsuccessful.", e);
        } catch (NoClassDefFoundError e2) {
            efl = new NOPMDCAdapter();
            String message = e2.getMessage();
            if (message != null && message.contains("StaticMDCBinder")) {
                clb.pP("Failed to load class \"org.slf4j.impl.StaticMDCBinder\".");
                clb.pP("Defaulting to no-operation MDCAdapter implementation.");
                clb.pP("See http://www.slf4j.org/codes.html#no_static_mdc_binder for further details.");
                return;
            }
            throw e2;
        }
    }

    public static void put(String str, String str2) throws IllegalArgumentException {
        if (str == null) {
            throw new IllegalArgumentException("key parameter cannot be null");
        }
        if (efl == null) {
            throw new IllegalStateException("MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA");
        }
        efl.put(str, str2);
    }

    public static a aX(String str, String str2) throws IllegalArgumentException {
        put(str, str2);
        return new R(str);
    }

    public static String get(String str) throws IllegalArgumentException {
        if (str == null) {
            throw new IllegalArgumentException("key parameter cannot be null");
        }
        if (efl == null) {
            throw new IllegalStateException("MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA");
        }
        return efl.get(str);
    }

    public static void remove(String str) throws IllegalArgumentException {
        if (str == null) {
            throw new IllegalArgumentException("key parameter cannot be null");
        }
        if (efl == null) {
            throw new IllegalStateException("MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA");
        }
        efl.remove(str);
    }

    public static void clear() {
        if (efl == null) {
            throw new IllegalStateException("MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA");
        }
        efl.clear();
    }

    public static Map<String, String> baw() {
        if (efl == null) {
            throw new IllegalStateException("MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA");
        }
        return efl.baw();
    }

    public static void O(Map<String, String> map) {
        if (efl == null) {
            throw new IllegalStateException("MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA");
        }
        efl.O(map);
    }

    public static clj bax() {
        return efl;
    }
}
