/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cbx
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Ranges.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cbx.smali
 * ========================================================================= */
package def;

/* compiled from: Ranges.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\u0018\u0000 \u00142\u00020\u00012\b\u0012\u0004\u0012\u00020\u00030\u0002:\u0001\u0014B\u0015\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0002\u0010\u0006J\u0011\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u0003H\u0096\u0002J\u0013\u0010\r\u001a\u00020\u000b2\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0096\u0002J\b\u0010\u0010\u001a\u00020\u0003H\u0016J\b\u0010\u0011\u001a\u00020\u000bH\u0016J\b\u0010\u0012\u001a\u00020\u0013H\u0016R\u0014\u0010\u0005\u001a\u00020\u00038VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u0014\u0010\u0004\u001a\u00020\u00038VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\t\u0010\b¨\u0006\u0015"}, aMD = {"Lkotlin/ranges/IntRange;", "Lkotlin/ranges/IntProgression;", "Lkotlin/ranges/ClosedRange;", "", "start", "endInclusive", "(II)V", "getEndInclusive", "()Ljava/lang/Integer;", "getStart", "contains", "", "value", "equals", "other", "", "hashCode", "isEmpty", "toString", "", "Companion", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
public final class cbx extends cbv implements cbt<Integer> {
    public static final a dQi = new a(null);

    @cka
    private static final cbx dQh = new cbx(1, 0);

    public cbx(int i, int i2) {
        super(i, i2, 1);
    }

    @Override // def.cbt
    public /* synthetic */ boolean contains(Integer num) {
        return contains(num.intValue());
    }

    @Override // def.cbt
    @cka
    /* renamed from: aPG, reason: merged with bridge method [inline-methods] */
    public Integer aPw() {
        return Integer.valueOf(getFirst());
    }

    @Override // def.cbt
    @cka
    /* renamed from: aPH, reason: merged with bridge method [inline-methods] */
    public Integer aPy() {
        return Integer.valueOf(getLast());
    }

    public boolean contains(int i) {
        return getFirst() <= i && i <= getLast();
    }

    @Override // def.cbv, def.cbt
    public boolean isEmpty() {
        return getFirst() > getLast();
    }

    @Override // def.cbv
    public boolean equals(@ckb Object obj) {
        if (obj instanceof cbx) {
            if (!isEmpty() || !((cbx) obj).isEmpty()) {
                cbx cbxVar = (cbx) obj;
                if (getFirst() != cbxVar.getFirst() || getLast() != cbxVar.getLast()) {
                }
            }
            return true;
        }
        return false;
    }

    @Override // def.cbv
    public int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        return (getFirst() * 31) + getLast();
    }

    @Override // def.cbv
    @cka
    public String toString() {
        return "" + getFirst() + ".." + getLast();
    }

    /* compiled from: Ranges.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0007"}, aMD = {"Lkotlin/ranges/IntRange$Companion;", "", "()V", "EMPTY", "Lkotlin/ranges/IntRange;", "getEMPTY", "()Lkotlin/ranges/IntRange;", "kotlin-runtime"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }

        @cka
        public final cbx aPJ() {
            return cbx.dQh;
        }
    }
}
