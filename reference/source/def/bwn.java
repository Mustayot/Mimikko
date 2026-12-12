/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwn
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：IntrinsicsJvm.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwn.smali
 * ========================================================================= */
package def;

/* compiled from: IntrinsicsJvm.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000 \n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u001aA\u0010\u0000\u001a\u0004\u0018\u00010\u0001\"\u0004\b\u0000\u0010\u0002*\u0018\b\u0001\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u00032\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0004H\u0087\bø\u0001\u0000¢\u0006\u0002\u0010\u0006\u001aZ\u0010\u0000\u001a\u0004\u0018\u00010\u0001\"\u0004\b\u0000\u0010\u0007\"\u0004\b\u0001\u0010\u0002*#\b\u0001\u0012\u0004\u0012\u0002H\u0007\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00010\b¢\u0006\u0002\b\t2\u0006\u0010\n\u001a\u0002H\u00072\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0004H\u0087\bø\u0001\u0000¢\u0006\u0002\u0010\u000b\u0082\u0002\u0004\n\u0002\b\t¨\u0006\f"}, aMD = {"startCoroutineUninterceptedOrReturn", "", "T", "Lkotlin/Function1;", "Lkotlin/coroutines/experimental/Continuation;", "completion", "(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;", "R", "Lkotlin/Function2;", "Lkotlin/ExtensionFunctionType;", "receiver", "(Lkotlin/jvm/functions/Function2;Ljava/lang/Object;Lkotlin/coroutines/experimental/Continuation;)Ljava/lang/Object;", "kotlin-stdlib"}, k = 2)
/* loaded from: classes3.dex */
public final class bwn {
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final <T> Object d(@cka bxp<? super bwc<? super T>, ? extends Object> bxpVar, bwc<? super T> bwcVar) {
        if (bxpVar != null) {
            return ((bxp) cax.e(bxpVar, 1)).invoke(bwcVar);
        }
        throw new kotlin.an("null cannot be cast to non-null type (kotlin.coroutines.experimental.Continuation<T>) -> kotlin.Any?");
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final <R, T> Object c(@cka bya<? super R, ? super bwc<? super T>, ? extends Object> byaVar, R r, bwc<? super T> bwcVar) {
        if (byaVar != null) {
            return ((bya) cax.e(byaVar, 2)).invoke(r, bwcVar);
        }
        throw new kotlin.an("null cannot be cast to non-null type (R, kotlin.coroutines.experimental.Continuation<T>) -> kotlin.Any?");
    }
}
