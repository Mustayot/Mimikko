/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ccn
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Sequences.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ccn.smali
 * ========================================================================= */
package def;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* compiled from: Sequences.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000$\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000\b\u0002\u0018\u0000*\b\b\u0000\u0010\u0001*\u00020\u00022\b\u0012\u0004\u0012\u0002H\u00010\u0003B+\u0012\u000e\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00018\u00000\u0005\u0012\u0014\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00028\u0000\u0012\u0006\u0012\u0004\u0018\u00018\u00000\u0007¢\u0006\u0002\u0010\bJ\u000f\u0010\t\u001a\b\u0012\u0004\u0012\u00028\u00000\nH\u0096\u0002R\u0016\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00018\u00000\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0006\u001a\u0010\u0012\u0004\u0012\u00028\u0000\u0012\u0006\u0012\u0004\u0018\u00018\u00000\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000b"}, aMD = {"Lkotlin/sequences/GeneratorSequence;", "T", "", "Lkotlin/sequences/Sequence;", "getInitialValue", "Lkotlin/Function0;", "getNextValue", "Lkotlin/Function1;", "(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
final class ccn<T> implements ccq<T> {
    private final bxo<T> dQQ;
    private final bxp<T, T> dQR;

    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000#\n\u0000\n\u0002\u0010(\n\u0002\b\b\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u000f\u001a\u00020\u0010H\u0002J\t\u0010\u0011\u001a\u00020\u0012H\u0096\u0002J\u000e\u0010\u0013\u001a\u00028\u0000H\u0096\u0002¢\u0006\u0002\u0010\u0005R\u001e\u0010\u0003\u001a\u0004\u0018\u00018\u0000X\u0086\u000e¢\u0006\u0010\n\u0002\u0010\b\u001a\u0004\b\u0004\u0010\u0005\"\u0004\b\u0006\u0010\u0007R\u001a\u0010\t\u001a\u00020\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\f\"\u0004\b\r\u0010\u000e¨\u0006\u0014"}, aMD = {"kotlin/sequences/GeneratorSequence$iterator$1", "", "(Lkotlin/sequences/GeneratorSequence;)V", "nextItem", "getNextItem", "()Ljava/lang/Object;", "setNextItem", "(Ljava/lang/Object;)V", "Ljava/lang/Object;", "nextState", "", "getNextState", "()I", "setNextState", "(I)V", "calcNext", "", "hasNext", "", "next", "kotlin-stdlib"}, k = 1)
    public static final class a implements cay, Iterator<T> {

        @ckb
        private T dQG;
        private int dQK = -2;

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }

        a() {
        }

        @ckb
        public final T aQs() {
            return this.dQG;
        }

        public final void dG(@ckb T t) {
            this.dQG = t;
        }

        public final int aQt() {
            return this.dQK;
        }

        public final void rT(int i) {
            this.dQK = i;
        }

        private final void aQu() {
            T t;
            if (this.dQK == -2) {
                t = (T) ccn.this.dQQ.invoke();
            } else {
                bxp bxpVar = ccn.this.dQR;
                T t2 = this.dQG;
                if (t2 == null) {
                    bzs.aPe();
                }
                t = (T) bxpVar.invoke(t2);
            }
            this.dQG = t;
            this.dQK = this.dQG == null ? 0 : 1;
        }

        @Override // java.util.Iterator
        @cka
        public T next() {
            if (this.dQK < 0) {
                aQu();
            }
            if (this.dQK == 0) {
                throw new NoSuchElementException();
            }
            T t = this.dQG;
            if (t == null) {
                throw new kotlin.an("null cannot be cast to non-null type T");
            }
            this.dQK = -1;
            return t;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (this.dQK < 0) {
                aQu();
            }
            return this.dQK == 1;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ccn(@cka bxo<? extends T> bxoVar, @cka bxp<? super T, ? extends T> bxpVar) {
        bzs.j(bxoVar, "getInitialValue");
        bzs.j(bxpVar, "getNextValue");
        this.dQQ = bxoVar;
        this.dQR = bxpVar;
    }

    @Override // def.ccq
    @cka
    public Iterator<T> iterator() {
        return new a();
    }
}
