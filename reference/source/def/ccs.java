/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ccs
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Sequences.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ccs.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Sequences.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000H\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010(\n\u0002\b\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0011\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u001c\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0000\u001a+\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u0014\b\u0004\u0010\u0003\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00020\u00050\u0004H\u0087\b\u001a\u0012\u0010\u0006\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002\u001a&\u0010\u0007\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\b\b\u0000\u0010\u0002*\u00020\b2\u000e\u0010\t\u001a\n\u0012\u0006\u0012\u0004\u0018\u0001H\u00020\u0004\u001a<\u0010\u0007\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\b\b\u0000\u0010\u0002*\u00020\b2\u000e\u0010\n\u001a\n\u0012\u0006\u0012\u0004\u0018\u0001H\u00020\u00042\u0014\u0010\t\u001a\u0010\u0012\u0004\u0012\u0002H\u0002\u0012\u0006\u0012\u0004\u0018\u0001H\u00020\u000b\u001a=\u0010\u0007\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\b\b\u0000\u0010\u0002*\u00020\b2\b\u0010\f\u001a\u0004\u0018\u0001H\u00022\u0014\u0010\t\u001a\u0010\u0012\u0004\u0012\u0002H\u0002\u0012\u0006\u0012\u0004\u0018\u0001H\u00020\u000bH\u0007¢\u0006\u0002\u0010\r\u001a+\u0010\u000e\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u0012\u0010\u000f\u001a\n\u0012\u0006\b\u0001\u0012\u0002H\u00020\u0010\"\u0002H\u0002¢\u0006\u0002\u0010\u0011\u001a\u001f\u0010\u0012\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0013H\u0087\b\u001a\u001c\u0010\u0012\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0005\u001a\u001c\u0010\u0014\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0001\u001aC\u0010\u0015\u001a\b\u0012\u0004\u0012\u0002H\u00160\u0001\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\u0016*\b\u0012\u0004\u0012\u0002H\u00020\u00012\u0018\u0010\u0003\u001a\u0014\u0012\u0004\u0012\u0002H\u0002\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00160\u00050\u000bH\u0002¢\u0006\u0002\b\u0017\u001a)\u0010\u0015\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00020\u00180\u0001H\u0007¢\u0006\u0002\b\u0019\u001a\"\u0010\u0015\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00020\u00010\u0001\u001a@\u0010\u001a\u001a\u001a\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00020\u001c\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00160\u001c0\u001b\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\u0016*\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00160\u001b0\u0001¨\u0006\u001d"}, aMD = {"Sequence", "Lkotlin/sequences/Sequence;", "T", "iterator", "Lkotlin/Function0;", "", "emptySequence", "generateSequence", "", "nextFunction", "seedFunction", "Lkotlin/Function1;", "seed", "(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;", "sequenceOf", "elements", "", "([Ljava/lang/Object;)Lkotlin/sequences/Sequence;", "asSequence", "Ljava/util/Enumeration;", "constrainOnce", "flatten", "R", "flatten$SequencesKt__SequencesKt", "", "flattenSequenceOfIterable", "unzip", "Lkotlin/Pair;", "", "kotlin-stdlib"}, aME = "kotlin/sequences/SequencesKt", aMG = 1, k = 5)
/* loaded from: classes3.dex */
public class ccs {

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0004\n\u0002\b\u0006\u0010\u0000\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u0001\"\u0004\b\u0001\u0010\u00022\u0006\u0010\u0003\u001a\u0002H\u0001H\n¢\u0006\u0004\b\u0004\u0010\u0005"}, aMD = {"<anonymous>", "T", "R", "it", "invoke", "(Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3)
    static final class e<T> extends bzt implements bxp<T, T> {
        public static final e INSTANCE = new e();

        e() {
            super(1);
        }

        @Override // def.bxp
        public final T invoke(T t) {
            return t;
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u000f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004H\u0096\u0002¨\u0006\u0005"}, aMD = {"kotlin/sequences/SequencesKt__SequencesKt$Sequence$1", "Lkotlin/sequences/Sequence;", "(Lkotlin/jvm/functions/Function0;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
    public static final class a<T> implements ccq<T> {
        final /* synthetic */ bxo dNI;

        public a(bxo bxoVar) {
            this.dNI = bxoVar;
        }

        @Override // def.ccq
        @cka
        public Iterator<T> iterator() {
            return (Iterator) this.dNI.invoke();
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u000f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004H\u0096\u0002¨\u0006\u0005¸\u0006\u0000"}, aMD = {"kotlin/sequences/SequencesKt__SequencesKt$Sequence$1", "Lkotlin/sequences/Sequence;", "(Lkotlin/jvm/functions/Function0;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
    public static final class b<T> implements ccq<T> {
        final /* synthetic */ Iterator dQY;

        public b(Iterator it) {
            this.dQY = it;
        }

        @Override // def.ccq
        @cka
        public Iterator<T> iterator() {
            return this.dQY;
        }
    }

    @kotlin.internal.f
    private static final <T> ccq<T> d(bxo<? extends Iterator<? extends T>> bxoVar) {
        return new a(bxoVar);
    }

    @cka
    public static final <T> ccq<T> g(@cka Iterator<? extends T> it) {
        bzs.j(it, "$receiver");
        return ccr.e(new b(it));
    }

    @kotlin.internal.f
    private static final <T> ccq<T> c(@cka Enumeration<T> enumeration) {
        return ccr.g(kotlin.collections.t.b(enumeration));
    }

    @cka
    public static final <T> ccq<T> ag(@cka T... tArr) {
        bzs.j(tArr, "elements");
        return tArr.length == 0 ? ccr.aQz() : kotlin.collections.l.T(tArr);
    }

    @cka
    public static final <T> ccq<T> aQz() {
        return cck.dQI;
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010(\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0004H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "", "T", "it", "Lkotlin/sequences/Sequence;", "invoke"}, k = 3)
    static final class c<T> extends bzt implements bxp<ccq<? extends T>, Iterator<? extends T>> {
        public static final c INSTANCE = new c();

        c() {
            super(1);
        }

        @Override // def.bxp
        @cka
        public final Iterator<T> invoke(@cka ccq<? extends T> ccqVar) {
            bzs.j(ccqVar, "it");
            return ccqVar.iterator();
        }
    }

    @cka
    public static final <T> ccq<T> b(@cka ccq<? extends ccq<? extends T>> ccqVar) {
        bzs.j(ccqVar, "$receiver");
        return a(ccqVar, c.INSTANCE);
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010(\n\u0002\b\u0002\n\u0002\u0010\u001c\n\u0000\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0004H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "", "T", "it", "", "invoke"}, k = 3)
    static final class d<T> extends bzt implements bxp<Iterable<? extends T>, Iterator<? extends T>> {
        public static final d INSTANCE = new d();

        d() {
            super(1);
        }

        @Override // def.bxp
        @cka
        public final Iterator<T> invoke(@cka Iterable<? extends T> iterable) {
            bzs.j(iterable, "it");
            return iterable.iterator();
        }
    }

    @bwz(name = "flattenSequenceOfIterable")
    @cka
    public static final <T> ccq<T> c(@cka ccq<? extends Iterable<? extends T>> ccqVar) {
        bzs.j(ccqVar, "$receiver");
        return a(ccqVar, d.INSTANCE);
    }

    private static final <T, R> ccq<R> a(@cka ccq<? extends T> ccqVar, bxp<? super T, ? extends Iterator<? extends R>> bxpVar) {
        if (ccqVar instanceof ccy) {
            return ((ccy) ccqVar).h(bxpVar);
        }
        return new ccm(ccqVar, e.INSTANCE, bxpVar);
    }

    @cka
    public static final <T, R> kotlin.v<List<T>, List<R>> d(@cka ccq<? extends kotlin.v<? extends T, ? extends R>> ccqVar) {
        bzs.j(ccqVar, "$receiver");
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (kotlin.v<? extends T, ? extends R> vVar : ccqVar) {
            arrayList.add(vVar.getFirst());
            arrayList2.add(vVar.getSecond());
        }
        return kotlin.al.m(arrayList, arrayList2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @cka
    public static final <T> ccq<T> e(@cka ccq<? extends T> ccqVar) {
        bzs.j(ccqVar, "$receiver");
        return ccqVar instanceof cce ? ccqVar : new cce(ccqVar);
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\f\n\u0002\b\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\u0010\u0000\u001a\u0004\u0018\u0001H\u0001\"\b\b\u0000\u0010\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u0002H\u0001H\n¢\u0006\u0004\b\u0004\u0010\u0005"}, aMD = {"<anonymous>", "T", "", "it", "invoke", "(Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3)
    static final class f<T> extends bzt implements bxp<T, T> {
        final /* synthetic */ bxo $nextFunction;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        f(bxo bxoVar) {
            super(1);
            this.$nextFunction = bxoVar;
        }

        @Override // def.bxp
        @ckb
        public final T invoke(@cka T t) {
            bzs.j(t, "it");
            return (T) this.$nextFunction.invoke();
        }
    }

    @cka
    public static final <T> ccq<T> e(@cka bxo<? extends T> bxoVar) {
        bzs.j(bxoVar, "nextFunction");
        return ccr.e(new ccn(bxoVar, new f(bxoVar)));
    }

    @kotlin.internal.g
    @cka
    public static final <T> ccq<T> h(@ckb T t, @cka bxp<? super T, ? extends T> bxpVar) {
        bzs.j(bxpVar, "nextFunction");
        if (t == null) {
            return cck.dQI;
        }
        return new ccn(new g(t), bxpVar);
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\f\n\u0002\b\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\u0010\u0000\u001a\u0004\u0018\u0001H\u0001\"\b\b\u0000\u0010\u0001*\u00020\u0002H\n¢\u0006\u0004\b\u0003\u0010\u0004"}, aMD = {"<anonymous>", "T", "", "invoke", "()Ljava/lang/Object;"}, k = 3)
    static final class g<T> extends bzt implements bxo<T> {
        final /* synthetic */ Object $seed;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        g(Object obj) {
            super(0);
            this.$seed = obj;
        }

        @Override // def.bxo
        @ckb
        public final T invoke() {
            return (T) this.$seed;
        }
    }

    @cka
    public static final <T> ccq<T> a(@cka bxo<? extends T> bxoVar, @cka bxp<? super T, ? extends T> bxpVar) {
        bzs.j(bxoVar, "seedFunction");
        bzs.j(bxpVar, "nextFunction");
        return new ccn(bxoVar, bxpVar);
    }
}
