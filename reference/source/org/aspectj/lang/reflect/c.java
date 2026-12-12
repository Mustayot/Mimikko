package org.aspectj.lang.reflect;

import java.lang.reflect.AnnotatedElement;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;

/* compiled from: AjType.java */
/* loaded from: classes2.dex */
public interface c<T> extends AnnotatedElement, Type {
    Constructor a(c<?>... cVarArr) throws NoSuchMethodException;

    Method a(String str, c<?>... cVarArr) throws NoSuchMethodException;

    n a(c<?> cVar, c<?>... cVarArr) throws NoSuchMethodException;

    p a(String str, c<?> cVar) throws NoSuchFieldException;

    q a(String str, c<?> cVar, c<?>... cVarArr) throws NoSuchMethodException;

    a[] a(AdviceKind... adviceKindArr);

    c<?>[] aVA();

    c<?>[] aVB();

    x[] aVC();

    x[] aVD();

    q[] aVG();

    q[] aVH();

    n[] aVI();

    n[] aVJ();

    p[] aVK();

    p[] aVL();

    h[] aVM();

    i[] aVN();

    k[] aVO();

    DeclareAnnotation[] aVP();

    j[] aVQ();

    boolean aVR();

    boolean aVS();

    boolean aVT();

    c<?> aVp();

    c<?>[] aVu();

    Class<T> aVv();

    c<?> aVw();

    Type aVx();

    c<?> aVy();

    w aVz();

    Constructor b(c<?>... cVarArr) throws NoSuchMethodException;

    Method b(String str, c<?>... cVarArr) throws NoSuchMethodException;

    n b(c<?> cVar, c<?>... cVarArr) throws NoSuchMethodException;

    p b(String str, c<?> cVar) throws NoSuchFieldException;

    q b(String str, c<?> cVar, c<?>... cVarArr) throws NoSuchMethodException;

    a[] b(AdviceKind... adviceKindArr);

    Constructor[] getConstructors();

    Constructor[] getDeclaredConstructors();

    Field getDeclaredField(String str) throws NoSuchFieldException;

    Field[] getDeclaredFields();

    Method[] getDeclaredMethods();

    Constructor getEnclosingConstructor();

    Method getEnclosingMethod();

    T[] getEnumConstants();

    Field getField(String str) throws NoSuchFieldException;

    Field[] getFields();

    Method[] getMethods();

    int getModifiers();

    String getName();

    Package getPackage();

    TypeVariable<Class<T>>[] getTypeParameters();

    boolean isArray();

    boolean isEnum();

    boolean isInstance(Object obj);

    boolean isInterface();

    boolean isLocalClass();

    boolean isMemberClass();

    boolean isPrimitive();

    x pc(String str) throws v;

    x pd(String str) throws v;

    a pe(String str) throws u;

    a pf(String str) throws u;
}
