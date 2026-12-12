package com.google.gson.internal;

import java.io.ObjectStreamException;
import java.io.Serializable;
import java.util.AbstractMap;
import java.util.AbstractSet;
import java.util.Comparator;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;

/* compiled from: LinkedTreeMap.java */
/* loaded from: classes.dex */
public final class g<K, V> extends AbstractMap<K, V> implements Serializable {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final Comparator<Comparable> NATURAL_ORDER = new Comparator<Comparable>() { // from class: com.google.gson.internal.g.1
        @Override // java.util.Comparator
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public int compare(Comparable comparable, Comparable comparable2) {
            return comparable.compareTo(comparable2);
        }
    };
    Comparator<? super K> comparator;
    private g<K, V>.a entrySet;
    final d<K, V> header;
    private g<K, V>.b keySet;
    int modCount;
    d<K, V> root;
    int size;

    public g() {
        this(NATURAL_ORDER);
    }

    public g(Comparator<? super K> comparator) {
        this.size = 0;
        this.modCount = 0;
        this.header = new d<>();
        this.comparator = comparator == null ? NATURAL_ORDER : comparator;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public int size() {
        return this.size;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V get(Object obj) {
        d<K, V> findByObject = findByObject(obj);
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
        d<K, V> find = find(k, true);
        V v2 = find.value;
        find.value = v;
        return v2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public void clear() {
        this.root = null;
        this.size = 0;
        this.modCount++;
        d<K, V> dVar = this.header;
        dVar.aVU = dVar;
        dVar.aVP = dVar;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public V remove(Object obj) {
        d<K, V> removeInternalByKey = removeInternalByKey(obj);
        if (removeInternalByKey != null) {
            return removeInternalByKey.value;
        }
        return null;
    }

    d<K, V> find(K k, boolean z) {
        int i;
        d<K, V> dVar;
        Comparator<? super K> comparator = this.comparator;
        d<K, V> dVar2 = this.root;
        if (dVar2 != null) {
            Comparable comparable = comparator == NATURAL_ORDER ? (Comparable) k : null;
            while (true) {
                if (comparable != null) {
                    i = comparable.compareTo(dVar2.key);
                } else {
                    i = comparator.compare(k, dVar2.key);
                }
                if (i == 0) {
                    return dVar2;
                }
                d<K, V> dVar3 = i < 0 ? dVar2.aVS : dVar2.aVT;
                if (dVar3 == null) {
                    break;
                }
                dVar2 = dVar3;
            }
        } else {
            i = 0;
        }
        if (!z) {
            return null;
        }
        d<K, V> dVar4 = this.header;
        if (dVar2 == null) {
            if (comparator == NATURAL_ORDER && !(k instanceof Comparable)) {
                throw new ClassCastException(k.getClass().getName() + " is not Comparable");
            }
            dVar = new d<>(dVar2, k, dVar4, dVar4.aVU);
            this.root = dVar;
        } else {
            dVar = new d<>(dVar2, k, dVar4, dVar4.aVU);
            if (i < 0) {
                dVar2.aVS = dVar;
            } else {
                dVar2.aVT = dVar;
            }
            a((d) dVar2, true);
        }
        this.size++;
        this.modCount++;
        return dVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    d<K, V> findByObject(Object obj) {
        if (obj == 0) {
            return null;
        }
        try {
            return find(obj, false);
        } catch (ClassCastException unused) {
            return null;
        }
    }

    d<K, V> findByEntry(Map.Entry<?, ?> entry) {
        d<K, V> findByObject = findByObject(entry.getKey());
        if (findByObject != null && equal(findByObject.value, entry.getValue())) {
            return findByObject;
        }
        return null;
    }

    private boolean equal(Object obj, Object obj2) {
        return obj == obj2 || (obj != null && obj.equals(obj2));
    }

    void removeInternal(d<K, V> dVar, boolean z) {
        int i;
        if (z) {
            dVar.aVU.aVP = dVar.aVP;
            dVar.aVP.aVU = dVar.aVU;
        }
        d<K, V> dVar2 = dVar.aVS;
        d<K, V> dVar3 = dVar.aVT;
        d<K, V> dVar4 = dVar.aVR;
        int i2 = 0;
        if (dVar2 != null && dVar3 != null) {
            d<K, V> Im = dVar2.height > dVar3.height ? dVar2.Im() : dVar3.Il();
            removeInternal(Im, false);
            d<K, V> dVar5 = dVar.aVS;
            if (dVar5 != null) {
                i = dVar5.height;
                Im.aVS = dVar5;
                dVar5.aVR = Im;
                dVar.aVS = null;
            } else {
                i = 0;
            }
            d<K, V> dVar6 = dVar.aVT;
            if (dVar6 != null) {
                i2 = dVar6.height;
                Im.aVT = dVar6;
                dVar6.aVR = Im;
                dVar.aVT = null;
            }
            Im.height = Math.max(i, i2) + 1;
            a(dVar, Im);
            return;
        }
        if (dVar2 != null) {
            a(dVar, dVar2);
            dVar.aVS = null;
        } else if (dVar3 != null) {
            a(dVar, dVar3);
            dVar.aVT = null;
        } else {
            a(dVar, (d) null);
        }
        a((d) dVar4, false);
        this.size--;
        this.modCount++;
    }

    d<K, V> removeInternalByKey(Object obj) {
        d<K, V> findByObject = findByObject(obj);
        if (findByObject != null) {
            removeInternal(findByObject, true);
        }
        return findByObject;
    }

    private void a(d<K, V> dVar, d<K, V> dVar2) {
        d<K, V> dVar3 = dVar.aVR;
        dVar.aVR = null;
        if (dVar2 != null) {
            dVar2.aVR = dVar3;
        }
        if (dVar3 != null) {
            if (dVar3.aVS == dVar) {
                dVar3.aVS = dVar2;
                return;
            } else {
                dVar3.aVT = dVar2;
                return;
            }
        }
        this.root = dVar2;
    }

    private void a(d<K, V> dVar, boolean z) {
        while (dVar != null) {
            d<K, V> dVar2 = dVar.aVS;
            d<K, V> dVar3 = dVar.aVT;
            int i = dVar2 != null ? dVar2.height : 0;
            int i2 = dVar3 != null ? dVar3.height : 0;
            int i3 = i - i2;
            if (i3 == -2) {
                d<K, V> dVar4 = dVar3.aVS;
                d<K, V> dVar5 = dVar3.aVT;
                int i4 = (dVar4 != null ? dVar4.height : 0) - (dVar5 != null ? dVar5.height : 0);
                if (i4 == -1 || (i4 == 0 && !z)) {
                    a(dVar);
                } else {
                    b(dVar3);
                    a(dVar);
                }
                if (z) {
                    return;
                }
            } else if (i3 == 2) {
                d<K, V> dVar6 = dVar2.aVS;
                d<K, V> dVar7 = dVar2.aVT;
                int i5 = (dVar6 != null ? dVar6.height : 0) - (dVar7 != null ? dVar7.height : 0);
                if (i5 == 1 || (i5 == 0 && !z)) {
                    b(dVar);
                } else {
                    a(dVar2);
                    b(dVar);
                }
                if (z) {
                    return;
                }
            } else if (i3 == 0) {
                dVar.height = i + 1;
                if (z) {
                    return;
                }
            } else {
                dVar.height = Math.max(i, i2) + 1;
                if (!z) {
                    return;
                }
            }
            dVar = dVar.aVR;
        }
    }

    private void a(d<K, V> dVar) {
        d<K, V> dVar2 = dVar.aVS;
        d<K, V> dVar3 = dVar.aVT;
        d<K, V> dVar4 = dVar3.aVS;
        d<K, V> dVar5 = dVar3.aVT;
        dVar.aVT = dVar4;
        if (dVar4 != null) {
            dVar4.aVR = dVar;
        }
        a(dVar, dVar3);
        dVar3.aVS = dVar;
        dVar.aVR = dVar3;
        dVar.height = Math.max(dVar2 != null ? dVar2.height : 0, dVar4 != null ? dVar4.height : 0) + 1;
        dVar3.height = Math.max(dVar.height, dVar5 != null ? dVar5.height : 0) + 1;
    }

    private void b(d<K, V> dVar) {
        d<K, V> dVar2 = dVar.aVS;
        d<K, V> dVar3 = dVar.aVT;
        d<K, V> dVar4 = dVar2.aVS;
        d<K, V> dVar5 = dVar2.aVT;
        dVar.aVS = dVar5;
        if (dVar5 != null) {
            dVar5.aVR = dVar;
        }
        a(dVar, dVar2);
        dVar2.aVT = dVar;
        dVar.aVR = dVar2;
        dVar.height = Math.max(dVar3 != null ? dVar3.height : 0, dVar5 != null ? dVar5.height : 0) + 1;
        dVar2.height = Math.max(dVar.height, dVar4 != null ? dVar4.height : 0) + 1;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public Set<Map.Entry<K, V>> entrySet() {
        g<K, V>.a aVar = this.entrySet;
        if (aVar != null) {
            return aVar;
        }
        g<K, V>.a aVar2 = new a();
        this.entrySet = aVar2;
        return aVar2;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public Set<K> keySet() {
        g<K, V>.b bVar = this.keySet;
        if (bVar != null) {
            return bVar;
        }
        g<K, V>.b bVar2 = new b();
        this.keySet = bVar2;
        return bVar2;
    }

    /* compiled from: LinkedTreeMap.java */
    static final class d<K, V> implements Map.Entry<K, V> {
        d<K, V> aVP;
        d<K, V> aVR;
        d<K, V> aVS;
        d<K, V> aVT;
        d<K, V> aVU;
        int height;
        final K key;
        V value;

        d() {
            this.key = null;
            this.aVU = this;
            this.aVP = this;
        }

        d(d<K, V> dVar, K k, d<K, V> dVar2, d<K, V> dVar3) {
            this.aVR = dVar;
            this.key = k;
            this.height = 1;
            this.aVP = dVar2;
            this.aVU = dVar3;
            dVar3.aVP = this;
            dVar2.aVU = this;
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

        public d<K, V> Il() {
            d<K, V> dVar = this;
            for (d<K, V> dVar2 = this.aVS; dVar2 != null; dVar2 = dVar2.aVS) {
                dVar = dVar2;
            }
            return dVar;
        }

        public d<K, V> Im() {
            d<K, V> dVar = this;
            for (d<K, V> dVar2 = this.aVT; dVar2 != null; dVar2 = dVar2.aVT) {
                dVar = dVar2;
            }
            return dVar;
        }
    }

    /* compiled from: LinkedTreeMap.java */
    private abstract class c<T> implements Iterator<T> {
        int aVG;
        d<K, V> aVP;
        d<K, V> aVQ = null;

        c() {
            this.aVP = g.this.header.aVP;
            this.aVG = g.this.modCount;
        }

        @Override // java.util.Iterator
        public final boolean hasNext() {
            return this.aVP != g.this.header;
        }

        final d<K, V> Ik() {
            d<K, V> dVar = this.aVP;
            if (dVar == g.this.header) {
                throw new NoSuchElementException();
            }
            if (g.this.modCount != this.aVG) {
                throw new ConcurrentModificationException();
            }
            this.aVP = dVar.aVP;
            this.aVQ = dVar;
            return dVar;
        }

        @Override // java.util.Iterator
        public final void remove() {
            if (this.aVQ == null) {
                throw new IllegalStateException();
            }
            g.this.removeInternal(this.aVQ, true);
            this.aVQ = null;
            this.aVG = g.this.modCount;
        }
    }

    /* compiled from: LinkedTreeMap.java */
    class a extends AbstractSet<Map.Entry<K, V>> {
        a() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public int size() {
            return g.this.size;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public Iterator<Map.Entry<K, V>> iterator() {
            return new g<K, V>.c<Map.Entry<K, V>>() { // from class: com.google.gson.internal.g.a.1
                {
                    g gVar = g.this;
                }

                @Override // java.util.Iterator
                public Map.Entry<K, V> next() {
                    return Ik();
                }
            };
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean contains(Object obj) {
            return (obj instanceof Map.Entry) && g.this.findByEntry((Map.Entry) obj) != null;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean remove(Object obj) {
            d<K, V> findByEntry;
            if (!(obj instanceof Map.Entry) || (findByEntry = g.this.findByEntry((Map.Entry) obj)) == null) {
                return false;
            }
            g.this.removeInternal(findByEntry, true);
            return true;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public void clear() {
            g.this.clear();
        }
    }

    /* compiled from: LinkedTreeMap.java */
    final class b extends AbstractSet<K> {
        b() {
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public int size() {
            return g.this.size;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
        public Iterator<K> iterator() {
            return new g<K, V>.c<K>() { // from class: com.google.gson.internal.g.b.1
                {
                    g gVar = g.this;
                }

                @Override // java.util.Iterator
                public K next() {
                    return Ik().key;
                }
            };
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean contains(Object obj) {
            return g.this.containsKey(obj);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public boolean remove(Object obj) {
            return g.this.removeInternalByKey(obj) != null;
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
        public void clear() {
            g.this.clear();
        }
    }

    private Object writeReplace() throws ObjectStreamException {
        return new LinkedHashMap(this);
    }
}
