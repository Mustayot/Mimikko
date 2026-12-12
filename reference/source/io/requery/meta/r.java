package io.requery.meta;

import def.bts;
import def.btu;
import java.util.Set;

/* compiled from: Type.java */
/* loaded from: classes2.dex */
public interface r<T> extends io.requery.query.l<T> {
    Class<?> aGZ();

    @Override // io.requery.query.l
    Class<T> aGr();

    boolean aHb();

    boolean aHc();

    boolean aHd();

    Set<a<T, ?>> aHe();

    a<T, ?> aHf();

    <B> btu<B> aHg();

    <B> bts<B, T> aHh();

    btu<T> aHi();

    bts<T, io.requery.proxy.i<T>> aHj();

    String[] aHk();

    String[] aHl();

    Set<a<T, ?>> getAttributes();

    @Override // io.requery.query.l
    String getName();

    boolean isImmutable();

    boolean isReadOnly();

    boolean xU();
}
