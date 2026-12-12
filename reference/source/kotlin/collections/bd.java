package kotlin.collections;

import def.bzs;
import def.ccq;
import def.cka;
import java.util.Collection;
import java.util.LinkedHashSet;
import java.util.Set;

/* compiled from: _Sets.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001c\n\u0000\n\u0002\u0010\"\n\u0002\b\u0004\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\u001c\n\u0002\u0018\u0002\n\u0002\b\u0004\u001a,\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00012\u0006\u0010\u0003\u001a\u0002H\u0002H\u0086\u0002¢\u0006\u0002\u0010\u0004\u001a4\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00012\u000e\u0010\u0005\u001a\n\u0012\u0006\b\u0001\u0012\u0002H\u00020\u0006H\u0086\u0002¢\u0006\u0002\u0010\u0007\u001a-\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00020\bH\u0086\u0002\u001a-\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00020\tH\u0086\u0002\u001a,\u0010\n\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00012\u0006\u0010\u0003\u001a\u0002H\u0002H\u0087\b¢\u0006\u0002\u0010\u0004\u001a,\u0010\u000b\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00012\u0006\u0010\u0003\u001a\u0002H\u0002H\u0086\u0002¢\u0006\u0002\u0010\u0004\u001a4\u0010\u000b\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00012\u000e\u0010\u0005\u001a\n\u0012\u0006\b\u0001\u0012\u0002H\u00020\u0006H\u0086\u0002¢\u0006\u0002\u0010\u0007\u001a-\u0010\u000b\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00020\bH\u0086\u0002\u001a-\u0010\u000b\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00020\tH\u0086\u0002\u001a,\u0010\f\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00012\u0006\u0010\u0003\u001a\u0002H\u0002H\u0087\b¢\u0006\u0002\u0010\u0004¨\u0006\r"}, aMD = {"minus", "", "T", "element", "(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/Set;", "elements", "", "(Ljava/util/Set;[Ljava/lang/Object;)Ljava/util/Set;", "", "Lkotlin/sequences/Sequence;", "minusElement", "plus", "plusElement", "kotlin-stdlib"}, aME = "kotlin/collections/SetsKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class bd extends bc {
    @cka
    public static final <T> Set<T> b(@cka Set<? extends T> set, T t) {
        bzs.j(set, "$receiver");
        LinkedHashSet linkedHashSet = new LinkedHashSet(aq.rw(set.size()));
        boolean z = false;
        for (T t2 : set) {
            boolean z2 = true;
            if (!z && bzs.n(t2, t)) {
                z = true;
                z2 = false;
            }
            if (z2) {
                linkedHashSet.add(t2);
            }
        }
        return linkedHashSet;
    }

    @cka
    public static final <T> Set<T> a(@cka Set<? extends T> set, @cka T[] tArr) {
        bzs.j(set, "$receiver");
        bzs.j(tArr, "elements");
        LinkedHashSet linkedHashSet = new LinkedHashSet(set);
        t.d((Collection) linkedHashSet, (Object[]) tArr);
        return linkedHashSet;
    }

    @cka
    public static final <T> Set<T> a(@cka Set<? extends T> set, @cka Iterable<? extends T> iterable) {
        bzs.j(set, "$receiver");
        bzs.j(iterable, "elements");
        Set<? extends T> set2 = set;
        Collection<?> a = t.a((Iterable) iterable, (Iterable) set2);
        if (a.isEmpty()) {
            return t.af(set2);
        }
        if (a instanceof Set) {
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            for (T t : set2) {
                if (!a.contains(t)) {
                    linkedHashSet.add(t);
                }
            }
            return linkedHashSet;
        }
        LinkedHashSet linkedHashSet2 = new LinkedHashSet(set);
        linkedHashSet2.removeAll(a);
        return linkedHashSet2;
    }

    @cka
    public static final <T> Set<T> a(@cka Set<? extends T> set, @cka ccq<? extends T> ccqVar) {
        bzs.j(set, "$receiver");
        bzs.j(ccqVar, "elements");
        LinkedHashSet linkedHashSet = new LinkedHashSet(set);
        t.d((Collection) linkedHashSet, (ccq) ccqVar);
        return linkedHashSet;
    }

    @kotlin.internal.f
    private static final <T> Set<T> c(@cka Set<? extends T> set, T t) {
        return bb.b(set, t);
    }

    @cka
    public static final <T> Set<T> d(@cka Set<? extends T> set, T t) {
        bzs.j(set, "$receiver");
        LinkedHashSet linkedHashSet = new LinkedHashSet(aq.rw(set.size() + 1));
        linkedHashSet.addAll(set);
        linkedHashSet.add(t);
        return linkedHashSet;
    }

    @cka
    public static final <T> Set<T> b(@cka Set<? extends T> set, @cka T[] tArr) {
        bzs.j(set, "$receiver");
        bzs.j(tArr, "elements");
        LinkedHashSet linkedHashSet = new LinkedHashSet(aq.rw(set.size() + tArr.length));
        linkedHashSet.addAll(set);
        t.addAll(linkedHashSet, tArr);
        return linkedHashSet;
    }

    @cka
    public static final <T> Set<T> b(@cka Set<? extends T> set, @cka Iterable<? extends T> iterable) {
        int size;
        bzs.j(set, "$receiver");
        bzs.j(iterable, "elements");
        Integer M = t.M(iterable);
        if (M != null) {
            size = set.size() + M.intValue();
        } else {
            size = set.size() * 2;
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet(aq.rw(size));
        linkedHashSet.addAll(set);
        t.c((Collection) linkedHashSet, (Iterable) iterable);
        return linkedHashSet;
    }

    @cka
    public static final <T> Set<T> b(@cka Set<? extends T> set, @cka ccq<? extends T> ccqVar) {
        bzs.j(set, "$receiver");
        bzs.j(ccqVar, "elements");
        LinkedHashSet linkedHashSet = new LinkedHashSet(aq.rw(set.size() * 2));
        linkedHashSet.addAll(set);
        t.c((Collection) linkedHashSet, (ccq) ccqVar);
        return linkedHashSet;
    }

    @kotlin.internal.f
    private static final <T> Set<T> e(@cka Set<? extends T> set, T t) {
        return bb.d(set, t);
    }
}
