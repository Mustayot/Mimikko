/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ckz
 * 原始类名 : SubstituteLogger
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ckz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Queue;

/* compiled from: SubstituteLogger.java */
/* loaded from: classes3.dex */
public class SubstituteLogger implements Logger {
    private volatile ckk efL;
    private Boolean efM;
    private Method efN;
    private org.slf4j.event.b efO;
    private final boolean efP;
    private Queue<org.slf4j.event.d> efu;
    private final String name;

    public ckz(String str, Queue<org.slf4j.event.d> queue, boolean z) {
        this.name = str;
        this.efu = queue;
        this.efP = z;
    }

    @Override // def.ckk
    public String getName() {
        return this.name;
    }

    @Override // def.ckk
    public boolean isTraceEnabled() {
        return baG().isTraceEnabled();
    }

    @Override // def.ckk
    public void trace(String str) {
        baG().trace(str);
    }

    @Override // def.ckk
    public void trace(String str, Object obj) {
        baG().trace(str, obj);
    }

    @Override // def.ckk
    public void trace(String str, Object obj, Object obj2) {
        baG().trace(str, obj, obj2);
    }

    @Override // def.ckk
    public void trace(String str, Object... objArr) {
        baG().trace(str, objArr);
    }

    @Override // def.ckk
    public void trace(String str, Throwable th) {
        baG().trace(str, th);
    }

    @Override // def.ckk
    public boolean isTraceEnabled(ckn cknVar) {
        return baG().isTraceEnabled(cknVar);
    }

    @Override // def.ckk
    public void trace(ckn cknVar, String str) {
        baG().trace(cknVar, str);
    }

    @Override // def.ckk
    public void trace(ckn cknVar, String str, Object obj) {
        baG().trace(cknVar, str, obj);
    }

    @Override // def.ckk
    public void trace(ckn cknVar, String str, Object obj, Object obj2) {
        baG().trace(cknVar, str, obj, obj2);
    }

    @Override // def.ckk
    public void trace(ckn cknVar, String str, Object... objArr) {
        baG().trace(cknVar, str, objArr);
    }

    @Override // def.ckk
    public void trace(ckn cknVar, String str, Throwable th) {
        baG().trace(cknVar, str, th);
    }

    @Override // def.ckk
    public boolean isDebugEnabled() {
        return baG().isDebugEnabled();
    }

    @Override // def.ckk
    public void debug(String str) {
        baG().debug(str);
    }

    @Override // def.ckk
    public void debug(String str, Object obj) {
        baG().debug(str, obj);
    }

    @Override // def.ckk
    public void debug(String str, Object obj, Object obj2) {
        baG().debug(str, obj, obj2);
    }

    @Override // def.ckk
    public void debug(String str, Object... objArr) {
        baG().debug(str, objArr);
    }

    @Override // def.ckk
    public void debug(String str, Throwable th) {
        baG().debug(str, th);
    }

    @Override // def.ckk
    public boolean isDebugEnabled(ckn cknVar) {
        return baG().isDebugEnabled(cknVar);
    }

    @Override // def.ckk
    public void debug(ckn cknVar, String str) {
        baG().debug(cknVar, str);
    }

    @Override // def.ckk
    public void debug(ckn cknVar, String str, Object obj) {
        baG().debug(cknVar, str, obj);
    }

    @Override // def.ckk
    public void debug(ckn cknVar, String str, Object obj, Object obj2) {
        baG().debug(cknVar, str, obj, obj2);
    }

    @Override // def.ckk
    public void debug(ckn cknVar, String str, Object... objArr) {
        baG().debug(cknVar, str, objArr);
    }

    @Override // def.ckk
    public void debug(ckn cknVar, String str, Throwable th) {
        baG().debug(cknVar, str, th);
    }

    @Override // def.ckk
    public boolean isInfoEnabled() {
        return baG().isInfoEnabled();
    }

    @Override // def.ckk
    public void info(String str) {
        baG().info(str);
    }

    @Override // def.ckk
    public void info(String str, Object obj) {
        baG().info(str, obj);
    }

    @Override // def.ckk
    public void info(String str, Object obj, Object obj2) {
        baG().info(str, obj, obj2);
    }

    @Override // def.ckk
    public void info(String str, Object... objArr) {
        baG().info(str, objArr);
    }

    @Override // def.ckk
    public void info(String str, Throwable th) {
        baG().info(str, th);
    }

    @Override // def.ckk
    public boolean isInfoEnabled(ckn cknVar) {
        return baG().isInfoEnabled(cknVar);
    }

    @Override // def.ckk
    public void info(ckn cknVar, String str) {
        baG().info(cknVar, str);
    }

    @Override // def.ckk
    public void info(ckn cknVar, String str, Object obj) {
        baG().info(cknVar, str, obj);
    }

