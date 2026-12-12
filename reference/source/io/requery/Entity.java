package io.requery;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

@Target({ElementType.TYPE})
@Documented
@Retention(RetentionPolicy.RUNTIME)
/* loaded from: classes.dex */
public @interface Entity {
    Class<?> builder() default void.class;

    boolean cacheable() default true;

    boolean copyable() default false;

    boolean extendable() default true;

    boolean immutable() default false;

    String model() default "";

    String name() default "";

    PropertyNameStyle propertyNameStyle() default PropertyNameStyle.BEAN;

    PropertyVisibility propertyVisibility() default PropertyVisibility.PRIVATE;

    boolean stateless() default false;
}
