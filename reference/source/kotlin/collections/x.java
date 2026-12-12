package kotlin.collections;

import def.ber;
import def.bxp;
import def.bya;
import def.bzs;
import def.cax;
import def.ccq;
import def.ccr;
import def.cka;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Random;
import java.util.RandomAccess;
import kotlin.DeprecationLevel;

/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: MutableCollections.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000t\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u001f\n\u0000\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\u001c\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0010!\n\u0002\b\u0003\n\u0002\u0010\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u001e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a-\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\u000e\u0010\u0004\u001a\n\u0012\u0006\b\u0001\u0012\u0002H\u00020\u0005¢\u0006\u0002\u0010\u0006\u001a&\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0007\u001a&\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\b\u001a&\u0010\t\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000b2\u0006\u0010\f\u001a\u0002H\u0002H\u0087\b¢\u0006\u0002\u0010\r\u001a9\u0010\u000e\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000f2\u0012\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u00020\u00010\u00112\u0006\u0010\u0012\u001a\u00020\u0001H\u0002¢\u0006\u0002\b\u0013\u001a9\u0010\u000e\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000b2\u0012\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u00020\u00010\u00112\u0006\u0010\u0012\u001a\u00020\u0001H\u0002¢\u0006\u0002\b\u0013\u001a(\u0010\u0014\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\u0006\u0010\u0015\u001a\u0002H\u0002H\u0087\n¢\u0006\u0002\u0010\u0016\u001a.\u0010\u0014\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0005H\u0087\n¢\u0006\u0002\u0010\u0017\u001a)\u0010\u0014\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0007H\u0087\n\u001a)\u0010\u0014\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\bH\u0087\n\u001a(\u0010\u0018\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\u0006\u0010\u0015\u001a\u0002H\u0002H\u0087\n¢\u0006\u0002\u0010\u0016\u001a.\u0010\u0018\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0005H\u0087\n¢\u0006\u0002\u0010\u0017\u001a)\u0010\u0018\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0007H\u0087\n\u001a)\u0010\u0018\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\bH\u0087\n\u001a-\u0010\u0019\u001a\u00020\u0001\"\t\b\u0000\u0010\u0002¢\u0006\u0002\b\u001a*\n\u0012\u0006\b\u0001\u0012\u0002H\u00020\u00032\u0006\u0010\u0015\u001a\u0002H\u0002H\u0087\b¢\u0006\u0002\u0010\u001b\u001a&\u0010\u0019\u001a\u0002H\u0002\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000b2\u0006\u0010\u001c\u001a\u00020\u001dH\u0087\b¢\u0006\u0002\u0010\u001e\u001a-\u0010\u001f\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\u000e\u0010\u0004\u001a\n\u0012\u0006\b\u0001\u0012\u0002H\u00020\u0005¢\u0006\u0002\u0010\u0006\u001a&\u0010\u001f\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0007\u001a&\u0010\u001f\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\b\u001a.\u0010\u001f\u001a\u00020\u0001\"\t\b\u0000\u0010\u0002¢\u0006\u0002\b\u001a*\n\u0012\u0006\b\u0001\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020 H\u0087\b\u001a*\u0010\u001f\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000f2\u0012\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u00020\u00010\u0011\u001a*\u0010\u001f\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000b2\u0012\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u00020\u00010\u0011\u001a-\u0010!\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\u000e\u0010\u0004\u001a\n\u0012\u0006\b\u0001\u0012\u0002H\u00020\u0005¢\u0006\u0002\u0010\u0006\u001a&\u0010!\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0007\u001a&\u0010!\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\n\u0012\u0006\b\u0000\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020\b\u001a.\u0010!\u001a\u00020\u0001\"\t\b\u0000\u0010\u0002¢\u0006\u0002\b\u001a*\n\u0012\u0006\b\u0001\u0012\u0002H\u00020\u00032\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00020 H\u0087\b\u001a*\u0010!\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000f2\u0012\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u00020\u00010\u0011\u001a*\u0010!\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000b2\u0012\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u00020\u00010\u0011\u001a\u0015\u0010\"\u001a\u00020\u0001*\u0006\u0012\u0002\b\u00030\u0003H\u0002¢\u0006\u0002\b#\u001a\u0019\u0010$\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000bH\u0087\b\u001a!\u0010$\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000b2\u0006\u0010%\u001a\u00020&H\u0087\b\u001a\u001e\u0010'\u001a\b\u0012\u0004\u0012\u0002H\u00020(\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0007H\u0007\u001a&\u0010'\u001a\b\u0012\u0004\u0012\u0002H\u00020(\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00072\u0006\u0010%\u001a\u00020&H\u0007\u001a\"\u0010)\u001a\u00020\n\"\u000e\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020**\b\u0012\u0004\u0012\u0002H\u00020\u000bH\u0007\u001a3\u0010)\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000b2\u0018\u0010+\u001a\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u00020\u001d0,H\u0087\b\u001a5\u0010)\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000b2\u001a\u0010-\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u00020.j\n\u0012\u0006\b\u0000\u0012\u0002H\u0002`/H\u0087\b\u001a4\u00100\u001a\u00020\n\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u000b2\u001a\u0010-\u001a\u0016\u0012\u0006\b\u0000\u0012\u0002H\u00020.j\n\u0012\u0006\b\u0000\u0012\u0002H\u0002`/H\u0007¨\u00061"}, aMD = {"addAll", "", "T", "", "elements", "", "(Ljava/util/Collection;[Ljava/lang/Object;)Z", "", "Lkotlin/sequences/Sequence;", "fill", "", "", "value", "(Ljava/util/List;Ljava/lang/Object;)V", "filterInPlace", "", "predicate", "Lkotlin/Function1;", "predicateResultToRemove", "filterInPlace$CollectionsKt__MutableCollectionsKt", "minusAssign", "element", "(Ljava/util/Collection;Ljava/lang/Object;)V", "(Ljava/util/Collection;[Ljava/lang/Object;)V", "plusAssign", "remove", "Lkotlin/internal/OnlyInputTypes;", "(Ljava/util/Collection;Ljava/lang/Object;)Z", "index", "", "(Ljava/util/List;I)Ljava/lang/Object;", "removeAll", "", "retainAll", "retainNothing", "retainNothing$CollectionsKt__MutableCollectionsKt", "shuffle", "random", "Ljava/util/Random;", "shuffled", "", "sort", "", "comparison", "Lkotlin/Function2;", "comparator", "Ljava/util/Comparator;", "Lkotlin/Comparator;", "sortWith", "kotlin-stdlib"}, aME = "kotlin/collections/CollectionsKt", aMG = 1, k = 5)
/* loaded from: classes.dex */
public class x extends w {
    @kotlin.internal.f
    private static final <T> boolean b(@cka Collection<? extends T> collection, T t) {
        if (collection != null) {
            return cax.dp(collection).remove(t);
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.MutableCollection<T>");
    }

    @kotlin.internal.f
    private static final <T> boolean c(@cka Collection<? extends T> collection, Collection<? extends T> collection2) {
        if (collection != null) {
            return cax.dp(collection).removeAll(collection2);
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.MutableCollection<T>");
    }

    @kotlin.internal.f
    private static final <T> boolean d(@cka Collection<? extends T> collection, Collection<? extends T> collection2) {
        if (collection != null) {
            return cax.dp(collection).retainAll(collection2);
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.MutableCollection<T>");
    }

    @kotlin.b(aMv = @kotlin.ab(aMH = "removeAt(index)", aMI = {}), aMw = DeprecationLevel.ERROR, message = "Use removeAt(index) instead.")
    @kotlin.internal.f
    private static final <T> T s(@cka List<T> list, int i) {
        return list.remove(i);
    }

    @kotlin.b(aMv = @kotlin.ab(aMH = "this.sortWith(comparator)", aMI = {}), aMw = DeprecationLevel.ERROR, message = "Use sortWith(comparator) instead.")
    @kotlin.internal.f
    private static final <T> void sort(@cka List<T> list, Comparator<? super T> comparator) {
        throw new kotlin.u(null, 1, null);
    }

    @kotlin.b(aMv = @kotlin.ab(aMH = "this.sortWith(Comparator(comparison))", aMI = {}), aMw = DeprecationLevel.ERROR, message = "Use sortWith(Comparator(comparison)) instead.")
    @kotlin.internal.f
    private static final <T> void a(@cka List<T> list, bya<? super T, ? super T, Integer> byaVar) {
        throw new kotlin.u(null, 1, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @kotlin.internal.f
    private static final <T> void c(@cka Collection<? super T> collection, T t) {
        bzs.j(collection, "$receiver");
        collection.add(t);
    }

    @kotlin.internal.f
    private static final <T> void a(@cka Collection<? super T> collection, Iterable<? extends T> iterable) {
        bzs.j(collection, "$receiver");
        t.c((Collection) collection, (Iterable) iterable);
    }

    @kotlin.internal.f
    private static final <T> void b(@cka Collection<? super T> collection, T[] tArr) {
        bzs.j(collection, "$receiver");
        t.addAll(collection, tArr);
    }

    @kotlin.internal.f
    private static final <T> void a(@cka Collection<? super T> collection, ccq<? extends T> ccqVar) {
        bzs.j(collection, "$receiver");
        t.c((Collection) collection, (ccq) ccqVar);
    }

    @kotlin.internal.f
    private static final <T> void d(@cka Collection<? super T> collection, T t) {
        bzs.j(collection, "$receiver");
        collection.remove(t);
    }

    @kotlin.internal.f
    private static final <T> void b(@cka Collection<? super T> collection, Iterable<? extends T> iterable) {
        bzs.j(collection, "$receiver");
        t.d((Collection) collection, (Iterable) iterable);
    }

    @kotlin.internal.f
    private static final <T> void c(@cka Collection<? super T> collection, T[] tArr) {
        bzs.j(collection, "$receiver");
        t.d((Collection) collection, (Object[]) tArr);
    }

    @kotlin.internal.f
    private static final <T> void b(@cka Collection<? super T> collection, ccq<? extends T> ccqVar) {
        bzs.j(collection, "$receiver");
        t.d((Collection) collection, (ccq) ccqVar);
    }

    public static final <T> boolean c(@cka Collection<? super T> collection, @cka Iterable<? extends T> iterable) {
        bzs.j(collection, "$receiver");
        bzs.j(iterable, "elements");
        if (iterable instanceof Collection) {
            return collection.addAll((Collection) iterable);
        }
        boolean z = false;
        Iterator<? extends T> it = iterable.iterator();
        while (it.hasNext()) {
            if (collection.add(it.next())) {
                z = true;
            }
        }
        return z;
    }

    public static final <T> boolean c(@cka Collection<? super T> collection, @cka ccq<? extends T> ccqVar) {
        bzs.j(collection, "$receiver");
        bzs.j(ccqVar, "elements");
        Iterator<? extends T> it = ccqVar.iterator();
        boolean z = false;
        while (it.hasNext()) {
            if (collection.add(it.next())) {
                z = true;
            }
        }
        return z;
    }

    public static final <T> boolean addAll(@cka Collection<? super T> collection, @cka T[] tArr) {
        bzs.j(collection, "$receiver");
        bzs.j(tArr, "elements");
        return collection.addAll(l.asList(tArr));
    }

    public static final <T> boolean a(@cka Iterable<? extends T> iterable, @cka bxp<? super T, Boolean> bxpVar) {
        bzs.j(iterable, "$receiver");
        bzs.j(bxpVar, "predicate");
        return a((Iterable) iterable, (bxp) bxpVar, true);
    }

    public static final <T> boolean b(@cka Iterable<? extends T> iterable, @cka bxp<? super T, Boolean> bxpVar) {
        bzs.j(iterable, "$receiver");
        bzs.j(bxpVar, "predicate");
        return a((Iterable) iterable, (bxp) bxpVar, false);
    }

    private static final <T> boolean a(@cka Iterable<? extends T> iterable, bxp<? super T, Boolean> bxpVar, boolean z) {
        Iterator<? extends T> it = iterable.iterator();
        boolean z2 = false;
        while (it.hasNext()) {
            if (bxpVar.invoke(it.next()).booleanValue() == z) {
                it.remove();
                z2 = true;
            }
        }
        return z2;
    }

    public static final <T> boolean a(@cka List<T> list, @cka bxp<? super T, Boolean> bxpVar) {
        bzs.j(list, "$receiver");
        bzs.j(bxpVar, "predicate");
        return a((List) list, (bxp) bxpVar, true);
    }

    public static final <T> boolean b(@cka List<T> list, @cka bxp<? super T, Boolean> bxpVar) {
        bzs.j(list, "$receiver");
        bzs.j(bxpVar, "predicate");
        return a((List) list, (bxp) bxpVar, false);
    }

    private static final <T> boolean a(@cka List<T> list, bxp<? super T, Boolean> bxpVar, boolean z) {
        int i;
        if (!(list instanceof RandomAccess)) {
            if (list != null) {
                return a(cax.dm(list), bxpVar, z);
            }
            throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.MutableIterable<T>");
        }
        int bO = t.bO(list);
        if (bO >= 0) {
            int i2 = 0;
            i = 0;
            while (true) {
                T t = list.get(i2);
                if (bxpVar.invoke(t).booleanValue() != z) {
                    if (i != i2) {
                        list.set(i, t);
                    }
                    i++;
                }
                if (i2 == bO) {
                    break;
                }
                i2++;
            }
        } else {
            i = 0;
        }
        if (i >= list.size()) {
            return false;
        }
        int bO2 = t.bO(list);
        if (bO2 < i) {
            return true;
        }
        while (true) {
            list.remove(bO2);
            if (bO2 == i) {
                return true;
            }
            bO2--;
        }
    }

    public static final <T> boolean d(@cka Collection<? super T> collection, @cka Iterable<? extends T> iterable) {
        bzs.j(collection, "$receiver");
        bzs.j(iterable, "elements");
        return cax.dp(collection).removeAll(t.a((Iterable) iterable, (Iterable) collection));
    }

    public static final <T> boolean d(@cka Collection<? super T> collection, @cka ccq<? extends T> ccqVar) {
        bzs.j(collection, "$receiver");
        bzs.j(ccqVar, "elements");
        HashSet p = ccr.p(ccqVar);
        return (p.isEmpty() ^ true) && collection.removeAll(p);
    }

    public static final <T> boolean d(@cka Collection<? super T> collection, @cka T[] tArr) {
        bzs.j(collection, "$receiver");
        bzs.j(tArr, "elements");
        return ((tArr.length == 0) ^ true) && collection.removeAll(l.H(tArr));
    }

    public static final <T> boolean e(@cka Collection<? super T> collection, @cka Iterable<? extends T> iterable) {
        bzs.j(collection, "$receiver");
        bzs.j(iterable, "elements");
        return cax.dp(collection).retainAll(t.a((Iterable) iterable, (Iterable) collection));
    }

    public static final <T> boolean e(@cka Collection<? super T> collection, @cka T[] tArr) {
        bzs.j(collection, "$receiver");
        bzs.j(tArr, "elements");
        if (!(tArr.length == 0)) {
            return collection.retainAll(l.H(tArr));
        }
        return u(collection);
    }

    public static final <T> boolean e(@cka Collection<? super T> collection, @cka ccq<? extends T> ccqVar) {
        bzs.j(collection, "$receiver");
        bzs.j(ccqVar, "elements");
        HashSet p = ccr.p(ccqVar);
        if (!p.isEmpty()) {
            return collection.retainAll(p);
        }
        return u(collection);
    }

    private static final boolean u(@cka Collection<?> collection) {
        boolean z = !collection.isEmpty();
        collection.clear();
        return z;
    }

    public static final <T extends Comparable<? super T>> void sort(@cka List<T> list) {
        bzs.j(list, "$receiver");
        if (list.size() > 1) {
            Collections.sort(list);
        }
    }

    public static final <T> void a(@cka List<T> list, @cka Comparator<? super T> comparator) {
        bzs.j(list, "$receiver");
        bzs.j(comparator, "comparator");
        if (list.size() > 1) {
            Collections.sort(list, comparator);
        }
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final <T> void fill(@cka List<T> list, T t) {
        Collections.fill(list, t);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final <T> void shuffle(@cka List<T> list) {
        Collections.shuffle(list);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final <T> void shuffle(@cka List<T> list, Random random) {
        Collections.shuffle(list, random);
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final <T> List<T> Q(@cka Iterable<? extends T> iterable) {
        bzs.j(iterable, "$receiver");
        List<T> ae = t.ae(iterable);
        Collections.shuffle(ae);
        return ae;
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @cka
    public static final <T> List<T> a(@cka Iterable<? extends T> iterable, @cka Random random) {
        bzs.j(iterable, "$receiver");
        bzs.j(random, "random");
        List<T> ae = t.ae(iterable);
        Collections.shuffle(ae, random);
        return ae;
    }
}
