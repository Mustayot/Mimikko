/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cfr
 * 原始类名 : JoinPoint
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cfr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: JoinPoint.java */
/* loaded from: classes3.dex */
public interface JoinPoint {
    public static final String eaL = "method-execution";
    public static final String eaM = "method-call";
    public static final String eaN = "constructor-execution";
    public static final String eaO = "constructor-call";
    public static final String eaP = "field-get";
    public static final String eaQ = "field-set";
    public static final String eaR = "staticinitialization";
    public static final String eaS = "preinitialization";
    public static final String eaT = "initialization";
    public static final String eaU = "exception-handler";
    public static final String eaV = "lock";
    public static final String eaW = "unlock";
    public static final String eaX = "adviceexecution";

    /* compiled from: JoinPoint.java */
    public interface R extends ArchTaskExecutor {
    }

    /* compiled from: JoinPoint.java */
    public interface ArchTaskExecutor {
        String aWk();

        cfu aWn();

        org.aspectj.lang.reflect.ab aWo();

        String aWp();

        int getId();

        String toShortString();

        String toString();
    }

    String aWk();

    Object aWl();

    Object[] aWm();

    cfu aWn();

    org.aspectj.lang.reflect.ab aWo();

    String aWp();

    b aWq();

    Object getTarget();

    String toShortString();

    String toString();
}
