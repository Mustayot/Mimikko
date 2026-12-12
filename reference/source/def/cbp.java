/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cbp
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Ranges.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cbp.smali
 * ========================================================================= */
package def;

/* compiled from: Ranges.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\f\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\u0018\u0000 \u00152\u00020\u00012\b\u0012\u0004\u0012\u00020\u00030\u0002:\u0001\u0015B\u0015\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0002\u0010\u0006J\u0011\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u0003H\u0096\u0002J\u0013\u0010\r\u001a\u00020\u000b2\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0096\u0002J\b\u0010\u0010\u001a\u00020\u0011H\u0016J\b\u0010\u0012\u001a\u00020\u000bH\u0016J\b\u0010\u0013\u001a\u00020\u0014H\u0016R\u0014\u0010\u0005\u001a\u00020\u00038VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u0014\u0010\u0004\u001a\u00020\u00038VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\t\u0010\b¨\u0006\u0016"}, aMD = {"Lkotlin/ranges/CharRange;", "Lkotlin/ranges/CharProgression;", "Lkotlin/ranges/ClosedRange;", "", "start", "endInclusive", "(CC)V", "getEndInclusive", "()Ljava/lang/Character;", "getStart", "contains", "", "value", "equals", "other", "", "hashCode", "", "isEmpty", "toString", "", "Companion", "kotlin-runtime"}, k = 1)
/* loaded from: classes3.dex */
public final class cbp extends cbn implements cbt<Character> {
    public static final a dPY = new a(null);

    @cka
    private static final cbp dPX = new cbp((char) 1, (char) 0);

    public cbp(char c, char c2) {
        super(c, c2, 1);
    }

    @Override // def.cbt
    public /* synthetic */ boolean contains(Character ch) {
        return contains(ch.charValue());
    }

    @Override // def.cbt
    @cka
    /* renamed from: aPv, reason: merged with bridge method [inline-methods] */
    public Character aPw() {
        return Character.valueOf(aPr());
    }

    @Override // def.cbt
    @cka
    /* renamed from: aPx, reason: merged with bridge method [inline-methods] */
    public Character aPy() {
        return Character.valueOf(aPs());
    }

    public boolean contains(char c) {
        return aPr() <= c && c <= aPs();
    }

    @Override // def.cbn, def.cbt
    public boolean isEmpty() {
        return aPr() > aPs();
    }

    @Override // def.cbn
    public boolean equals(@ckb Object obj) {
        if (obj instanceof cbp) {
            if (!isEmpty() || !((cbp) obj).isEmpty()) {
                cbp cbpVar = (cbp) obj;
                if (aPr() != cbpVar.aPr() || aPs() != cbpVar.aPs()) {
                }
            }
            return true;
        }
        return false;
    }

    @Override // def.cbn
    public int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        return (aPr() * 31) + aPs();
    }

    @Override // def.cbn
    @cka
    public String toString() {
        return "" + aPr() + ".." + aPs();
    }

    /* compiled from: Ranges.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0007"}, aMD = {"Lkotlin/ranges/CharRange$Companion;", "", "()V", "EMPTY", "Lkotlin/ranges/CharRange;", "getEMPTY", "()Lkotlin/ranges/CharRange;", "kotlin-runtime"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }

        @cka
        public final cbp aPA() {
            return cbp.dPX;
        }
    }
}
