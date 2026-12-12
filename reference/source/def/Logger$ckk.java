/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ckk
 * 原始类名 : Logger
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ckk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Logger.java */
/* loaded from: classes3.dex */
public interface Logger {
    public static final String eeM = "ROOT";

    void debug(ckn cknVar, String str);

    void debug(ckn cknVar, String str, Object obj);

    void debug(ckn cknVar, String str, Object obj, Object obj2);

    void debug(ckn cknVar, String str, Throwable th);

    void debug(ckn cknVar, String str, Object... objArr);

    void debug(String str);

    void debug(String str, Object obj);

    void debug(String str, Object obj, Object obj2);

    void debug(String str, Throwable th);

    void debug(String str, Object... objArr);

    void error(ckn cknVar, String str);

    void error(ckn cknVar, String str, Object obj);

    void error(ckn cknVar, String str, Object obj, Object obj2);

    void error(ckn cknVar, String str, Throwable th);

    void error(ckn cknVar, String str, Object... objArr);

    void error(String str);

    void error(String str, Object obj);

    void error(String str, Object obj, Object obj2);

    void error(String str, Throwable th);

    void error(String str, Object... objArr);

    String getName();

    void info(ckn cknVar, String str);

    void info(ckn cknVar, String str, Object obj);

    void info(ckn cknVar, String str, Object obj, Object obj2);

    void info(ckn cknVar, String str, Throwable th);

    void info(ckn cknVar, String str, Object... objArr);

    void info(String str);

    void info(String str, Object obj);

    void info(String str, Object obj, Object obj2);

    void info(String str, Throwable th);

    void info(String str, Object... objArr);

    boolean isDebugEnabled();

    boolean isDebugEnabled(ckn cknVar);

    boolean isErrorEnabled();

    boolean isErrorEnabled(ckn cknVar);

    boolean isInfoEnabled();

    boolean isInfoEnabled(ckn cknVar);

    boolean isTraceEnabled();

    boolean isTraceEnabled(ckn cknVar);

    boolean isWarnEnabled();

    boolean isWarnEnabled(ckn cknVar);

    void trace(ckn cknVar, String str);

    void trace(ckn cknVar, String str, Object obj);

    void trace(ckn cknVar, String str, Object obj, Object obj2);

    void trace(ckn cknVar, String str, Throwable th);

    void trace(ckn cknVar, String str, Object... objArr);

    void trace(String str);

    void trace(String str, Object obj);

    void trace(String str, Object obj, Object obj2);

    void trace(String str, Throwable th);

    void trace(String str, Object... objArr);

    void warn(ckn cknVar, String str);

    void warn(ckn cknVar, String str, Object obj);

    void warn(ckn cknVar, String str, Object obj, Object obj2);

    void warn(ckn cknVar, String str, Throwable th);

    void warn(ckn cknVar, String str, Object... objArr);

    void warn(String str);

    void warn(String str, Object obj);

    void warn(String str, Object obj, Object obj2);

    void warn(String str, Throwable th);

    void warn(String str, Object... objArr);
}
