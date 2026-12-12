package kotlin.collections;

import def.bwc;
import def.bwj;
import def.bwl;
import def.bwo;
import def.bwp;
import def.bya;
import def.bzp;
import def.bzs;
import def.ccq;
import def.cka;
import def.ckb;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: SlidingWindow.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000*\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010(\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u0018\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\u0000\u001aH\u0010\u0005\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\b0\u00070\u0006\"\u0004\b\u0000\u0010\b2\f\u0010\t\u001a\b\u0012\u0004\u0012\u0002H\b0\u00062\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u000bH\u0000\u001aD\u0010\r\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\b0\u00070\u000e\"\u0004\b\u0000\u0010\b*\b\u0012\u0004\u0012\u0002H\b0\u000e2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u000bH\u0000¨\u0006\u000f"}, aMD = {"checkWindowSizeStep", "", "size", "", "step", "windowedIterator", "", "", "T", "iterator", "partialWindows", "", "reuseBuffer", "windowedSequence", "Lkotlin/sequences/Sequence;", "kotlin-stdlib"}, k = 2)
/* loaded from: classes2.dex */
public final class bf {

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u000f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004H\u0096\u0002¨\u0006\u0005¸\u0006\u0000"}, aMD = {"kotlin/sequences/SequencesKt__SequencesKt$Sequence$1", "Lkotlin/sequences/Sequence;", "(Lkotlin/jvm/functions/Function0;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
    public static final class b<T> implements ccq<List<? extends T>> {
        final /* synthetic */ ccq dNT;
        final /* synthetic */ int dNU;
        final /* synthetic */ int dNV;
        final /* synthetic */ boolean dNW;
        final /* synthetic */ boolean dNX;

        public b(ccq ccqVar, int i, int i2, boolean z, boolean z2) {
            this.dNT = ccqVar;
            this.dNU = i;
            this.dNV = i2;
            this.dNW = z;
            this.dNX = z2;
        }

        @Override // def.ccq
        @cka
        public Iterator<List<? extends T>> iterator() {
            return bf.a(this.dNT.iterator(), this.dNU, this.dNV, this.dNW, this.dNX);
        }
    }

    public static final void cu(int i, int i2) {
        String str;
        if (i > 0 && i2 > 0) {
            return;
        }
        if (i != i2) {
            str = "Both size " + i + " and step " + i2 + " must be greater than zero.";
        } else {
            str = "size " + i + " must be greater than zero.";
        }
        throw new IllegalArgumentException(str.toString());
    }

    @cka
    public static final <T> ccq<List<T>> a(@cka ccq<? extends T> ccqVar, int i, int i2, boolean z, boolean z2) {
        bzs.j(ccqVar, "$receiver");
        cu(i, i2);
        return new b(ccqVar, i, i2, z, z2);
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* compiled from: SlidingWindow.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00020\u00040\u0003H\n¢\u0006\u0004\b\u0005\u0010\u0006"}, aMD = {"<anonymous>", "", "T", "Lkotlin/coroutines/experimental/SequenceBuilder;", "", "invoke", "(Lkotlin/coroutines/experimental/SequenceBuilder;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;"}, k = 3)
    static final class a<T> extends bwp implements bya<bwj<? super List<? extends T>>, bwc<? super kotlin.aq>, Object> {
        final /* synthetic */ Iterator $iterator;
        final /* synthetic */ boolean $partialWindows;
        final /* synthetic */ boolean $reuseBuffer;
        final /* synthetic */ int $size;
        final /* synthetic */ int $step;
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        private bwj p$;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        a(int i, int i2, Iterator it, boolean z, boolean z2, bwc bwcVar) {
            super(2, bwcVar);
            this.$step = i;
            this.$size = i2;
            this.$iterator = it;
            this.$reuseBuffer = z;
            this.$partialWindows = z2;
        }

        @cka
        public final bwc<kotlin.aq> create(@cka bwj<? super List<? extends T>> bwjVar, @cka bwc<? super kotlin.aq> bwcVar) {
            bzs.j(bwjVar, "$receiver");
            bzs.j(bwcVar, "continuation");
            a aVar = new a(this.$step, this.$size, this.$iterator, this.$reuseBuffer, this.$partialWindows, bwcVar);
            aVar.p$ = bwjVar;
            return aVar;
        }

        @Override // def.bwp
        public /* bridge */ /* synthetic */ bwc create(Object obj, bwc bwcVar) {
            return create((bwj) obj, (bwc<? super kotlin.aq>) bwcVar);
        }

        @Override // def.bya
        @ckb
        public final Object invoke(@cka bwj<? super List<? extends T>> bwjVar, @cka bwc<? super kotlin.aq> bwcVar) {
            bzs.j(bwjVar, "$receiver");
            bzs.j(bwcVar, "continuation");
            return ((a) create((bwj) bwjVar, bwcVar)).doResume(kotlin.aq.dNh, null);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Removed duplicated region for block: B:17:0x0152  */
        /* JADX WARN: Removed duplicated region for block: B:24:0x017d  */
        /* JADX WARN: Removed duplicated region for block: B:37:0x0107  */
        /* JADX WARN: Removed duplicated region for block: B:51:0x0147  */
        /* JADX WARN: Removed duplicated region for block: B:61:0x00bd  */
        /* JADX WARN: Removed duplicated region for block: B:66:0x008d  */
        /* JADX WARN: Removed duplicated region for block: B:89:0x00f1 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:90:0x00c1  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:21:0x0174 -> B:14:0x0177). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:42:0x013a -> B:33:0x013d). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:67:0x00b6 -> B:55:0x00b9). Please report as a decompilation issue!!! */
        @Override // def.bwp
        @ckb
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object doResume(@ckb Object obj, @ckb Throwable th) {
            bwj bwjVar;
            Object obj2;
            a<T> aVar;
            int i;
            Iterator it;
            ArrayList arrayList;
            int i2;
            Object obj3;
            a<T> aVar2;
            bwj bwjVar2;
            int i3;
            Iterator it2;
            Object a;
            ba baVar;
            ba baVar2;
            int i4;
            bwj bwjVar3;
            ba baVar3;
            Object aNV = bwo.aNV();
            switch (this.label) {
                case 0:
                    if (th != null) {
                        throw th;
                    }
                    bwj bwjVar4 = this.p$;
                    int i5 = this.$step - this.$size;
                    if (i5 >= 0) {
                        arrayList = new ArrayList(this.$size);
                        i2 = 0;
                        obj3 = aNV;
                        aVar2 = this;
                        bwjVar2 = bwjVar4;
                        i3 = i5;
                        it2 = this.$iterator;
                        while (it2.hasNext()) {
                            Object next = it2.next();
                            if (i2 > 0) {
                                i2--;
                            } else {
                                arrayList.add(next);
                                if (arrayList.size() == aVar2.$size) {
                                    aVar2.L$0 = bwjVar2;
                                    aVar2.I$0 = i3;
                                    aVar2.L$1 = arrayList;
                                    aVar2.I$1 = i2;
                                    aVar2.L$2 = next;
                                    aVar2.L$3 = it2;
                                    aVar2.label = 1;
                                    Object a2 = bwjVar2.a((bwj) arrayList, (bwc<? super kotlin.aq>) aVar2);
                                    bzp.mark(2);
                                    if (a2 == obj3) {
                                        return obj3;
                                    }
                                    if (aVar2.$reuseBuffer) {
                                        arrayList = new ArrayList(aVar2.$size);
                                    } else {
                                        arrayList.clear();
                                    }
                                    i2 = i3;
                                    while (it2.hasNext()) {
                                    }
                                }
                            }
                        }
                        if ((!arrayList.isEmpty()) && (aVar2.$partialWindows || arrayList.size() == aVar2.$size)) {
                            aVar2.I$0 = i3;
                            aVar2.L$0 = arrayList;
                            aVar2.I$1 = i2;
                            aVar2.label = 2;
                            a = bwjVar2.a((bwj) arrayList, (bwc<? super kotlin.aq>) aVar2);
                            bzp.mark(2);
                            if (a == obj3) {
                                return obj3;
                            }
                        }
                        return kotlin.aq.dNh;
                    }
                    ba baVar4 = new ba(this.$size);
                    bwjVar = bwjVar4;
                    obj2 = aNV;
                    aVar = this;
                    i = i5;
                    it = this.$iterator;
                    baVar = baVar4;
                    while (it.hasNext()) {
                        Object next2 = it.next();
                        baVar.add((ba) next2);
                        if (baVar.isFull()) {
                            List arrayList2 = aVar.$reuseBuffer ? baVar : new ArrayList(baVar);
                            aVar.L$0 = bwjVar;
                            aVar.I$0 = i;
                            aVar.L$1 = baVar;
                            aVar.L$2 = next2;
                            aVar.L$3 = it;
                            aVar.label = 3;
                            Object a3 = bwjVar.a((bwj) arrayList2, (bwc<? super kotlin.aq>) aVar);
                            bzp.mark(2);
                            baVar3 = baVar;
                            if (a3 == obj2) {
                                return obj2;
                            }
                            baVar3.rx(aVar.$step);
                            baVar = baVar3;
                            while (it.hasNext()) {
                            }
                        }
                    }
                    if (aVar.$partialWindows) {
                        baVar2 = baVar;
                        i4 = i;
                        bwjVar3 = bwjVar;
                        if (baVar2.size() <= aVar.$step) {
                            List arrayList3 = aVar.$reuseBuffer ? baVar2 : new ArrayList(baVar2);
                            aVar.L$0 = bwjVar3;
                            aVar.I$0 = i4;
                            aVar.L$1 = baVar2;
                            aVar.label = 4;
                            Object a4 = bwjVar3.a((bwj) arrayList3, (bwc<? super kotlin.aq>) aVar);
                            bzp.mark(2);
                            if (a4 == obj2) {
                                return obj2;
                            }
                            baVar2.rx(aVar.$step);
                            if (baVar2.size() <= aVar.$step) {
                                if (true ^ baVar2.isEmpty()) {
                                    aVar.I$0 = i4;
                                    aVar.L$0 = baVar2;
                                    aVar.label = 5;
                                    Object a5 = bwjVar3.a((bwj) baVar2, (bwc<? super kotlin.aq>) aVar);
                                    bzp.mark(2);
                                    if (a5 == obj2) {
                                        return obj2;
                                    }
                                }
                            }
                        }
                    }
                    return kotlin.aq.dNh;
                case 1:
                    it2 = (Iterator) this.L$3;
                    Object obj4 = this.L$2;
                    int i6 = this.I$1;
                    arrayList = (ArrayList) this.L$1;
                    int i7 = this.I$0;
                    bwjVar2 = (bwj) this.L$0;
                    if (th != null) {
                        throw th;
                    }
                    obj3 = aNV;
                    i3 = i7;
                    aVar2 = this;
                    if (aVar2.$reuseBuffer) {
                    }
                    i2 = i3;
                    while (it2.hasNext()) {
                    }
                    if (!arrayList.isEmpty()) {
                        aVar2.I$0 = i3;
                        aVar2.L$0 = arrayList;
                        aVar2.I$1 = i2;
                        aVar2.label = 2;
                        a = bwjVar2.a((bwj) arrayList, (bwc<? super kotlin.aq>) aVar2);
                        bzp.mark(2);
                        if (a == obj3) {
                        }
                        break;
                    }
                    return kotlin.aq.dNh;
                case 2:
                    int i8 = this.I$1;
                    int i9 = this.I$0;
                    if (th != null) {
                        throw th;
                    }
                    return kotlin.aq.dNh;
                case 3:
                    it = (Iterator) this.L$3;
                    Object obj5 = this.L$2;
                    ba baVar5 = (ba) this.L$1;
                    i = this.I$0;
                    bwjVar = (bwj) this.L$0;
                    if (th != null) {
                        throw th;
                    }
                    obj2 = aNV;
                    aVar = this;
                    baVar3 = baVar5;
                    baVar3.rx(aVar.$step);
                    baVar = baVar3;
                    while (it.hasNext()) {
                    }
                    if (aVar.$partialWindows) {
                    }
                    return kotlin.aq.dNh;
                case 4:
                    baVar2 = (ba) this.L$1;
                    i4 = this.I$0;
                    bwjVar3 = (bwj) this.L$0;
                    if (th != null) {
                        throw th;
                    }
                    obj2 = aNV;
                    aVar = this;
                    baVar2.rx(aVar.$step);
                    if (baVar2.size() <= aVar.$step) {
                    }
                    break;
                case 5:
                    int i10 = this.I$0;
                    if (th != null) {
                        throw th;
                    }
                    return kotlin.aq.dNh;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    @cka
    public static final <T> Iterator<List<T>> a(@cka Iterator<? extends T> it, int i, int i2, boolean z, boolean z2) {
        bzs.j(it, "iterator");
        return !it.hasNext() ? ab.dNL : bwl.b(new a(i2, i, it, z2, z, null));
    }
}
