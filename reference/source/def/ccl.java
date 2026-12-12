/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ccl
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Sequences.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ccl.smali
 * ========================================================================= */
package def;

import java.util.Iterator;
import java.util.NoSuchElementException;

/* compiled from: Sequences.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000\b\u0000\u0018\u0000*\u0004\b\u0000\u0010\u00012\b\u0012\u0004\u0012\u0002H\u00010\u0002B1\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0002\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00050\u0007¢\u0006\u0002\u0010\bJ\u000f\u0010\t\u001a\b\u0012\u0004\u0012\u00028\u00000\nH\u0096\u0002R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00050\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0002X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000b"}, aMD = {"Lkotlin/sequences/FilteringSequence;", "T", "Lkotlin/sequences/Sequence;", "sequence", "sendWhen", "", "predicate", "Lkotlin/Function1;", "(Lkotlin/sequences/Sequence;ZLkotlin/jvm/functions/Function1;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
public final class ccl<T> implements ccq<T> {
    private final ccq<T> dQC;
    private final bxp<T, Boolean> dQE;
    private final boolean dQJ;

    /* JADX WARN: Multi-variable type inference failed */
    public ccl(@cka ccq<? extends T> ccqVar, boolean z, @cka bxp<? super T, Boolean> bxpVar) {
        bzs.j(ccqVar, "sequence");
        bzs.j(bxpVar, "predicate");
        this.dQC = ccqVar;
        this.dQJ = z;
        this.dQE = bxpVar;
    }

    public /* synthetic */ ccl(ccq ccqVar, boolean z, bxp bxpVar, int i, bzf bzfVar) {
        this(ccqVar, (i & 2) != 0 ? true : z, bxpVar);
    }

    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000#\n\u0000\n\u0002\u0010(\n\u0002\b\u000b\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0012\u001a\u00020\u0013H\u0002J\t\u0010\u0014\u001a\u00020\u0015H\u0096\u0002J\u000e\u0010\u0016\u001a\u00028\u0000H\u0096\u0002¢\u0006\u0002\u0010\bR\u0017\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0001¢\u0006\b\n\u0000\u001a\u0004\b\u0004\u0010\u0005R\u001e\u0010\u0006\u001a\u0004\u0018\u00018\u0000X\u0086\u000e¢\u0006\u0010\n\u0002\u0010\u000b\u001a\u0004\b\u0007\u0010\b\"\u0004\b\t\u0010\nR\u001a\u0010\f\u001a\u00020\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011¨\u0006\u0017"}, aMD = {"kotlin/sequences/FilteringSequence$iterator$1", "", "(Lkotlin/sequences/FilteringSequence;)V", "iterator", "getIterator", "()Ljava/util/Iterator;", "nextItem", "getNextItem", "()Ljava/lang/Object;", "setNextItem", "(Ljava/lang/Object;)V", "Ljava/lang/Object;", "nextState", "", "getNextState", "()I", "setNextState", "(I)V", "calcNext", "", "hasNext", "", "next", "kotlin-stdlib"}, k = 1)
    public static final class a implements cay, Iterator<T> {

        @ckb
        private T dQG;
        private int dQK = -1;

        @cka
        private final Iterator<T> iterator;

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }

        a() {
            this.iterator = ccl.this.dQC.iterator();
        }

        @cka
        public final Iterator<T> uY() {
            return this.iterator;
        }

        public final int aQt() {
            return this.dQK;
        }

        public final void rT(int i) {
            this.dQK = i;
        }

        @ckb
        public final T aQs() {
            return this.dQG;
        }

        public final void dG(@ckb T t) {
            this.dQG = t;
        }

        private final void aQu() {
            while (this.iterator.hasNext()) {
                T next = this.iterator.next();
                if (((Boolean) ccl.this.dQE.invoke(next)).booleanValue() == ccl.this.dQJ) {
                    this.dQG = next;
                    this.dQK = 1;
                    return;
                }
            }
            this.dQK = 0;
        }

        @Override // java.util.Iterator
        public T next() {
            if (this.dQK == -1) {
                aQu();
            }
            if (this.dQK == 0) {
                throw new NoSuchElementException();
            }
            T t = this.dQG;
            this.dQG = null;
            this.dQK = -1;
            return t;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (this.dQK == -1) {
                aQu();
            }
            return this.dQK == 1;
        }
    }

    @Override // def.ccq
    @cka
    public Iterator<T> iterator() {
        return new a();
    }
}
