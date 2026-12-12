package io.requery.sql;

import def.btr;
import def.btt;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* compiled from: ParameterInliner.java */
/* loaded from: classes2.dex */
final class ap implements btt<Object[]> {
    private static final Pattern dJB = Pattern.compile("\\?");
    private Object[] dJC;
    private String sql;

    ap(String str, Object[] objArr) {
        this.sql = str;
        this.dJC = objArr;
    }

    public Object[] aKu() {
        return this.dJC;
    }

    public String aKv() {
        return this.sql;
    }

    ap aKw() {
        if (!test(this.dJC)) {
            return this;
        }
        ArrayList arrayList = new ArrayList(this.dJC.length);
        Matcher matcher = dJB.matcher(this.sql);
        while (matcher.find()) {
            arrayList.add(Integer.valueOf(matcher.start()));
        }
        StringBuilder sb = new StringBuilder(this.sql);
        ArrayList arrayList2 = new ArrayList();
        for (int length = this.dJC.length - 1; length >= 0; length--) {
            Object obj = this.dJC[length];
            if (arrayList.size() <= length) {
                break;
            }
            int intValue = ((Integer) arrayList.get(length)).intValue();
            if (obj instanceof Iterable) {
                int size = arrayList2.size();
                btr G = G(arrayList2);
                Iterator it = ((Iterable) obj).iterator();
                while (it.hasNext()) {
                    G.accept(it.next());
                }
                b(sb, intValue, arrayList2.size() - size);
            } else if (obj instanceof short[]) {
                short[] sArr = (short[]) obj;
                io.requery.util.a.a(sArr, (btr<? super Short>) G(arrayList2));
                b(sb, intValue, sArr.length);
            } else if (obj instanceof int[]) {
                int[] iArr = (int[]) obj;
                io.requery.util.a.a(iArr, (btr<? super Integer>) G(arrayList2));
                b(sb, intValue, iArr.length);
            } else if (obj instanceof long[]) {
                long[] jArr = (long[]) obj;
                io.requery.util.a.a(jArr, (btr<? super Long>) G(arrayList2));
                b(sb, intValue, jArr.length);
            } else if (obj instanceof float[]) {
                float[] fArr = (float[]) obj;
                io.requery.util.a.a(fArr, (btr<? super Float>) G(arrayList2));
                b(sb, intValue, fArr.length);
            } else if (obj instanceof double[]) {
                double[] dArr = (double[]) obj;
                io.requery.util.a.a(dArr, (btr<? super Double>) G(arrayList2));
                b(sb, intValue, dArr.length);
            } else if (obj instanceof boolean[]) {
                boolean[] zArr = (boolean[]) obj;
                io.requery.util.a.a(zArr, (btr<? super Boolean>) G(arrayList2));
                b(sb, intValue, zArr.length);
            } else if (obj instanceof Object[]) {
                Object[] objArr = (Object[]) obj;
                io.requery.util.a.a(objArr, (btr<? super Object>) G(arrayList2));
                b(sb, intValue, objArr.length);
            } else {
                arrayList2.add(0, obj);
            }
        }
        this.sql = sb.toString();
        this.dJC = arrayList2.toArray();
        return this;
    }

    private static <T> btr<T> G(final ArrayList<T> arrayList) {
        return new btr<T>() { // from class: io.requery.sql.ap.1
            int index = 0;

            @Override // def.btr
            public void accept(T t) {
                ArrayList arrayList2 = arrayList;
                int i = this.index;
                this.index = i + 1;
                arrayList2.add(i, t);
            }
        };
    }

    @Override // def.btt
    /* renamed from: g, reason: merged with bridge method [inline-methods] */
    public boolean test(Object[] objArr) {
        for (Object obj : this.dJC) {
            if (obj instanceof Iterable) {
                return true;
            }
            if (obj != null && obj.getClass().isArray()) {
                return true;
            }
        }
        return false;
    }

    private void b(StringBuilder sb, int i, int i2) {
        StringBuilder sb2 = new StringBuilder("(");
        int i3 = 0;
        while (i3 < i2) {
            sb2.append("?");
            i3++;
            if (i3 < i2) {
                sb2.append(", ");
            }
        }
        sb2.append(")");
        sb.replace(i, i + 1, sb2.toString());
    }
}
