/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdb
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Timing.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdb.smali
 * ========================================================================= */
package def;

/* compiled from: Timing.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0014\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\u001a\u0017\u0010\u0000\u001a\u00020\u00012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003H\u0086\b\u001a\u0017\u0010\u0005\u001a\u00020\u00012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003H\u0086\b¨\u0006\u0006"}, aMD = {"measureNanoTime", "", "block", "Lkotlin/Function0;", "", "measureTimeMillis", "kotlin-stdlib"}, k = 2)
@bwz(name = "TimingKt")
/* loaded from: classes3.dex */
public final class cdb {
    public static final long f(@cka bxo<kotlin.aq> bxoVar) {
        bzs.j(bxoVar, "block");
        long currentTimeMillis = System.currentTimeMillis();
        bxoVar.invoke();
        return System.currentTimeMillis() - currentTimeMillis;
    }

    public static final long g(@cka bxo<kotlin.aq> bxoVar) {
        bzs.j(bxoVar, "block");
        long nanoTime = System.nanoTime();
        bxoVar.invoke();
        return System.nanoTime() - nanoTime;
    }
}