    @Override // def.ckk
    public void info(ckn cknVar, String str, Object obj, Object obj2) {
        baG().info(cknVar, str, obj, obj2);
    }

    @Override // def.ckk
    public void info(ckn cknVar, String str, Object... objArr) {
        baG().info(cknVar, str, objArr);
    }

    @Override // def.ckk
    public void info(ckn cknVar, String str, Throwable th) {
        baG().info(cknVar, str, th);
    }

    @Override // def.ckk
    public boolean isWarnEnabled() {
        return baG().isWarnEnabled();
    }

    @Override // def.ckk
    public void warn(String str) {
        baG().warn(str);
    }

    @Override // def.ckk
    public void warn(String str, Object obj) {
        baG().warn(str, obj);
    }

    @Override // def.ckk
    public void warn(String str, Object obj, Object obj2) {
        baG().warn(str, obj, obj2);
    }

    @Override // def.ckk
    public void warn(String str, Object... objArr) {
        baG().warn(str, objArr);
    }

    @Override // def.ckk
    public void warn(String str, Throwable th) {
        baG().warn(str, th);
    }

    @Override // def.ckk
    public boolean isWarnEnabled(ckn cknVar) {
        return baG().isWarnEnabled(cknVar);
    }

    @Override // def.ckk
    public void warn(ckn cknVar, String str) {
        baG().warn(cknVar, str);
    }

    @Override // def.ckk
    public void warn(ckn cknVar, String str, Object obj) {
        baG().warn(cknVar, str, obj);
    }

    @Override // def.ckk
    public void warn(ckn cknVar, String str, Object obj, Object obj2) {
        baG().warn(cknVar, str, obj, obj2);
    }

    @Override // def.ckk
    public void warn(ckn cknVar, String str, Object... objArr) {
        baG().warn(cknVar, str, objArr);
    }

    @Override // def.ckk
    public void warn(ckn cknVar, String str, Throwable th) {
        baG().warn(cknVar, str, th);
    }

    @Override // def.ckk
    public boolean isErrorEnabled() {
        return baG().isErrorEnabled();
    }

    @Override // def.ckk
    public void error(String str) {
        baG().error(str);
    }

    @Override // def.ckk
    public void error(String str, Object obj) {
        baG().error(str, obj);
    }

    @Override // def.ckk
    public void error(String str, Object obj, Object obj2) {
        baG().error(str, obj, obj2);
    }

    @Override // def.ckk
    public void error(String str, Object... objArr) {
        baG().error(str, objArr);
    }

    @Override // def.ckk
    public void error(String str, Throwable th) {
        baG().error(str, th);
    }

    @Override // def.ckk
    public boolean isErrorEnabled(ckn cknVar) {
        return baG().isErrorEnabled(cknVar);
    }

    @Override // def.ckk
    public void error(ckn cknVar, String str) {
        baG().error(cknVar, str);
    }

    @Override // def.ckk
    public void error(ckn cknVar, String str, Object obj) {
        baG().error(cknVar, str, obj);
    }

    @Override // def.ckk
    public void error(ckn cknVar, String str, Object obj, Object obj2) {
        baG().error(cknVar, str, obj, obj2);
    }

    @Override // def.ckk
    public void error(ckn cknVar, String str, Object... objArr) {
        baG().error(cknVar, str, objArr);
    }

    @Override // def.ckk
    public void error(ckn cknVar, String str, Throwable th) {
        baG().error(cknVar, str, th);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return obj != null && getClass() == obj.getClass() && this.name.equals(((ckz) obj).name);
    }

    public int hashCode() {
        return this.name.hashCode();
    }

    ckk baG() {
        if (this.efL != null) {
            return this.efL;
        }
        if (this.efP) {
            return ckv.NOP_LOGGER;
        }
        return baH();
    }

    private ckk baH() {
        if (this.efO == null) {
            this.efO = new org.slf4j.event.b(this, this.efu);
        }
        return this.efO;
    }

    public void a(ckk ckkVar) {
        this.efL = ckkVar;
    }

    public boolean baI() {
        if (this.efM != null) {
            return this.efM.booleanValue();
        }
        try {
            this.efN = this.efL.getClass().getMethod("log", org.slf4j.event.c.class);
            this.efM = Boolean.TRUE;
        } catch (NoSuchMethodException unused) {
            this.efM = Boolean.FALSE;
        }
        return this.efM.booleanValue();
    }

    public void a(org.slf4j.event.c cVar) {
        if (baI()) {
            try {
                this.efN.invoke(this.efL, cVar);
            } catch (IllegalAccessException | IllegalArgumentException | InvocationTargetException unused) {
            }
        }
    }

    public boolean baJ() {
        return this.efL == null;
    }

    public boolean baK() {
        return this.efL instanceof NOPLogger;
    }
}
