package io.requery.proxy;

/* compiled from: EntityBuilderProxy.java */
/* loaded from: classes2.dex */
public class h<B, E> implements ac<E> {
    private final io.requery.meta.r<E> dCW;
    private final B dFx;

    public h(io.requery.meta.r<E> rVar) {
        this.dFx = rVar.aHg().get();
        this.dCW = rVar;
    }

    @Override // io.requery.proxy.ac
    public <V> void set(io.requery.meta.a<E, V> aVar, V v) {
        set(aVar, v, PropertyState.LOADED);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.proxy.ac
    public <V> void set(io.requery.meta.a<E, V> aVar, V v, PropertyState propertyState) {
        setObject(aVar, v, propertyState);
    }

    @Override // io.requery.proxy.ac
    public void setObject(io.requery.meta.a<E, ?> aVar, Object obj, PropertyState propertyState) {
        aVar.aGq().set(this.dFx, obj);
    }

    @Override // io.requery.proxy.ac
    public void setBoolean(io.requery.meta.a<E, Boolean> aVar, boolean z, PropertyState propertyState) {
        ((a) aVar.aGq()).setBoolean(this.dFx, z);
    }

    @Override // io.requery.proxy.ac
    public void setDouble(io.requery.meta.a<E, Double> aVar, double d, PropertyState propertyState) {
        ((g) aVar.aGq()).setDouble(this.dFx, d);
    }

    @Override // io.requery.proxy.ac
    public void setFloat(io.requery.meta.a<E, Float> aVar, float f, PropertyState propertyState) {
        ((m) aVar.aGq()).setFloat(this.dFx, f);
    }

    @Override // io.requery.proxy.ac
    public void setByte(io.requery.meta.a<E, Byte> aVar, byte b, PropertyState propertyState) {
        ((b) aVar.aGq()).setByte(this.dFx, b);
    }

    @Override // io.requery.proxy.ac
    public void setShort(io.requery.meta.a<E, Short> aVar, short s, PropertyState propertyState) {
        ((ad) aVar.aGq()).setShort(this.dFx, s);
    }

    @Override // io.requery.proxy.ac
    public void setInt(io.requery.meta.a<E, Integer> aVar, int i, PropertyState propertyState) {
        ((p) aVar.aGq()).setInt(this.dFx, i);
    }

    @Override // io.requery.proxy.ac
    public void setLong(io.requery.meta.a<E, Long> aVar, long j, PropertyState propertyState) {
        ((q) aVar.aGq()).setLong(this.dFx, j);
    }

    public E aHy() {
        return this.dCW.aHh().apply(this.dFx);
    }
}
