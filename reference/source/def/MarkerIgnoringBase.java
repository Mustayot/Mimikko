/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ckt
 * 原始类名 : MarkerIgnoringBase
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ckt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: MarkerIgnoringBase.java */
/* loaded from: classes3.dex */
public abstract class MarkerIgnoringBase extends NamedLoggerBase implements Logger {
    private static final long serialVersionUID = 9044267456635152283L;

    @Override // def.cky, def.ckk
    public /* bridge */ /* synthetic */ String getName() {
        return super.getName();
    }

    @Override // def.ckk
    public boolean isTraceEnabled(ckn cknVar) {
        return isTraceEnabled();
    }

    @Override // def.ckk
    public void trace(ckn cknVar, String str) {
        trace(str);
    }

    @Override // def.ckk
    public void trace(ckn cknVar, String str, Object obj) {
        trace(str, obj);
    }

    @Override // def.ckk
    public void trace(ckn cknVar, String str, Object obj, Object obj2) {
        trace(str, obj, obj2);
    }

    @Override // def.ckk
    public void trace(ckn cknVar, String str, Object... objArr) {
        trace(str, objArr);
    }

    @Override // def.ckk
    public void trace(ckn cknVar, String str, Throwable th) {
        trace(str, th);
    }

    @Override // def.ckk
    public boolean isDebugEnabled(ckn cknVar) {
        return isDebugEnabled();
    }

    @Override // def.ckk
    public void debug(ckn cknVar, String str) {
        debug(str);
    }

    @Override // def.ckk
    public void debug(ckn cknVar, String str, Object obj) {
        debug(str, obj);
    }

    @Override // def.ckk
    public void debug(ckn cknVar, String str, Object obj, Object obj2) {
        debug(str, obj, obj2);
    }

    @Override // def.ckk
    public void debug(ckn cknVar, String str, Object... objArr) {
        debug(str, objArr);
    }

    @Override // def.ckk
    public void debug(ckn cknVar, String str, Throwable th) {
        debug(str, th);
    }

    @Override // def.ckk
    public boolean isInfoEnabled(ckn cknVar) {
        return isInfoEnabled();
    }

    @Override // def.ckk
    public void info(ckn cknVar, String str) {
        info(str);
    }

    @Override // def.ckk
    public void info(ckn cknVar, String str, Object obj) {
        info(str, obj);
    }

    @Override // def.ckk
    public void info(ckn cknVar, String str, Object obj, Object obj2) {
        info(str, obj, obj2);
    }

    @Override // def.ckk
    public void info(ckn cknVar, String str, Object... objArr) {
        info(str, objArr);
    }

    @Override // def.ckk
    public void info(ckn cknVar, String str, Throwable th) {
        info(str, th);
    }

    @Override // def.ckk
    public boolean isWarnEnabled(ckn cknVar) {
        return isWarnEnabled();
    }

    @Override // def.ckk
    public void warn(ckn cknVar, String str) {
        warn(str);
    }

    @Override // def.ckk
    public void warn(ckn cknVar, String str, Object obj) {
        warn(str, obj);
    }

    @Override // def.ckk
    public void warn(ckn cknVar, String str, Object obj, Object obj2) {
        warn(str, obj, obj2);
    }

    @Override // def.ckk
    public void warn(ckn cknVar, String str, Object... objArr) {
        warn(str, objArr);
    }

    @Override // def.ckk
    public void warn(ckn cknVar, String str, Throwable th) {
        warn(str, th);
    }

    @Override // def.ckk
    public boolean isErrorEnabled(ckn cknVar) {
        return isErrorEnabled();
    }

    @Override // def.ckk
    public void error(ckn cknVar, String str) {
        error(str);
    }

    @Override // def.ckk
    public void error(ckn cknVar, String str, Object obj) {
        error(str, obj);
    }

    @Override // def.ckk
    public void error(ckn cknVar, String str, Object obj, Object obj2) {
        error(str, obj, obj2);
    }

    @Override // def.ckk
    public void error(ckn cknVar, String str, Object... objArr) {
        error(str, objArr);
    }

    @Override // def.ckk
    public void error(ckn cknVar, String str, Throwable th) {
        error(str, th);
    }

    public String toString() {
        return getClass().getName() + "(" + getName() + ")";
    }
}
