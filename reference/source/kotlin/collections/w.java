package kotlin.collections;

import def.bxp;
import def.bzs;
import def.cay;
import def.cka;
import java.util.Enumeration;
import java.util.Iterator;

/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Iterators.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000 \n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010(\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a-\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u00020\u00010\u0005H\u0086\b\u001a\u001f\u0010\u0006\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0003\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0007H\u0087\u0002\u001a\u001f\u0010\u0006\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0003\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0003H\u0087\n\u001a\"\u0010\b\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00020\t0\u0003\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0003¨\u0006\n"}, aMD = {"forEach", "", "T", "", "operation", "Lkotlin/Function1;", "iterator", "Ljava/util/Enumeration;", "withIndex", "Lkotlin/collections/IndexedValue;", "kotlin-stdlib"}, aME = "kotlin/collections/CollectionsKt", aMG = 1, k = 5)
/* loaded from: classes.dex */
public class w extends v {
    /* JADX WARN: Multi-variable type inference failed */
    @kotlin.internal.f
    private static final <T> Iterator<T> d(@cka Iterator<? extends T> it) {
        bzs.j(it, "$receiver");
        return it;
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* compiled from: Iterators.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0015\n\u0000\n\u0002\u0010(\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\t\u0010\u0003\u001a\u00020\u0004H\u0096\u0002J\u000e\u0010\u0005\u001a\u00028\u0000H\u0096\u0002¢\u0006\u0002\u0010\u0006¨\u0006\u0007"}, aMD = {"kotlin/collections/CollectionsKt__IteratorsKt$iterator$1", "", "(Ljava/util/Enumeration;)V", "hasNext", "", "next", "()Ljava/lang/Object;", "kotlin-stdlib"}, k = 1)
    /* loaded from: classes2.dex */
    public static final class a<T> implements cay, Iterator<T> {
        final /* synthetic */ Enumeration dNJ;

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }

        a(Enumeration<T> enumeration) {
            this.dNJ = enumeration;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.dNJ.hasMoreElements();
        }

        @Override // java.util.Iterator
        public T next() {
            return (T) this.dNJ.nextElement();
        }
    }

    @cka
    public static final <T> Iterator<T> b(@cka Enumeration<T> enumeration) {
        bzs.j(enumeration, "$receiver");
        return new a(enumeration);
    }

    @cka
    public static final <T> Iterator<ai<T>> e(@cka Iterator<? extends T> it) {
        bzs.j(it, "$receiver");
        return new ak(it);
    }

    public static final <T> void a(@cka Iterator<? extends T> it, @cka bxp<? super T, kotlin.aq> bxpVar) {
        bzs.j(it, "$receiver");
        bzs.j(bxpVar, "operation");
        while (it.hasNext()) {
            bxpVar.invoke(it.next());
        }
    }
}
