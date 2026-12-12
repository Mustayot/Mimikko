package io.requery;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/* compiled from: ForeignKey.java */
@Target({ElementType.FIELD, ElementType.METHOD})
@Documented
@Retention(RetentionPolicy.RUNTIME)
/* loaded from: classes.dex */
public @interface i {
    ReferentialAction aFK() default ReferentialAction.CASCADE;

    ReferentialAction aFL() default ReferentialAction.CASCADE;

    String aFM() default "";

    Class<?> aFN() default void.class;
}
