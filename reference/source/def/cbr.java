/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cbr
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Ranges.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cbr.smali
 * ========================================================================= */
package def;

/* compiled from: Ranges.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0000\b\u0003\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0015\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0006\u0010\u0004\u001a\u00020\u0002¢\u0006\u0002\u0010\u0005J\u0011\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u0002H\u0096\u0002J\u0013\u0010\u000e\u001a\u00020\f2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0096\u0002J\b\u0010\u0011\u001a\u00020\u0012H\u0016J\b\u0010\u0013\u001a\u00020\fH\u0016J\u0018\u0010\u0014\u001a\u00020\f2\u0006\u0010\u0015\u001a\u00020\u00022\u0006\u0010\u0016\u001a\u00020\u0002H\u0016J\b\u0010\u0017\u001a\u00020\u0018H\u0016R\u000e\u0010\u0006\u001a\u00020\u0002X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0002X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0004\u001a\u00020\u00028VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\b\u0010\tR\u0014\u0010\u0003\u001a\u00020\u00028VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\n\u0010\t¨\u0006\u0019"}, aMD = {"Lkotlin/ranges/ClosedFloatRange;", "Lkotlin/ranges/ClosedFloatingPointRange;", "", "start", "endInclusive", "(FF)V", "_endInclusive", "_start", "getEndInclusive", "()Ljava/lang/Float;", "getStart", "contains", "", "value", "equals", "other", "", "hashCode", "", "isEmpty", "lessThanOrEquals", com.umeng.commonsdk.proguard.g.al, "b", "toString", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
final class cbr implements cbs<Float> {
    private final float dQb;
    private final float dQc;

    public boolean aa(float f, float f2) {
        return f <= f2;
    }

    public cbr(float f, float f2) {
        this.dQb = f;
        this.dQc = f2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // def.cbs, def.cbt
    public /* synthetic */ boolean contains(Comparable comparable) {
        return bH(((Number) comparable).floatValue());
    }

    @Override // def.cbs
    public /* synthetic */ boolean i(Float f, Float f2) {
        return aa(f.floatValue(), f2.floatValue());
    }

    @Override // def.cbt
    @cka
    /* renamed from: aPD, reason: merged with bridge method [inline-methods] */
    public Float aPw() {
        return Float.valueOf(this.dQb);
    }

    @Override // def.cbt
    @cka
    /* renamed from: aPE, reason: merged with bridge method [inline-methods] */
    public Float aPy() {
        return Float.valueOf(this.dQc);
    }

    public boolean bH(float f) {
        return f >= this.dQb && f <= this.dQc;
    }

    @Override // def.cbs, def.cbt
    public boolean isEmpty() {
        return this.dQb > this.dQc;
    }

    public boolean equals(@ckb Object obj) {
        if (obj instanceof cbr) {
            if (!isEmpty() || !((cbr) obj).isEmpty()) {
                cbr cbrVar = (cbr) obj;
                if (this.dQb != cbrVar.dQb || this.dQc != cbrVar.dQc) {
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
        return (Float.valueOf(this.dQb).hashCode() * 31) + Float.valueOf(this.dQc).hashCode();
    }

    @cka
    public String toString() {
        return "" + this.dQb + ".." + this.dQc;
    }
}
