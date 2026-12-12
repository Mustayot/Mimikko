package kotlin.text;

import def.bya;
import def.bzs;
import def.cay;
import def.cbx;
import def.ccb;
import def.ccq;
import def.cka;
import def.ckb;
import java.util.Iterator;
import java.util.NoSuchElementException;
import kotlin.an;

/* compiled from: Strings.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000\b\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001BJ\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012+\u0010\b\u001a'\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0006\u0012\u0012\u0012\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\n0\t¢\u0006\u0002\b\u000b¢\u0006\u0002\u0010\fJ\u000f\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u00020\u000eH\u0096\u0002R3\u0010\b\u001a'\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0006\u0012\u0012\u0012\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\n0\t¢\u0006\u0002\b\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000f"}, aMD = {"Lkotlin/text/DelimitedRangesSequence;", "Lkotlin/sequences/Sequence;", "Lkotlin/ranges/IntRange;", "input", "", "startIndex", "", "limit", "getNextMatch", "Lkotlin/Function2;", "Lkotlin/Pair;", "Lkotlin/ExtensionFunctionType;", "(Ljava/lang/CharSequence;IILkotlin/jvm/functions/Function2;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
final class f implements ccq<cbx> {
    private final int dNR;
    private final CharSequence dRw;
    private final bya<CharSequence, Integer, kotlin.v<Integer, Integer>> dRx;
    private final int limit;

    /* JADX WARN: Multi-variable type inference failed */
    public f(@cka CharSequence charSequence, int i, int i2, @cka bya<? super CharSequence, ? super Integer, kotlin.v<Integer, Integer>> byaVar) {
        bzs.j(charSequence, "input");
        bzs.j(byaVar, "getNextMatch");
        this.dRw = charSequence;
        this.dNR = i;
        this.limit = i2;
        this.dRx = byaVar;
    }

    /* compiled from: Strings.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000'\n\u0000\n\u0002\u0010(\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0013\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0003J\b\u0010\u0018\u001a\u00020\u0019H\u0002J\t\u0010\u001a\u001a\u00020\u001bH\u0096\u0002J\t\u0010\u001c\u001a\u00020\u0002H\u0096\u0002R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\tR\u001a\u0010\n\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\u0007\"\u0004\b\f\u0010\tR\u001c\u0010\r\u001a\u0004\u0018\u00010\u0002X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R\u001a\u0010\u0012\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0013\u0010\u0007\"\u0004\b\u0014\u0010\tR\u001a\u0010\u0015\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0016\u0010\u0007\"\u0004\b\u0017\u0010\t¨\u0006\u001d"}, aMD = {"kotlin/text/DelimitedRangesSequence$iterator$1", "", "Lkotlin/ranges/IntRange;", "(Lkotlin/text/DelimitedRangesSequence;)V", "counter", "", "getCounter", "()I", "setCounter", "(I)V", "currentStartIndex", "getCurrentStartIndex", "setCurrentStartIndex", "nextItem", "getNextItem", "()Lkotlin/ranges/IntRange;", "setNextItem", "(Lkotlin/ranges/IntRange;)V", "nextSearchIndex", "getNextSearchIndex", "setNextSearchIndex", "nextState", "getNextState", "setNextState", "calcNext", "", "hasNext", "", "next", "kotlin-stdlib"}, k = 1)
    public static final class a implements cay, Iterator<cbx> {
        private int dQK = -1;

        @ckb
        private cbx dRA;
        private int dRB;
        private int dRy;
        private int dRz;

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }

        a() {
            this.dRy = ccb.H(f.this.dNR, 0, f.this.dRw.length());
            this.dRz = this.dRy;
        }

        public final int aQt() {
            return this.dQK;
        }

        public final void rT(int i) {
            this.dQK = i;
        }

        public final int aQG() {
            return this.dRy;
        }

        public final void rY(int i) {
            this.dRy = i;
        }

        public final int aQH() {
            return this.dRz;
        }

        public final void rZ(int i) {
            this.dRz = i;
        }

        public final void a(@ckb cbx cbxVar) {
            this.dRA = cbxVar;
        }

        @ckb
        public final cbx aQI() {
            return this.dRA;
        }

        public final int aQJ() {
            return this.dRB;
        }

        public final void sa(int i) {
            this.dRB = i;
        }

        /* JADX WARN: Code restructure failed: missing block: B:9:0x0025, code lost:
        
            if (r6.dRB < r6.dRC.limit) goto L9;
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        private final void aQu() {
            if (this.dRz >= 0) {
                if (f.this.limit > 0) {
                    this.dRB++;
                }
                if (this.dRz <= f.this.dRw.length()) {
                    kotlin.v vVar = (kotlin.v) f.this.dRx.invoke(f.this.dRw, Integer.valueOf(this.dRz));
                    if (vVar == null) {
                        this.dRA = new cbx(this.dRy, p.E(f.this.dRw));
                        this.dRz = -1;
                    } else {
                        int intValue = ((Number) vVar.component1()).intValue();
                        int intValue2 = ((Number) vVar.component2()).intValue();
                        this.dRA = ccb.cA(this.dRy, intValue);
                        this.dRy = intValue + intValue2;
                        this.dRz = this.dRy + (intValue2 == 0 ? 1 : 0);
                    }
                    this.dQK = 1;
                    return;
                }
                this.dRA = new cbx(this.dRy, p.E(f.this.dRw));
                this.dRz = -1;
                this.dQK = 1;
                return;
            }
            this.dQK = 0;
            this.dRA = (cbx) null;
        }

        @Override // java.util.Iterator
        @cka
        /* renamed from: aQK, reason: merged with bridge method [inline-methods] */
        public cbx next() {
            if (this.dQK == -1) {
                aQu();
            }
            if (this.dQK == 0) {
                throw new NoSuchElementException();
            }
            cbx cbxVar = this.dRA;
            if (cbxVar == null) {
                throw new an("null cannot be cast to non-null type kotlin.ranges.IntRange");
            }
            this.dRA = (cbx) null;
            this.dQK = -1;
            return cbxVar;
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
    public Iterator<cbx> iterator() {
        return new a();
    }
}
