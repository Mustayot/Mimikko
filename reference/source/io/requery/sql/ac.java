package io.requery.sql;

import io.requery.proxy.PropertyState;
import java.util.ArrayList;

/* compiled from: GeneratedKeys.java */
/* loaded from: classes2.dex */
class ac<E> extends ArrayList<Object> implements io.requery.proxy.ac<E> {
    private io.requery.proxy.i<E> proxy;

    ac() {
    }

    ac(io.requery.proxy.i<E> iVar) {
        this.proxy = iVar;
    }

    ac<E> proxy(io.requery.proxy.i<E> iVar) {
        this.proxy = iVar;
        return this;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.proxy.ac
    public <V> void set(io.requery.meta.a<E, V> aVar, V v) {
        if (this.proxy != null) {
            this.proxy.set(aVar, v);
        }
        add(v);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.proxy.ac
    public <V> void set(io.requery.meta.a<E, V> aVar, V v, PropertyState propertyState) {
        if (this.proxy != null) {
            this.proxy.set(aVar, v, propertyState);
        }
        add(v);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.proxy.ac
    public void setObject(io.requery.meta.a<E, ?> aVar, Object obj, PropertyState propertyState) {
        if (this.proxy != null) {
            this.proxy.setObject(aVar, obj, propertyState);
        }
        add(obj);
    }

    @Override // io.requery.proxy.ac
    public void setBoolean(io.requery.meta.a<E, Boolean> aVar, boolean z, PropertyState propertyState) {
        if (this.proxy != null) {
            this.proxy.setBoolean(aVar, z, propertyState);
        }
        add(Boolean.valueOf(z));
    }

    @Override // io.requery.proxy.ac
    public void setDouble(io.requery.meta.a<E, Double> aVar, double d, PropertyState propertyState) {
        if (this.proxy != null) {
            this.proxy.setDouble(aVar, d, propertyState);
        }
        add(Double.valueOf(d));
    }

    @Override // io.requery.proxy.ac
    public void setFloat(io.requery.meta.a<E, Float> aVar, float f, PropertyState propertyState) {
        if (this.proxy != null) {
            this.proxy.setFloat(aVar, f, propertyState);
        }
        add(Float.valueOf(f));
    }

    @Override // io.requery.proxy.ac
    public void setByte(io.requery.meta.a<E, Byte> aVar, byte b, PropertyState propertyState) {
        if (this.proxy != null) {
            this.proxy.setByte(aVar, b, propertyState);
        }
        add(Byte.valueOf(b));
    }

    @Override // io.requery.proxy.ac
    public void setShort(io.requery.meta.a<E, Short> aVar, short s, PropertyState propertyState) {
        if (this.proxy != null) {
            this.proxy.setShort(aVar, s, propertyState);
        }
        add(Short.valueOf(s));
    }

    @Override // io.requery.proxy.ac
    public void setInt(io.requery.meta.a<E, Integer> aVar, int i, PropertyState propertyState) {
        if (this.proxy != null) {
            this.proxy.setInt(aVar, i, propertyState);
        }
        add(Integer.valueOf(i));
    }

    @Override // io.requery.proxy.ac
    public void setLong(io.requery.meta.a<E, Long> aVar, long j, PropertyState propertyState) {
        if (this.proxy != null) {
            this.proxy.setLong(aVar, j, propertyState);
        }
        add(Long.valueOf(j));
    }
}
