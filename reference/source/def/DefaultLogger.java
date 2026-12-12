/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gh
 * 原始类名 : DefaultLogger
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import android.util.Log;

/* compiled from: DefaultLogger.java */
/* loaded from: classes3.dex */
public class DefaultLogger implements ILogger {
    private static boolean mP = false;
    private static boolean mQ = false;
    private static boolean nH = false;
    private String mR;

    @Override // def.ft
    public void x(boolean z) {
        mP = z;
    }

    @Override // def.ft
    public void y(boolean z) {
        mQ = z;
    }

    public void z(boolean z) {
        nH = z;
    }

    public gh() {
        this.mR = gg.nv;
    }

    public gh(String str) {
        this.mR = gg.nv;
        this.mR = str;
    }

    @Override // def.ft
    public void m(String str, String str2) {
        if (mP) {
            StackTraceElement stackTraceElement = Thread.currentThread().getStackTrace()[3];
            if (TextUtils.isEmpty(str)) {
                str = fe();
            }
            Log.d(str, str2 + a(stackTraceElement));
        }
    }

    @Override // def.ft
    public void n(String str, String str2) {
        if (mP) {
            StackTraceElement stackTraceElement = Thread.currentThread().getStackTrace()[3];
            if (TextUtils.isEmpty(str)) {
                str = fe();
            }
            Log.i(str, str2 + a(stackTraceElement));
        }
    }

    @Override // def.ft
    public void o(String str, String str2) {
        if (mP) {
            StackTraceElement stackTraceElement = Thread.currentThread().getStackTrace()[3];
            if (TextUtils.isEmpty(str)) {
                str = fe();
            }
            Log.w(str, str2 + a(stackTraceElement));
        }
    }

    @Override // def.ft
    public void p(String str, String str2) {
        if (mP) {
            StackTraceElement stackTraceElement = Thread.currentThread().getStackTrace()[3];
            if (TextUtils.isEmpty(str)) {
                str = fe();
            }
            Log.e(str, str2 + a(stackTraceElement));
        }
    }

    @Override // def.ft
    public void Q(String str) {
        if (mP && fd()) {
            StackTraceElement stackTraceElement = Thread.currentThread().getStackTrace()[3];
            Log.d(this.mR + "::monitor", str + a(stackTraceElement));
        }
    }

    @Override // def.ft
    public boolean fd() {
        return nH;
    }

    @Override // def.ft
    public String fe() {
        return this.mR;
    }

    public static String a(StackTraceElement stackTraceElement) {
        StringBuilder sb = new StringBuilder("[");
        if (mQ) {
            String name = Thread.currentThread().getName();
            String fileName = stackTraceElement.getFileName();
            String className = stackTraceElement.getClassName();
            String methodName = stackTraceElement.getMethodName();
            long id = Thread.currentThread().getId();
            int lineNumber = stackTraceElement.getLineNumber();
            sb.append("ThreadId=");
            sb.append(id);
            sb.append(" & ");
            sb.append("ThreadName=");
            sb.append(name);
            sb.append(" & ");
            sb.append("FileName=");
            sb.append(fileName);
            sb.append(" & ");
            sb.append("ClassName=");
            sb.append(className);
            sb.append(" & ");
            sb.append("MethodName=");
            sb.append(methodName);
            sb.append(" & ");
            sb.append("LineNumber=");
            sb.append(lineNumber);
        }
        sb.append(" ] ");
        return sb.toString();
    }
}
