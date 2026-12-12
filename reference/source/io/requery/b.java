package io.requery;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/* compiled from: Column.java */
@Target({ElementType.FIELD, ElementType.METHOD})
@Documented
@Retention(RetentionPolicy.RUNTIME)
/* loaded from: classes.dex */
public @interface b {
    boolean aFD() default true;

    boolean aFE() default false;

    boolean aFF() default false;

    String aFG() default "";

    String aFH() default "";

    i[] aFI() default {};

    int length() default 0;

    String name() default "";

    String value() default "";
}
