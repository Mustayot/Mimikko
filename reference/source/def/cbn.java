/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cbn
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Progressions.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cbn.smali
 * ========================================================================= */
package def;

/* compiled from: Progressions.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u001c\n\u0002\u0010\f\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\t\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0016\u0018\u0000 \u00192\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0019B\u001f\b\u0000\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0006\u0010\u0004\u001a\u00020\u0002\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0096\u0002J\b\u0010\u0013\u001a\u00020\u0006H\u0016J\b\u0010\u0014\u001a\u00020\u0010H\u0016J\t\u0010\u0015\u001a\u00020\u0016H\u0096\u0002J\b\u0010\u0017\u001a\u00020\u0018H\u0016R\u0011\u0010\b\u001a\u00020\u0002¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u000b\u001a\u00020\u0002¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000e¨\u0006\u001a"}, aMD = {"Lkotlin/ranges/CharProgression;", "", "", "start", "endInclusive", "step", "", "(CCI)V", "first", "getFirst", "()C", "last", "getLast", "getStep", "()I", "equals", "", "other", "", "hashCode", "isEmpty", "iterator", "Lkotlin/collections/CharIterator;", "toString", "", "Companion", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
public class cbn implements cay, Iterable<Character> {
    public static final a dPV = new a(null);
    private final int ass;
    private final char dPT;
    private final char dPU;

    public cbn(char c, char c2, int i) {
        if (i == 0) {
            throw new IllegalArgumentException("Step must be non-zero");
        }
        this.dPT = c;
        this.dPU = (char) kotlin.internal.m.F(c, c2, i);
        this.ass = i;
    }

    public final char aPr() {
        return this.dPT;
    }

    public final char aPs() {
        return this.dPU;
    }

    public final int aPt() {
        return this.ass;
    }

    @Override // java.lang.Iterable
    @cka
    /* renamed from: aPu, reason: merged with bridge method [inline-methods] */
    public kotlin.collections.s iterator() {
        return new cbo(this.dPT, this.dPU, this.ass);
    }

    public boolean isEmpty() {
        if (this.ass > 0) {
            if (this.dPT <= this.dPU) {
                return false;
            }
        } else if (this.dPT >= this.dPU) {
            return false;
        }
        return true;
    }

    public boolean equals(@ckb Object obj) {
        if (obj instanceof cbn) {
            if (!isEmpty() || !((cbn) obj).isEmpty()) {
                cbn cbnVar = (cbn) obj;
                if (this.dPT != cbnVar.dPT || this.dPU != cbnVar.dPU || this.ass != cbnVar.ass) {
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
        return (((this.dPT * 31) + this.dPU) * 31) + this.ass;
    }

    @cka
    public String toString() {
        StringBuilder sb;
        int i;
        if (this.ass > 0) {
            sb = new StringBuilder();
            sb.append("");
            sb.append(this.dPT);
            sb.append("..");
            sb.append(this.dPU);
            sb.append(" step ");
            i = this.ass;
        } else {
            sb = new StringBuilder();
            sb.append("");
            sb.append(this.dPT);
            sb.append(" downTo ");
            sb.append(this.dPU);
            sb.append(" step ");
            i = -this.ass;
        }
        sb.append(i);
        return sb.toString();
    }

    /* compiled from: Progressions.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\f\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\b\u001a\u00020\t¨\u0006\n"}, aMD = {"Lkotlin/ranges/CharProgression$Companion;", "", "()V", "fromClosedRange", "Lkotlin/ranges/CharProgression;", "rangeStart", "", "rangeEnd", "step", "", "kotlin-runtime"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }

        @cka
        public final cbn a(char c, char c2, int i) {
            return new cbn(c, c2, i);
        }
    }
}
