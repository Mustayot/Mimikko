package io.requery.sql;

import def.bts;
import io.requery.query.ExpressionType;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Locale;
import java.util.Set;
import javax.annotation.Nonnull;

/* compiled from: QueryBuilder.java */
/* loaded from: classes.dex */
public class av implements CharSequence {
    private final StringBuilder dJJ = new StringBuilder(32);
    private final b dJK;

    /* compiled from: QueryBuilder.java */
    /* loaded from: classes2.dex */
    public interface a<T> {
        void a(av avVar, T t);
    }

    /* compiled from: QueryBuilder.java */
    /* loaded from: classes2.dex */
    public static class b {
        private final boolean dHW;
        private final boolean dHX;
        private final bts<String, String> dHY;
        private final bts<String, String> dHZ;
        private final String dJN;
        private final boolean dJO;

        public b(String str, boolean z, bts<String, String> btsVar, bts<String, String> btsVar2, boolean z2, boolean z3) {
            this.dJN = str.equals(" ") ? "\"" : str;
            this.dHY = btsVar;
            this.dHZ = btsVar2;
            this.dJO = z;
            this.dHW = z2;
            this.dHX = z3;
        }
    }

    public av(b bVar) {
        this.dJK = bVar;
    }

    @Override // java.lang.CharSequence
    @Nonnull
    public String toString() {
        return this.dJJ.toString();
    }

    @Override // java.lang.CharSequence
    public int length() {
        return this.dJJ.length();
    }

    @Override // java.lang.CharSequence
    public char charAt(int i) {
        return this.dJJ.charAt(i);
    }

    @Override // java.lang.CharSequence
    public CharSequence subSequence(int i, int i2) {
        return this.dJJ.subSequence(i, i2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0, types: [io.requery.sql.Keyword] */
    /* JADX WARN: Type inference failed for: r2v4, types: [java.lang.String] */
    public av a(Keyword... keywordArr) {
        for (Object obj : keywordArr) {
            StringBuilder sb = this.dJJ;
            if (this.dJK.dJO) {
                obj = obj.toString().toLowerCase(Locale.ROOT);
            }
            sb.append(obj);
            this.dJJ.append(" ");
        }
        return this;
    }

    public av ax(String str, String str2) {
        return e(str2, false).e(str, false).cM(str2);
    }

    public av mD(String str) {
        return ax(str, "'");
    }

    public av cL(Object obj) {
        String obj2 = obj.toString();
        if (this.dJK.dHY != null) {
            obj2 = (String) this.dJK.dHY.apply(obj2);
        }
        if (this.dJK.dHW) {
            ax(obj2, this.dJK.dJN);
        } else {
            cM(obj2);
        }
        return aKM();
    }

    public av I(Iterable<io.requery.query.l<?>> iterable) {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (io.requery.query.l<?> lVar : iterable) {
            if (lVar.aGY() == ExpressionType.ATTRIBUTE) {
                linkedHashSet.add(((io.requery.meta.a) lVar).aGw());
            }
        }
        return a(linkedHashSet, new a<io.requery.meta.r<?>>() { // from class: io.requery.sql.av.1
            @Override // io.requery.sql.av.a
            public void a(av avVar, io.requery.meta.r<?> rVar) {
                av.this.cL(rVar.getName());
            }
        });
    }

    public av r(io.requery.meta.a aVar) {
        String str;
        if (this.dJK.dHZ != null) {
            str = (String) this.dJK.dHZ.apply(aVar.getName());
        } else {
            str = aVar.getName();
        }
        if (this.dJK.dHX) {
            ax(str, this.dJK.dJN);
        } else {
            cM(str);
        }
        return aKM();
    }

    public av a(String str, io.requery.meta.a aVar) {
        cM(str);
        cM(".");
        return r(aVar);
    }

    public av cM(Object obj) {
        return e(obj, false);
    }

    public av cN(Object obj) {
        return e(obj, true);
    }

    public av e(Object obj, boolean z) {
        if (obj == null) {
            a(Keyword.NULL);
        } else if (obj instanceof String[]) {
            L(Arrays.asList((String[]) obj));
        } else if (obj instanceof Keyword) {
            this.dJJ.append(this.dJK.dJO ? obj.toString().toLowerCase(Locale.ROOT) : obj.toString());
        } else {
            this.dJJ.append(obj.toString());
        }
        if (z) {
            this.dJJ.append(" ");
        }
        return this;
    }

    public <T> av m(Set<io.requery.meta.a<T, ?>> set) {
        int i = 0;
        for (io.requery.meta.a<T, ?> aVar : set) {
            if (i > 0) {
                a(Keyword.AND);
                aKM();
            }
            r(aVar);
            aKM();
            cM("=?");
            aKM();
            i++;
        }
        return this;
    }

    public av J(Iterable<io.requery.query.l<?>> iterable) {
        return a(iterable, new a<io.requery.query.l<?>>() { // from class: io.requery.sql.av.2
            @Override // io.requery.sql.av.a
            public void a(av avVar, io.requery.query.l<?> lVar) {
                if (AnonymousClass4.dJM[lVar.aGY().ordinal()] == 1) {
                    avVar.r((io.requery.meta.a) lVar);
                } else {
                    avVar.cM(lVar.getName()).aKM();
                }
            }
        });
    }

    /* compiled from: QueryBuilder.java */
    /* renamed from: io.requery.sql.av$4, reason: invalid class name */
    /* loaded from: classes2.dex */
    static /* synthetic */ class AnonymousClass4 {
        static final /* synthetic */ int[] dJM = new int[ExpressionType.values().length];

        static {
            try {
                dJM[ExpressionType.ATTRIBUTE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
        }
    }

    public av K(Iterable<? extends io.requery.meta.a<?, ?>> iterable) {
        return a(iterable, new a<io.requery.meta.a<?, ?>>() { // from class: io.requery.sql.av.3
            @Override // io.requery.sql.av.a
            /* renamed from: b, reason: merged with bridge method [inline-methods] */
            public void a(av avVar, io.requery.meta.a<?, ?> aVar) {
                avVar.r(aVar);
            }
        });
    }

    public <T> av L(Iterable<? extends T> iterable) {
        return a(iterable, (a) null);
    }

    public <T> av a(Iterable<? extends T> iterable, a<T> aVar) {
        return a(iterable.iterator(), aVar);
    }

    public <T> av a(Iterator<? extends T> it, a<T> aVar) {
        int i = 0;
        while (it.hasNext()) {
            T next = it.next();
            if (i > 0) {
                aKN();
            }
            if (aVar == null) {
                cM(next);
            } else {
                aVar.a(this, next);
            }
            i++;
        }
        return this;
    }

    public av aKK() {
        this.dJJ.append("(");
        return this;
    }

    public av aKL() {
        if (this.dJJ.charAt(this.dJJ.length() - 1) == ' ') {
            this.dJJ.setCharAt(this.dJJ.length() - 1, ')');
        } else {
            this.dJJ.append(')');
        }
        return this;
    }

    public av aKM() {
        if (this.dJJ.charAt(this.dJJ.length() - 1) != ' ') {
            this.dJJ.append(" ");
        }
        return this;
    }

    public av aKN() {
        if (this.dJJ.charAt(this.dJJ.length() - 1) == ' ') {
            this.dJJ.setCharAt(this.dJJ.length() - 1, ',');
        } else {
            this.dJJ.append(',');
        }
        aKM();
        return this;
    }
}
