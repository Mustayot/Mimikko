/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.clc
 * 原始类名 : AndroidLoggerAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/clc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.Log;

/* compiled from: AndroidLoggerAdapter.java */
/* loaded from: classes3.dex */
class AndroidLoggerAdapter extends MarkerIgnoringBase {
    private static final long serialVersionUID = -1227274521521287937L;

    clc(String str) {
        this.name = str;
    }

    @Override // def.ckk
    public boolean isTraceEnabled() {
        return sS(2);
    }

    @Override // def.ckk
    public void trace(String str) {
        log(2, str, null);
    }

    @Override // def.ckk
    public void trace(String str, Object obj) {
        b(2, str, obj);
    }

    @Override // def.ckk
    public void trace(String str, Object obj, Object obj2) {
        b(2, str, obj, obj2);
    }

    @Override // def.ckk
    public void trace(String str, Object... objArr) {
        b(2, str, objArr);
    }

    @Override // def.ckk
    public void trace(String str, Throwable th) {
        log(2, str, th);
    }

    @Override // def.ckk
    public boolean isDebugEnabled() {
        return sS(3);
    }

    @Override // def.ckk
    public void debug(String str) {
        log(3, str, null);
    }

    @Override // def.ckk
    public void debug(String str, Object obj) {
        b(3, str, obj);
    }

    @Override // def.ckk
    public void debug(String str, Object obj, Object obj2) {
        b(3, str, obj, obj2);
    }

    @Override // def.ckk
    public void debug(String str, Object... objArr) {
        b(3, str, objArr);
    }

    @Override // def.ckk
    public void debug(String str, Throwable th) {
        log(2, str, th);
    }

    @Override // def.ckk
    public boolean isInfoEnabled() {
        return sS(4);
    }

    @Override // def.ckk
    public void info(String str) {
        log(4, str, null);
    }

    @Override // def.ckk
    public void info(String str, Object obj) {
        b(4, str, obj);
    }

    @Override // def.ckk
    public void info(String str, Object obj, Object obj2) {
        b(4, str, obj, obj2);
    }

    @Override // def.ckk
    public void info(String str, Object... objArr) {
        b(4, str, objArr);
    }

    @Override // def.ckk
    public void info(String str, Throwable th) {
        log(4, str, th);
    }

    @Override // def.ckk
    public boolean isWarnEnabled() {
        return sS(5);
    }

    @Override // def.ckk
    public void warn(String str) {
        log(5, str, null);
    }

    @Override // def.ckk
    public void warn(String str, Object obj) {
        b(5, str, obj);
    }

    @Override // def.ckk
    public void warn(String str, Object obj, Object obj2) {
        b(5, str, obj, obj2);
    }

    @Override // def.ckk
    public void warn(String str, Object... objArr) {
        b(5, str, objArr);
    }

    @Override // def.ckk
    public void warn(String str, Throwable th) {
        log(5, str, th);
    }

    @Override // def.ckk
    public boolean isErrorEnabled() {
        return sS(6);
    }

    @Override // def.ckk
    public void error(String str) {
        log(6, str, null);
    }

    @Override // def.ckk
    public void error(String str, Object obj) {
        b(6, str, obj);
    }

    @Override // def.ckk
    public void error(String str, Object obj, Object obj2) {
        b(6, str, obj, obj2);
    }

    @Override // def.ckk
    public void error(String str, Object... objArr) {
        b(6, str, objArr);
    }

    @Override // def.ckk
    public void error(String str, Throwable th) {
        log(6, str, th);
    }

    private void b(int i, String str, Object... objArr) {
        if (sS(i)) {
            cks p = cku.p(str, objArr);
            a(i, p.getMessage(), p.getThrowable());
        }
    }

    private void log(int i, String str, Throwable th) {
        if (sS(i)) {
            a(i, str, th);
        }
    }

    private boolean sS(int i) {
        return Log.isLoggable(this.name, i);
    }

    private void a(int i, String str, Throwable th) {
        if (th != null) {
            str = str + '\n' + Log.getStackTraceString(th);
        }
        Log.println(i, this.name, str);
    }
}
