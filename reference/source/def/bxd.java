/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bxd
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：JvmPlatformAnnotations.kt）
 * 位置     : dex smali   ->   decoded/smali/def/bxd.smali
 * ========================================================================= */
package def;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import kotlin.annotation.AnnotationRetention;
import kotlin.annotation.AnnotationTarget;

/* compiled from: JvmPlatformAnnotations.kt */
@Target({ElementType.TYPE, ElementType.METHOD})
@Retention(RetentionPolicy.CLASS)
@kotlin.annotation.a
@kotlin.annotation.c(aNb = AnnotationRetention.BINARY)
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0010\u001b\n\u0000\n\u0002\u0010\u000b\n\u0000\b\u0087\u0002\u0018\u00002\u00020\u0001B\n\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003R\t\u0010\u0002\u001a\u00020\u0003¢\u0006\u0000¨\u0006\u0004"}, aMD = {"Lkotlin/jvm/JvmSuppressWildcards;", "", "suppress", "", "kotlin-runtime"}, k = 1)
@kotlin.annotation.d(aNc = {AnnotationTarget.CLASS, AnnotationTarget.FUNCTION, AnnotationTarget.PROPERTY, AnnotationTarget.TYPE})
@Documented
/* loaded from: classes.dex */
public @interface bxd {
    boolean aOo() default true;
}
