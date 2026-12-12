/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ccj
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Sequences.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ccj.smali
 * ========================================================================= */
package def;

import java.util.Iterator;

/* compiled from: Sequences.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010(\n\u0000\b\u0000\u0018\u0000*\u0004\b\u0000\u0010\u00012\b\u0012\u0004\u0012\u0002H\u00010\u0002B'\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0002\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0002\u0010\u0007J\u000f\u0010\b\u001a\b\u0012\u0004\u0012\u00028\u00000\tH\u0096\u0002R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0002X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\n"}, aMD = {"Lkotlin/sequences/DropWhileSequence;", "T", "Lkotlin/sequences/Sequence;", "sequence", "predicate", "Lkotlin/Function1;", "", "(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
public final class ccj<T> implements ccq<T> {
    private final ccq<T> dQC;
    private final bxp<T, Boolean> dQE;

    /* JADX WARN: Multi-variable type inference failed */
    public ccj(@cka ccq<? extends T> ccqVar, @cka bxp<? super T, Boolean> bxpVar) {
        bzs.j(ccqVar, "sequence");
        bzs.j(bxpVar, "predicate");
        this.dQC = ccqVar;
        this.dQE = bxpVar;
    }

    /* compiled from: Sequences.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000#\n\u0000\n\u0002\u0010(\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u000e\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0012\u001a\u00020\u0013H\u0002J\t\u0010\u0014\u001a\u00020\u0015H\u0096\u0002J\u000e\u0010\u0016\u001a\u00028\u0000H\u0096\u0002¢\u0006\u0002\u0010\u000eR\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00028\u00000\u0001¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u001e\u0010\f\u001a\u0004\u0018\u00018\u0000X\u0086\u000e¢\u0006\u0010\n\u0002\u0010\u0011\u001a\u0004\b\r\u0010\u000e\"\u0004\b\u000f\u0010\u0010¨\u0006\u0017"}, aMD = {"kotlin/sequences/DropWhileSequence$iterator$1", "", "(Lkotlin/sequences/DropWhileSequence;)V", "dropState", "", "getDropState", "()I", "setDropState", "(I)V", "iterator", "getIterator", "()Ljava/util/Iterator;", "nextItem", "getNextItem", "()Ljava/lang/Object;", "setNextItem", "(Ljava/lang/Object;)V", "Ljava/lang/Object;", "drop", "", "hasNext", "", "next", "kotlin-stdlib"}, k = 1)
    public static final class a implements cay, Iterator<T> {
        private int dQF = -1;

        @ckb
        private T dQG;

        @cka
        private final Iterator<T> iterator;

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }

        a() {
            this.iterator = ccj.this.dQC.iterator();
        }

        @cka
        public final Iterator<T> uY() {
            return this.iterator;
        }

        public final int aQr() {
            return this.dQF;
        }

        public final void rQ(int i) {
            this.dQF = i;
        }

        @ckb
        public final T aQs() {
            return this.dQG;
        }

        public final void dG(@ckb T t) {
            this.dQG = t;
        }

        private final void drop() {
            while (this.iterator.hasNext()) {
                T next = this.iterator.next();
                if (!((Boolean) ccj.this.dQE.invoke(next)).booleanValue()) {
                    this.dQG = next;
                    this.dQF = 1;
                    return;
                }
            }
            this.dQF = 0;
        }

        @Override // java.util.Iterator
        public T next() {
            if (this.dQF == -1) {
                drop();
            }
            if (this.dQF == 1) {
                T t = this.dQG;
                this.dQG = null;
                this.dQF = 0;
                return t;
            }
            return this.iterator.next();
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (this.dQF == -1) {
                drop();
            }
            return this.dQF == 1 || this.iterator.hasNext();
        }
    }

    @Override // def.ccq
    @cka
    public Iterator<T> iterator() {
        return new a();
    }
}
