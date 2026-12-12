/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cbv
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Progressions.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cbv.smali
 * ========================================================================= */
package def;

/* compiled from: Progressions.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u001c\n\u0002\u0010\b\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0016\u0018\u0000 \u00172\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0017B\u001f\b\u0000\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0006\u0010\u0004\u001a\u00020\u0002\u0012\u0006\u0010\u0005\u001a\u00020\u0002¢\u0006\u0002\u0010\u0006J\u0013\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0096\u0002J\b\u0010\u0011\u001a\u00020\u0002H\u0016J\b\u0010\u0012\u001a\u00020\u000eH\u0016J\t\u0010\u0013\u001a\u00020\u0014H\u0096\u0002J\b\u0010\u0015\u001a\u00020\u0016H\u0016R\u0011\u0010\u0007\u001a\u00020\u0002¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\n\u001a\u00020\u0002¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0002¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\t¨\u0006\u0018"}, aMD = {"Lkotlin/ranges/IntProgression;", "", "", "start", "endInclusive", "step", "(III)V", "first", "getFirst", "()I", "last", "getLast", "getStep", "equals", "", "other", "", "hashCode", "isEmpty", "iterator", "Lkotlin/collections/IntIterator;", "toString", "", "Companion", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
public class cbv implements cay, Iterable<Integer> {
    public static final a dQg = new a(null);
    private final int aqr;
    private final int ass;
    private final int dQf;

    public cbv(int i, int i2, int i3) {
        if (i3 == 0) {
            throw new IllegalArgumentException("Step must be non-zero");
        }
        this.aqr = i;
        this.dQf = kotlin.internal.m.F(i, i2, i3);
        this.ass = i3;
    }

    public final int getFirst() {
        return this.aqr;
    }

    public final int getLast() {
        return this.dQf;
    }

    public final int aPt() {
        return this.ass;
    }

    @Override // java.lang.Iterable
    @cka
    /* renamed from: aPF, reason: merged with bridge method [inline-methods] */
    public kotlin.collections.al iterator() {
        return new cbw(this.aqr, this.dQf, this.ass);
    }

    public boolean isEmpty() {
        if (this.ass > 0) {
            if (this.aqr <= this.dQf) {
                return false;
            }
        } else if (this.aqr >= this.dQf) {
            return false;
        }
        return true;
    }

    public boolean equals(@ckb Object obj) {
        if (obj instanceof cbv) {
            if (!isEmpty() || !((cbv) obj).isEmpty()) {
                cbv cbvVar = (cbv) obj;
                if (this.aqr != cbvVar.aqr || this.dQf != cbvVar.dQf || this.ass != cbvVar.ass) {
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
        return (((this.aqr * 31) + this.dQf) * 31) + this.ass;
    }

    @cka
    public String toString() {
        StringBuilder sb;
        int i;
        if (this.ass > 0) {
            sb = new StringBuilder();
            sb.append("");
            sb.append(this.aqr);
            sb.append("..");
            sb.append(this.dQf);
            sb.append(" step ");
            i = this.ass;
        } else {
            sb = new StringBuilder();
            sb.append("");
            sb.append(this.aqr);
            sb.append(" downTo ");
            sb.append(this.dQf);
            sb.append(" step ");
            i = -this.ass;
        }
        sb.append(i);
        return sb.toString();
    }

    /* compiled from: Progressions.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\b\u001a\u00020\u0006¨\u0006\t"}, aMD = {"Lkotlin/ranges/IntProgression$Companion;", "", "()V", "fromClosedRange", "Lkotlin/ranges/IntProgression;", "rangeStart", "", "rangeEnd", "step", "kotlin-runtime"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }

        @cka
        public final cbv G(int i, int i2, int i3) {
            return new cbv(i, i2, i3);
        }
    }
}
