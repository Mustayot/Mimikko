/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cbu
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Ranges.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cbu.smali
 * ========================================================================= */
package def;

import def.cbt;
import java.lang.Comparable;

/* compiled from: Ranges.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000*\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000f\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0012\u0018\u0000*\u000e\b\u0000\u0010\u0001*\b\u0012\u0004\u0012\u0002H\u00010\u00022\b\u0012\u0004\u0012\u0002H\u00010\u0003B\u0015\u0012\u0006\u0010\u0004\u001a\u00028\u0000\u0012\u0006\u0010\u0005\u001a\u00028\u0000¢\u0006\u0002\u0010\u0006J\u0013\u0010\u000b\u001a\u00020\f2\b\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0096\u0002J\b\u0010\u000f\u001a\u00020\u0010H\u0016J\b\u0010\u0011\u001a\u00020\u0012H\u0016R\u0016\u0010\u0005\u001a\u00028\u0000X\u0096\u0004¢\u0006\n\n\u0002\u0010\t\u001a\u0004\b\u0007\u0010\bR\u0016\u0010\u0004\u001a\u00028\u0000X\u0096\u0004¢\u0006\n\n\u0002\u0010\t\u001a\u0004\b\n\u0010\b¨\u0006\u0013"}, aMD = {"Lkotlin/ranges/ComparableRange;", "T", "", "Lkotlin/ranges/ClosedRange;", "start", "endInclusive", "(Ljava/lang/Comparable;Ljava/lang/Comparable;)V", "getEndInclusive", "()Ljava/lang/Comparable;", "Ljava/lang/Comparable;", "getStart", "equals", "", "other", "", "hashCode", "", "toString", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
class cbu<T extends Comparable<? super T>> implements cbt<T> {

    @cka
    private final T dQd;

    @cka
    private final T dQe;

    public cbu(@cka T t, @cka T t2) {
        bzs.j(t, "start");
        bzs.j(t2, "endInclusive");
        this.dQd = t;
        this.dQe = t2;
    }

    @Override // def.cbt
    public boolean contains(@cka T t) {
        bzs.j(t, "value");
        return cbt.a.a(this, t);
    }

    @Override // def.cbt
    public boolean isEmpty() {
        return cbt.a.a(this);
    }

    @Override // def.cbt
    @cka
    public T aPw() {
        return this.dQd;
    }

    @Override // def.cbt
    @cka
    public T aPy() {
        return this.dQe;
    }

    public boolean equals(@ckb Object obj) {
        if (obj instanceof cbu) {
            if (!isEmpty() || !((cbu) obj).isEmpty()) {
                cbu cbuVar = (cbu) obj;
                if (!bzs.n(aPw(), cbuVar.aPw()) || !bzs.n(aPy(), cbuVar.aPy())) {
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
        return (aPw().hashCode() * 31) + aPy().hashCode();
    }

    @cka
    public String toString() {
        return "" + aPw() + ".." + aPy();
    }
}
