package org.aspectj.lang.reflect;

import java.lang.reflect.Method;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;

/* compiled from: InterTypeMethodDeclaration.java */
/* loaded from: classes2.dex */
public interface q extends o {
    c<?>[] aVq();

    c<?>[] aVr();

    c<?> aWg();

    Type[] getGenericParameterTypes();

    Type getGenericReturnType();

    String getName();

    TypeVariable<Method>[] getTypeParameters();
}
