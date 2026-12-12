package io.requery.meta;

import java.lang.annotation.Annotation;

/* loaded from: classes2.dex */
public enum Cardinality {
    ONE_TO_ONE,
    ONE_TO_MANY,
    MANY_TO_ONE,
    MANY_TO_MANY;

    public Class<? extends Annotation> annotationClass() {
        switch (this) {
            case ONE_TO_ONE:
                return io.requery.t.class;
            case ONE_TO_MANY:
                return io.requery.s.class;
            case MANY_TO_ONE:
                return io.requery.p.class;
            case MANY_TO_MANY:
                return io.requery.o.class;
            default:
                throw new IllegalStateException();
        }
    }
}
