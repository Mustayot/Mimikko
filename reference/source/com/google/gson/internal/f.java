package com.google.gson.internal;

import java.io.ObjectStreamException;
import java.io.Serializable;
import java.util.AbstractMap;
import java.util.AbstractSet;
import java.util.Arrays;
import java.util.Comparator;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;

/* compiled from: LinkedHashTreeMap.java */
/* loaded from: classes.dex */
public final class f<K, V> extends AbstractMap<K, V> implements Serializable {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final Comparator<Comparable> NATURAL_ORDER = new Comparator<Comparable>() { // from class: com.google.gson.internal.f.1
        @Override // java.util.Comparator
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public int compare(Comparable comparable, Comparable comparable2) {
            return comparable.compareTo(comparable2);
        }
    };
    Comparator<? super K> comparator;
    private f<K, V>.c entrySet;
    final C0027f<K, V> header;
    private f<K, V>.d keySet;
    int modCount;
    int size;
    C0027f<K, V>[] table;
    int threshold;

    private static int eI(int i) {
        int i2 = i ^ ((i >>> 20) ^ (i >>> 12));
        return (i2 >>> 4) ^ ((i2 >>> 7) ^ i2);
    }

    public f() {
        this(NATURAL_ORDER);
    }

    public f(Comparator<? super K> comparator) {
        this.size = 0;
        this.modCount = 0;
        this.comparator = comparator == null ? NATURAL_ORDER : comparator;
        this.header = new C0027f<>();
        this.table = new C0027f[16];
        this.threshold = (this.table.length / 2) + (this.table.length / 4);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public int size() {
        return this.size;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V get(Object obj) {
        C0027f<K, V> findByObject = findByObject(obj);
        if (findByObject != null) {
            return findByObject.value;
        }
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public boolean containsKey(Object obj) {
        return findByObject(obj) != null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V put(K k, V v) {
        if (k == null) {
            throw new NullPointerException("key == null");
        }
        C0027f<K, V> find = find(k, true);
        V v2 = find.value;
        find.value = v;
        return v2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public void clear() {
        Arrays.fill(this.table, (Object) null);
        this.size = 0;
        this.modCount++;
        C0027f<K, V> c0027f = this.header;
        C0027f<K, V> c0027f2 = c0027f.aVE;
        while (c0027f2 != c0027f) {
            C0027f<K, V> c0027f3 = c0027f2.aVE;
            c0027f2.aVK = null;
            c0027f2.aVE = null;
            c0027f2 = c0027f3;
        }
        c0027f.aVK = c0027f;
        c0027f.aVE = c0027f;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V remove(Object obj) {
        C0027f<K, V> removeInternalByKey = removeInternalByKey(obj);
        if (removeInternalByKey != null) {
            return removeInternalByKey.value;
        }
        return null;
    }

    C0027f<K, V> find(K k, boolean z) {
        C0027f<K, V> c0027f;
        int i;
        C0027f<K, V> c0027f2;
        int compare;
        Comparator<? super K> comparator = this.comparator;
        C0027f<K, V>[] c0027fArr = this.table;
        int eI = eI(k.hashCode());
        int length = (c0027fArr.length - 1) & eI;
        C0027f<K, V> c0027f3 = c0027fArr[length];
        if (c0027f3 != null) {
            Comparable comparable = comparator == NATURAL_ORDER ? (Comparable) k : null;
            while (true) {
                if (comparable != null) {
                    compare = comparable.compareTo(c0027f3.key);
                } else {
                    compare = comparator.compare(k, c0027f3.key);
                }
                if (compare == 0) {
                    return c0027f3;
                }
                C0027f<K, V> c0027f4 = compare < 0 ? c0027f3.aVI : c0027f3.aVJ;
                if (c0027f4 == null) {
                    c0027f = c0027f3;
                    i = compare;
                    break;
                }
                c0027f3 = c0027f4;
            }
        } else {
            c0027f = c0027f3;
            i = 0;
        }
        if (!z) {
            return null;
        }
        C0027f<K, V> c0027f5 = this.header;
        if (c0027f == null) {
            if (comparator == NATURAL_ORDER && !(k instanceof Comparable)) {
                throw new ClassCastException(k.getClass().getName() + " is not Comparable");
            }
            c0027f2 = new C0027f<>(c0027f, k, eI, c0027f5, c0027f5.aVK);
            c0027fArr[length] = c0027f2;
        } else {
            c0027f2 = new C0027f<>(c0027f, k, eI, c0027f5, c0027f5.aVK);
            if (i < 0) {
                c0027f.aVI = c0027f2;
            } else {
                c0027f.aVJ = c0027f2;
            }
            a((C0027f) c0027f, true);
        }
        int i2 = this.size;
        this.size = i2 + 1;
        if (i2 > this.threshold) {
            doubleCapacity();
        }
        this.modCount++;
        return c0027f2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    C0027f<K, V> findByObject(Object obj) {
        if (obj == 0) {
            return null;
        }
        try {
            return find(obj, false);
        } catch (ClassCastException unused) {
            return null;
        }
    }

    C0027f<K, V> findByEntry(Map.Entry<?, ?> entry) {
        C0027f<K, V> findByObject = findByObject(entry.getKey());
        if (findByObject != null && equal(findByObject.value, entry.getValue())) {
            return findByObject;
        }
        return null;
    }

    private boolean equal(Object obj, Object obj2) {
        return obj == obj2 || (obj != null && obj.equals(obj2));
    }

    void removeInternal(C0027f<K, V> c0027f, boolean z) {
        int i;
        if (z) {
            c0027f.aVK.aVE = c0027f.aVE;
            c0027f.aVE.aVK = c0027f.aVK;
            c0027f.aVK = null;
            c0027f.aVE = null;
        }
        C0027f<K, V> c0027f2 = c0027f.aVI;
        C0027f<K, V> c0027f3 = c0027f.aVJ;
        C0027f<K, V> c0027f4 = c0027f.aVH;
        int i2 = 0;
        if (c0027f2 != null && c0027f3 != null) {
            C0027f<K, V> Ij = c0027f2.height > c0027f3.height ? c0027f2.Ij() : c0027f3.Ii();
            removeInternal(Ij, false);
            C0027f<K, V> c0027f5 = c0027f.aVI;
            if (c0027f5 != null) {
                i = c0027f5.height;
                Ij.aVI = c0027f5;
                c0027f5.aVH = Ij;
                c0027f.aVI = null;
            } else {
                i = 0;
            }
            C0027f<K, V> c0027f6 = c0027f.aVJ;
            if (c0027f6 != null) {
                i2 = c0027f6.height;
                Ij.aVJ = c0027f6;
                c0027f6.aVH = Ij;
                c0027f.aVJ = null;
            }
            Ij.height = Math.max(i, i2) + 1;
            a(c0027f, Ij);
            return;
        }
        if (c0027f2 != null) {
            a(c0027f, c0027f2);
            c0027f.aVI = null;
        } else if (c0027f3 != null) {
            a(c0027f, c0027f3);
            c0027f.aVJ = null;
        } else {
            a(c0027f, (C0027f) null);
        }
        a((C0027f) c0027f4, false);
        this.size--;
        this.modCount++;
    }

    C0027f<K, V> removeInternalByKey(Object obj) {
        C0027f<K, V> findByObject = findByObject(obj);
        if (findByObject != null) {
            removeInternal(findByObject, true);
        }
        return findByObject;
    }

    private void a(C0027f<K, V> c0027f, C0027f<K, V> c0027f2) {
        C0027f<K, V> c0027f3 = c0027f.aVH;
        c0027f.aVH = null;
        if (c0027f2 != null) {
            c0027f2.aVH = c0027f3;
        }
        if (c0027f3 != null) {
            if (c0027f3.aVI == c0027f) {
                c0027f3.aVI = c0027f2;
                return;
            } else {
                c0027f3.aVJ = c0027f2;
                return;
            }
        }
        this.table[c0027f.aVL & (this.table.length - 1)] = c0027f2;
    }

    private void a(C0027f<K, V> c0027f, boolean z) {
        while (c0027f != null) {
            C0027f<K, V> c0027f2 = c0027f.aVI;
            C0027f<K, V> c0027f3 = c0027f.aVJ;
            int i = c0027f2 != null ? c0027f2.height : 0;
            int i2 = c0027f3 != null ? c0027f3.height : 0;
            int i3 = i - i2;
            if (i3 == -2) {
                C0027f<K, V> c0027f4 = c0027f3.aVI;
                C0027f<K, V> c0027f5 = c0027f3.aVJ;
                int i4 = (c0027f4 != null ? c0027f4.height : 0) - (c0027f5 != null ? c0027f5.height : 0);
                if (i4 == -1 || (i4 == 0 && !z)) {
                    a(c0027f);
                } else {
                    b(c0027f3);
                    a(c0027f);
                }
                if (z) {
                    return;
                }
            } else if (i3 == 2) {
                C0027f<K, V> c0027f6 = c0027f2.aVI;
                C0027f<K, V> c0027f7 = c0027f2.aVJ;
                int i5 = (c0027f6 != null ? c0027f6.height : 0) - (c0027f7 != null ? c0027f7.height : 0);
                if (i5 == 1 || (i5 == 0 && !z)) {
                    b(c0027f);
                } else {
                    a(c0027f2);
                    b(c0027f);
                }
                if (z) {
                    return;
                }
            } else if (i3 == 0) {
                c0027f.height = i + 1;
                if (z) {
                    return;
                }
            } else {
                c0027f.height = Math.max(i, i2) + 1;
                if (!z) {
                    return;
                }
            }
            c0027f = c0027f.aVH;
        }
    }

    private void a(C0027f<K, V> c0027f) {
        C0027f<K, V> c0027f2 = c0027f.aVI;
        C0027f<K, V> c0027f3 = c0027f.aVJ;
        C0027f<K, V> c0027f4 = c0027f3.aVI;
        C0027f<K, V> c0027f5 = c0027f3.aVJ;
        c0027f.aVJ = c0027f4;
        if (c0027f4 != null) {
            c0027f4.aVH = c0027f;
        }
        a(c0027f, c0027f3);
        c0027f3.aVI = c0027f;
        c0027f.aVH = c0027f3;
        c0027f.height = Math.max(c0027f2 != null ? c0027f2.height : 0, c0027f4 != null ? c0027f4.height : 0) + 1;
        c0027f3.height = Math.max(c0027f.height, c0027f5 != null ? c0027f5.height : 0) + 1;
    }

    private void b(C0027f<K, V> c0027f) {
        C0027f<K, V> c0027f2 = c0027f.aVI;
        C0027f<K, V> c0027f3 = c0027f.aVJ;
        C0027f<K, V> c0027f4 = c0027f2.aVI;
        C0027f<K, V> c0027f5 = c0027f2.aVJ;
        c0027f.aVI = c0027f5;
        if (c0027f5 != null) {
            c0027f5.aVH = c0027f;
        }
        a(c0027f, c0027f2);
        c0027f2.aVJ = c0027f;
        c0027f.aVH = c0027f2;
        c0027f.height = Math.max(c0027f3 != null ? c0027f3.height : 0, c0027f5 != null ? c0027f5.height : 0) + 1;
        c0027f2.height = Math.max(c0027f.height, c0027f4 != null ? c0027f4.height : 0) + 1;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public Set<Map.Entry<K, V>> entrySet() {
        f<K, V>.c cVar = this.entrySet;
        if (cVar != null) {
            return cVar;
        }
        f<K, V>.c cVar2 = new c();
        this.entrySet = cVar2;
        return cVar2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public Set<K> keySet() {
        f<K, V>.d dVar = this.keySet;
        if (dVar != null) {
            return dVar;
        }
        f<K, V>.d dVar2 = new d();
        this.keySet = dVar2;
        return dVar2;
    }

    /* compiled from: LinkedHashTreeMap.java */
    /* renamed from: com.google.gson.internal.f$f, reason: collision with other inner class name */
    static final class C0027f<K, V> implements Map.Entry<K, V> {
        C0027f<K, V> aVE;
        C0027f<K, V> aVH;
        C0027f<K, V> aVI;
        C0027f<K, V> aVJ;
        C0027f<K, V> aVK;
        final int aVL;
        int height;
        final K key;
        V value;

        C0027f() {
            this.key = null;
            this.aVL = -1;
            this.aVK = this;
            this.aVE = this;
        }

        C0027f(C0027f<K, V> c0027f, K k, int i, C0027f<K, V> c0027f2, C0027f<K, V> c0027f3) {
            this.aVH = c0027f;
            this.key = k;
            this.aVL = i;
            this.height = 1;
            this.aVE = c0027f2;
            this.aVK = c0027f3;
            c0027f3.aVE = this;
            c0027f2.aVK = this;
        }

        @Override // java.util.Map.Entry
        public K getKey() {
            return this.key;
        }

        @Override // java.util.Map.Entry
        public V getValue() {
            return this.value;
        }

        @Override // java.util.Map.Entry
        public V setValue(V v) {
            V v2 = this.value;
            this.value = v;
            return v2;
        }

        @Override // java.util.Map.Entry
        public boolean equals(Object obj) {
            if (!(obj instanceof Map.Entry)) {
                return false;
            }
            Map.Entry entry = (Map.Entry) obj;
            if (this.key == null) {
                if (entry.getKey() != null) {
                    return false;
                }
            } else if (!this.key.equals(entry.getKey())) {
                return false;
            }
            if (this.value == null) {
                if (entry.getValue() != null) {
                    return false;
                }
            } else if (!this.value.equals(entry.getValue())) {
                return false;
            }
            return true;
        }

        @Override // java.util.Map.Entry
        public int hashCode() {
            return (this.key == null ? 0 : this.key.hashCode()) ^ (this.value != null ? this.value.hashCode() : 0);
        }

        public String toString() {
            return this.key + "=" + this.value;
        }

        public C0027f<K, V> Ii() {
            C0027f<K, V> c0027f = this;
            for (C0027f<K, V> c0027f2 = this.aVI; c0027f2 != null; c0027f2 = c0027f2.aVI) {
                c0027f = c0027f2;
            }
            return c0027f;
        }

        public C0027f<K, V> Ij() {
            C0027f<K, V> c0027f = this;
            for (C0027f<K, V> c0027f2 = this.aVJ; c0027f2 != null; c0027f2 = c0027f2.aVJ) {
                c0027f = c0027f2;
            }
            return c0027f;
        }
    }

    private void doubleCapacity() {
        this.table = doubleCapacity(this.table);
        this.threshold = (this.table.length / 2) + (this.table.length / 4);
    }

    static <K, V> C0027f<K, V>[] doubleCapacity(C0027f<K, V>[] c0027fArr) {
        int length = c0027fArr.length;
        C0027f<K, V>[] c0027fArr2 = new C0027f[length * 2];
        b bVar = new b();
        a aVar = new a();
        a aVar2 = new a();
        for (int i = 0; i < length; i++) {
            C0027f<K, V> c0027f = c0027fArr[i];
            if (c0027f != null) {
                bVar.d(c0027f);
                int i2 = 0;
                int i3 = 0;
                while (true) {
                    C0027f<K, V> Ig = bVar.Ig();
                    if (Ig == null) {
                        break;
                    }
                    if ((Ig.aVL & length) == 0) {
                        i2++;
                    } else {
                        i3++;
                    }
                }
                aVar.reset(i2);
                aVar2.reset(i3);
                bVar.d(c0027f);
                while (true) {
                    C0027f<K, V> Ig2 = bVar.Ig();
                    if (Ig2 == null) {
                        break;
                    }
                    if ((Ig2.aVL & length) == 0) {
                        aVar.c(Ig2);
                    } else {
                        aVar2.c(Ig2);
                    }
                }
                c0027fArr2[i] = i2 > 0 ? aVar.If() : null;
                c0027fArr2[i + length] = i3 > 0 ? aVar2.If() : null;
            }
        }
        return c0027fArr2;
    }

    /* compiled from: LinkedHashTreeMap.java */
    static class b<K, V> {
        private C0027f<K, V> aVA;

        b() {
        }

        void d(C0027f<K, V> c0027f) {
            C0027f<K, V> c0027f2 = null;
            while (true) {
                C0027f<K, V> c0027f3 = c0027f2;
                c0027f2 = c0027f;
                if (c0027f2 != null) {
                    c0027f2.aVH = c0027f3;
                    c0027f = c0027f2.aVI;
                } else {
                    this.aVA = c0027f3;
                    return;
                }
            }
        }

        public C0027f<K, V> Ig() {
            C0027f<K, V> c0027f = this.aVA;
            if (c0027f == null) {
                return null;
            }
            C0027f<K, V> c0027f2 = c0027f.aVH;
            c0027f.aVH = null;
            C0027f<K, V> c0027f3 = c0027f.aVJ;
            while (true) {
                C0027f<K, V> c0027f4 = c0027f2;
                c0027f2 = c0027f3;
                if (c0027f2 != null) {
                    c0027f2.aVH = c0027f4;
                    c0027f3 = c0027f2.aVI;
                } else {
                    this.aVA = c0027f4;
                    return c0027f;
                }
            }
        }
    }

    /* compiled from: LinkedHashTreeMap.java */
    static final class a<K, V> {
        private C0027f<K, V> aVx;
        private int aVy;
        private int aVz;
        private int size;

        a() {
        }

        void reset(int i) {
            this.aVy = ((Integer.highestOneBit(i) * 2) - 1) - i;
            this.size = 0;
            this.aVz = 0;
            this.aVx = null;
        }

        void c(C0027f<K, V> c0027f) {
            c0027f.aVJ = null;
            c0027f.aVH = null;
            c0027f.aVI = null;
            c0027f.height = 1;
            if (this.aVy > 0 && (this.size & 1) == 0) {
                this.size++;
                this.aVy--;
                this.aVz++;
            }
            c0027f.aVH = this.aVx;
            this.aVx = c0027f;
            this.size++;
            if (this.aVy > 0 && (this.size & 1) == 0) {
                this.size++;
                this.aVy--;
                this.aVz++;
            }
            int i = 4;
            while (true) {
                int i2 = i - 1;
                if ((this.size & i2) != i2) {
                    return;
                }
                if (this.aVz == 0) {
                    C0027f<K, V> c0027f2 = this.aVx;
                    C0027f<K, V> c0027f3 = c0027f2.aVH;
                    C0027f<K, V> c0027f4 = c0027f3.aVH;
                    c0027f3.aVH = c0027f4.aVH;
                    this.aVx = c0027f3;
                    c0027f3.aVI = c0027f4;
                    c0027f3.aVJ = c0027f2;
                    c0027f3.height = c0027f2.height + 1;
                    c0027f4.aVH = c0027f3;
                    c0027f2.aVH = c0027f3;
                } else if (this.aVz == 1) {
                    C0027f<K, V> c0027f5 = this.aVx;
                    C0027f<K, V> c0027f6 = c0027f5.aVH;
                    this.aVx = c0027f6;
                    c0027f6.aVJ = c0027f5;
                    c0027f6.height = c0027f5.height + 1;
                    c0027f5.aVH = c0027f6;
                    this.aVz = 0;
                } else if (this.aVz == 2) {
                    this.aVz = 0;
                }
                i *= 2;
            }
        }

        C0027f<K, V> If() {
            C0027f<K, V> c0027f = this.aVx;
            if (c0027f.aVH == null) {
                return c0027f;
            }
            throw new IllegalStateException();
        }
    }

    /* compiled from: LinkedHashTreeMap.java */
    private abstract class e<T> implements Iterator<T> {
        C0027f<K, V> aVE;
        C0027f<K, V> aVF = null;
        int aVG;

        e() {
            this.aVE = f.this.header.aVE;
            this.aVG = f.this.modCount;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.aVE != f.this.header;
        }

        final C0027f<K, V> Ih() {
            C0027f<K, V> c0027f = this.aVE;
            if (c0027f == f.this.header) {
                throw new NoSuchElementException();
            }
            if (f.this.modCount != this.aVG) {
                throw new ConcurrentModificationException();
            }
            this.aVE = c0027f.aVE;
            this.aVF = c0027f;
            return c0027f;
        }

        @Override // java.util.Iterator
        public final void remove() {
            if (this.aVF == null) {
                throw new IllegalStateException();
            }
            f.this.removeInternal(this.aVF, true);
            this.aVF = null;
            this.aVG = f.this.modCount;
        }
    }

    /* compiled from: LinkedHashTreeMap.java */
    final class c extends AbstractSet<Map.Entry<K, V>> {
        c() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public int size() {
            return f.this.size;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public Iterator<Map.Entry<K, V>> iterator() {
            return new f<K, V>.e<Map.Entry<K, V>>() { // from class: com.google.gson.internal.f.c.1
                {
                    f fVar = f.this;
                }

                @Override // java.util.Iterator
                public Map.Entry<K, V> next() {
                    return Ih();
                }
            };
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean contains(Object obj) {
            return (obj instanceof Map.Entry) && f.this.findByEntry((Map.Entry) obj) != null;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean remove(Object obj) {
            C0027f<K, V> findByEntry;
            if (!(obj instanceof Map.Entry) || (findByEntry = f.this.findByEntry((Map.Entry) obj)) == null) {
                return false;
            }
            f.this.removeInternal(findByEntry, true);
            return true;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public void clear() {
            f.this.clear();
        }
    }

    /* compiled from: LinkedHashTreeMap.java */
    final class d extends AbstractSet<K> {
        d() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public int size() {
            return f.this.size;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public Iterator<K> iterator() {
            return new f<K, V>.e<K>() { // from class: com.google.gson.internal.f.d.1
                {
                    f fVar = f.this;
                }

                @Override // java.util.Iterator
                public K next() {
                    return Ih().key;
                }
            };
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean contains(Object obj) {
            return f.this.containsKey(obj);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean remove(Object obj) {
            return f.this.removeInternalByKey(obj) != null;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public void clear() {
            f.this.clear();
        }
    }

    private Object writeReplace() throws ObjectStreamException {
        return new LinkedHashMap(this);
    }
}
