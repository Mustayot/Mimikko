/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cjn
 * 原始类名 : Flow
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/cjn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/* compiled from: Flow.java */
@Target({ElementType.PARAMETER, ElementType.METHOD})
@Documented
@Retention(RetentionPolicy.CLASS)
/* loaded from: classes.dex */
public @interface Flow {

    @cjz
    public static final String eeC = "The method argument (if parameter was annotated) or this container (if instance method was annotated)";

    @cjz
    public static final String eeD = "this";

    @cjz
    public static final String eeE = "This container (if the parameter was annotated) or the return value (if instance method was annotated)";

    @cjz
    public static final String eeF = "The return value of this method";

    @cjz
    public static final String eeG = "this";

    String bab() default "The method argument (if parameter was annotated) or this container (if instance method was annotated)";

    boolean bac() default false;

    String bad() default "This container (if the parameter was annotated) or the return value (if instance method was annotated)";

    boolean bae() default false;
}
