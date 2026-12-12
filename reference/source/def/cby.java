/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cby
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Progressions.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cby.smali
 * ========================================================================= */
package def;

/* compiled from: Progressions.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u001c\n\u0002\u0010\t\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0016\u0018\u0000 \u00182\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0018B\u001f\b\u0000\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0006\u0010\u0004\u001a\u00020\u0002\u0012\u0006\u0010\u0005\u001a\u00020\u0002¢\u0006\u0002\u0010\u0006J\u0013\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0096\u0002J\b\u0010\u0011\u001a\u00020\u0012H\u0016J\b\u0010\u0013\u001a\u00020\u000eH\u0016J\t\u0010\u0014\u001a\u00020\u0015H\u0096\u0002J\b\u0010\u0016\u001a\u00020\u0017H\u0016R\u0011\u0010\u0007\u001a\u00020\u0002¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\n\u001a\u00020\u0002¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0002¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\t¨\u0006\u0019"}, aMD = {"Lkotlin/ranges/LongProgression;", "", "", "start", "endInclusive", "step", "(JJJ)V", "first", "getFirst", "()J", "last", "getLast", "getStep", "equals", "", "other", "", "hashCode", "", "isEmpty", "iterator", "Lkotlin/collections/LongIterator;", "toString", "", "Companion", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
public class cby implements cay, Iterable<Long> {
    public static final a dQm = new a(null);
    private final long dQj;
    private final long dQk;
    private final long dQl;

    public cby(long j, long j2, long j3) {
        if (j3 == 0) {
            throw new IllegalArgumentException("Step must be non-zero");
        }
        this.dQj = j;
        this.dQk = kotlin.internal.m.i(j, j2, j3);
        this.dQl = j3;
    }

    public final long aPK() {
        return this.dQj;
    }

    public final long aPL() {
        return this.dQk;
    }

    public final long aPM() {
        return this.dQl;
    }

    @Override // java.lang.Iterable
    @cka
    /* renamed from: aPN, reason: merged with bridge method [inline-methods] */
    public kotlin.collections.am iterator() {
        return new cbz(this.dQj, this.dQk, this.dQl);
    }

    public boolean isEmpty() {
        if (this.dQl > 0) {
            if (this.dQj <= this.dQk) {
                return false;
            }
        } else if (this.dQj >= this.dQk) {
            return false;
        }
        return true;
    }

    public boolean equals(@ckb Object obj) {
        if (obj instanceof cby) {
            if (!isEmpty() || !((cby) obj).isEmpty()) {
                cby cbyVar = (cby) obj;
                if (this.dQj != cbyVar.dQj || this.dQk != cbyVar.dQk || this.dQl != cbyVar.dQl) {
                }
            }
            return true;
        }
        return false;
    }

    public int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        long j = 31;
        return (int) ((j * (((this.dQj ^ (this.dQj >>> 32)) * j) + (this.dQk ^ (this.dQk >>> 32)))) + (this.dQl ^ (this.dQl >>> 32)));
    }

    @cka
    public String toString() {
        StringBuilder sb;
        long j;
        if (this.dQl > 0) {
            sb = new StringBuilder();
            sb.append("");
            sb.append(this.dQj);
            sb.append("..");
            sb.append(this.dQk);
            sb.append(" step ");
            j = this.dQl;
        } else {
            sb = new StringBuilder();
            sb.append("");
            sb.append(this.dQj);
            sb.append(" downTo ");
            sb.append(this.dQk);
            sb.append(" step ");
            j = -this.dQl;
        }
        sb.append(j);
        return sb.toString();
    }

    /* compiled from: Progressions.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\b\u001a\u00020\u0006¨\u0006\t"}, aMD = {"Lkotlin/ranges/LongProgression$Companion;", "", "()V", "fromClosedRange", "Lkotlin/ranges/LongProgression;", "rangeStart", "", "rangeEnd", "step", "kotlin-runtime"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }

        @cka
        public final cby j(long j, long j2, long j3) {
            return new cby(j, j2, j3);
        }
    }
}
