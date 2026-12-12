/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cca
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Ranges.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cca.smali
 * ========================================================================= */
package def;

/* compiled from: Ranges.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\u0018\u0000 \u00152\u00020\u00012\b\u0012\u0004\u0012\u00020\u00030\u0002:\u0001\u0015B\u0015\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0002\u0010\u0006J\u0011\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u0003H\u0096\u0002J\u0013\u0010\r\u001a\u00020\u000b2\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0096\u0002J\b\u0010\u0010\u001a\u00020\u0011H\u0016J\b\u0010\u0012\u001a\u00020\u000bH\u0016J\b\u0010\u0013\u001a\u00020\u0014H\u0016R\u0014\u0010\u0005\u001a\u00020\u00038VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u0014\u0010\u0004\u001a\u00020\u00038VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\t\u0010\b¨\u0006\u0016"}, aMD = {"Lkotlin/ranges/LongRange;", "Lkotlin/ranges/LongProgression;", "Lkotlin/ranges/ClosedRange;", "", "start", "endInclusive", "(JJ)V", "getEndInclusive", "()Ljava/lang/Long;", "getStart", "contains", "", "value", "equals", "other", "", "hashCode", "", "isEmpty", "toString", "", "Companion", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
public final class cca extends cby implements cbt<Long> {
    public static final a dQp = new a(null);

    @cka
    private static final cca dQo = new cca(1, 0);

    public cca(long j, long j2) {
        super(j, j2, 1L);
    }

    @Override // def.cbt
    public /* synthetic */ boolean contains(Long l) {
        return dl(l.longValue());
    }

    @Override // def.cbt
    @cka
    /* renamed from: aPO, reason: merged with bridge method [inline-methods] */
    public Long aPw() {
        return Long.valueOf(aPK());
    }

    @Override // def.cbt
    @cka
    /* renamed from: aPP, reason: merged with bridge method [inline-methods] */
    public Long aPy() {
        return Long.valueOf(aPL());
    }

    public boolean dl(long j) {
        return aPK() <= j && j <= aPL();
    }

    @Override // def.cby, def.cbt
    public boolean isEmpty() {
        return aPK() > aPL();
    }

    @Override // def.cby
    public boolean equals(@ckb Object obj) {
        if (obj instanceof cca) {
            if (!isEmpty() || !((cca) obj).isEmpty()) {
                cca ccaVar = (cca) obj;
                if (aPK() != ccaVar.aPK() || aPL() != ccaVar.aPL()) {
                }
            }
            return true;
        }
        return false;
    }

    @Override // def.cby
    public int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        return (int) ((31 * (aPK() ^ (aPK() >>> 32))) + (aPL() ^ (aPL() >>> 32)));
    }

    @Override // def.cby
    @cka
    public String toString() {
        return "" + aPK() + ".." + aPL();
    }

    /* compiled from: Ranges.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0007"}, aMD = {"Lkotlin/ranges/LongRange$Companion;", "", "()V", "EMPTY", "Lkotlin/ranges/LongRange;", "getEMPTY", "()Lkotlin/ranges/LongRange;", "kotlin-runtime"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }

        @cka
        public final cca aPR() {
            return cca.dQo;
        }
    }
}
