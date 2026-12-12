package com.google.gson;

import java.lang.annotation.Annotation;
import java.lang.reflect.Field;
import java.lang.reflect.Type;
import java.util.Arrays;
import java.util.Collection;

/* compiled from: FieldAttributes.java */
/* loaded from: classes.dex */
public final class c {
    private final Field aUl;

    public c(Field field) {
        com.google.gson.internal.a.checkNotNull(field);
        this.aUl = field;
    }

    public Class<?> getDeclaringClass() {
        return this.aUl.getDeclaringClass();
    }

    public String getName() {
        return this.aUl.getName();
    }

    public Type Hd() {
        return this.aUl.getGenericType();
    }

    public Class<?> He() {
        return this.aUl.getType();
    }

    public <T extends Annotation> T getAnnotation(Class<T> cls) {
        return (T) this.aUl.getAnnotation(cls);
    }

    public Collection<Annotation> Hf() {
        return Arrays.asList(this.aUl.getAnnotations());
    }

    public boolean eE(int i) {
        return (i & this.aUl.getModifiers()) != 0;
    }

    Object get(Object obj) throws IllegalAccessException {
        return this.aUl.get(obj);
    }

    boolean isSynthetic() {
        return this.aUl.isSynthetic();
    }
}
