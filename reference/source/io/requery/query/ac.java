package io.requery.query;

import java.io.Serializable;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/* compiled from: MutableTuple.java */
/* loaded from: classes2.dex */
public class ac implements au, Serializable {
    private static final Map<Class<?>, Class<?>> dGe = new HashMap();
    private final Map<String, Object> map;
    private final Object[] values;

    static {
        dGe.put(Boolean.TYPE, Boolean.class);
        dGe.put(Integer.TYPE, Integer.class);
        dGe.put(Long.TYPE, Long.class);
        dGe.put(Short.TYPE, Short.class);
        dGe.put(Float.TYPE, Float.class);
        dGe.put(Double.TYPE, Double.class);
        dGe.put(Character.TYPE, Character.class);
        dGe.put(Byte.TYPE, Byte.class);
    }

    public ac(int i) {
        if (i <= 0) {
            throw new IllegalStateException();
        }
        this.map = new HashMap(i);
        this.values = new Object[i];
    }

    private String A(l<?> lVar) {
        String str;
        String name = lVar.getName();
        if (!(lVar instanceof a) || (str = ((a) lVar).aHH()) == null) {
            str = name;
        }
        if (str == null) {
            return null;
        }
        return str.toLowerCase(Locale.ROOT);
    }

    public void set(int i, l<?> lVar, Object obj) {
        this.map.put(A(lVar), obj);
        this.values[i] = obj;
    }

    @Override // io.requery.query.au
    public <V> V get(l<V> lVar) {
        Object obj = this.map.get(A(lVar));
        if (obj == null) {
            return null;
        }
        Class<V> aGr = lVar.aGr();
        if (aGr.isPrimitive()) {
            return (V) dGe.get(aGr).cast(obj);
        }
        return aGr.cast(obj);
    }

    @Override // io.requery.query.au
    public <V> V get(int i) {
        return (V) this.values[i];
    }

    @Override // io.requery.query.au
    public <V> V get(String str) {
        return (V) this.map.get(str.toLowerCase(Locale.ROOT));
    }

    @Override // io.requery.query.au
    public int count() {
        return this.values.length;
    }

    public int hashCode() {
        return Arrays.hashCode(this.values);
    }

    public boolean equals(Object obj) {
        if (obj instanceof ac) {
            return Arrays.equals(this.values, ((ac) obj).values);
        }
        return false;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(" [ ");
        int i = 0;
        for (Map.Entry<String, Object> entry : this.map.entrySet()) {
            if (i > 0) {
                sb.append(", ");
            }
            sb.append(entry.getValue() == null ? "null" : entry.getValue().toString());
            i++;
        }
        sb.append(" ]");
        return sb.toString();
    }
}
