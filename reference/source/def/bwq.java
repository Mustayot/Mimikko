/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwq
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：CoroutineIntrinsics.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwq.smali
 * ========================================================================= */
package def;

/* compiled from: CoroutineIntrinsics.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a*\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u0006\u0010\u0003\u001a\u00020\u00042\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001H\u0000\u001a \u0010\u0006\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001¨\u0006\u0007"}, aMD = {"interceptContinuationIfNeeded", "Lkotlin/coroutines/experimental/Continuation;", "T", com.umeng.analytics.pro.b.M, "Lkotlin/coroutines/experimental/CoroutineContext;", "continuation", "normalizeContinuation", "kotlin-stdlib"}, k = 2)
@bwz(name = "CoroutineIntrinsics")
/* loaded from: classes3.dex */
public final class bwq {
    /* JADX WARN: Multi-variable type inference failed */
    @cka
    public static final <T> bwc<T> d(@cka bwc<? super T> bwcVar) {
        bwc<T> bwcVar2;
        bzs.j(bwcVar, "continuation");
        bwp bwpVar = !(bwcVar instanceof bwp) ? null : bwcVar;
        return (bwpVar == null || (bwcVar2 = (bwc<T>) bwpVar.getFacade()) == null) ? bwcVar : bwcVar2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @cka
    public static final <T> bwc<T> a(@cka bwe bweVar, @cka bwc<? super T> bwcVar) {
        bwc<T> a;
        bzs.j(bweVar, com.umeng.analytics.pro.b.M);
        bzs.j(bwcVar, "continuation");
        bwd bwdVar = (bwd) bweVar.a(bwd.dOj);
        return (bwdVar == null || (a = bwdVar.a(bwcVar)) == null) ? bwcVar : a;
    }
}
