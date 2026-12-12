package io.requery.meta;

import def.btu;
import io.requery.CascadeAction;
import io.requery.ReferentialAction;
import io.requery.proxy.PropertyState;
import io.requery.proxy.y;
import io.requery.query.Order;
import java.util.Set;

/* compiled from: Attribute.java */
/* loaded from: classes2.dex */
public interface a<T, V> {
    Class<?> aGA();

    Set<String> aGB();

    io.requery.proxy.o<T, V> aGC();

    Integer aGD();

    Class<?> aGE();

    btu<a> aGF();

    PrimitiveKind aGG();

    btu<a> aGH();

    Order aGI();

    y<T, V> aGJ();

    y<T, PropertyState> aGK();

    btu<a> aGL();

    Class<?> aGM();

    ReferentialAction aGN();

    boolean aGO();

    boolean aGP();

    boolean aGQ();

    boolean aGR();

    boolean aGS();

    boolean aGT();

    boolean aGU();

    boolean aGV();

    boolean aGW();

    y<?, V> aGq();

    Class<V> aGr();

    String aGs();

    Cardinality aGt();

    Set<CascadeAction> aGu();

    io.requery.d<V, ?> aGv();

    r<T> aGw();

    String aGx();

    String aGy();

    ReferentialAction aGz();

    String getName();

    String getPropertyName();

    boolean isReadOnly();
}
