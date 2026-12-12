package io.requery.sql;

import java.util.ArrayList;

/* compiled from: BoundParameters.java */
/* loaded from: classes2.dex */
public class f {
    private final ArrayList<io.requery.query.l<?>> dHG;
    private final ArrayList<Object> dHH;

    public f() {
        this.dHG = new ArrayList<>();
        this.dHH = new ArrayList<>();
    }

    public f(Object... objArr) {
        this();
        int length = objArr.length;
        int i = 0;
        int i2 = 0;
        while (i < length) {
            Object obj = objArr[i];
            c(io.requery.query.ad.l(String.valueOf(i2), (Class) (obj == null ? Object.class : obj.getClass())), obj);
            i++;
            i2++;
        }
    }

    public <V> void c(io.requery.query.l<V> lVar, V v) {
        this.dHG.add(lVar);
        this.dHH.add(v);
    }

    io.requery.query.l<?> qK(int i) {
        return this.dHG.get(i);
    }

    Object valueAt(int i) {
        return this.dHH.get(i);
    }

    public int count() {
        return this.dHG.size();
    }

    public boolean isEmpty() {
        return count() == 0;
    }

    public void a(f fVar) {
        this.dHG.addAll(fVar.dHG);
        this.dHH.addAll(fVar.dHH);
    }

    public void clear() {
        this.dHG.clear();
        this.dHH.clear();
    }

    public boolean equals(Object obj) {
        if (obj instanceof f) {
            return io.requery.util.i.equals(this.dHH, ((f) obj).dHH);
        }
        return false;
    }

    public int hashCode() {
        return io.requery.util.i.hash(this.dHH);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < this.dHH.size(); i++) {
            Object valueAt = valueAt(i);
            if (i > 0) {
                sb.append(", ");
            }
            sb.append(String.valueOf(valueAt));
        }
        sb.append("]");
        return sb.toString();
    }
}
