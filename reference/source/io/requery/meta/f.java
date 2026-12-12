package io.requery.meta;

import java.util.Set;

/* compiled from: EntityModel.java */
/* loaded from: classes2.dex */
public interface f {
    Set<r<?>> aHm();

    <T> r<T> ap(Class<? extends T> cls) throws m;

    <T> boolean aq(Class<? extends T> cls);

    String getName();
}
