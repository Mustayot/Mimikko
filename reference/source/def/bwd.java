/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwd
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：ContinuationInterceptor.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwd.smali
 * ========================================================================= */
package def;

import def.bwe;

/* compiled from: ContinuationInterceptor.kt */
@kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\bg\u0018\u0000 \u00062\u00020\u0001:\u0001\u0006J\"\u0010\u0002\u001a\b\u0012\u0004\u0012\u0002H\u00040\u0003\"\u0004\b\u0000\u0010\u00042\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u0002H\u00040\u0003H&¨\u0006\u0007"}, aMD = {"Lkotlin/coroutines/experimental/ContinuationInterceptor;", "Lkotlin/coroutines/experimental/CoroutineContext$Element;", "interceptContinuation", "Lkotlin/coroutines/experimental/Continuation;", "T", "continuation", "Key", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
public interface bwd extends bwe.b {
    public static final b dOj = b.dOk;

    /* compiled from: ContinuationInterceptor.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, k = 3)
    public static final class a {
        @ckb
        public static <E extends bwe.b> E a(bwd bwdVar, @cka bwe.c<E> cVar) {
            bzs.j(cVar, "key");
            return (E) bwe.b.a.a(bwdVar, cVar);
        }

        @cka
        public static bwe a(bwd bwdVar, @cka bwe bweVar) {
            bzs.j(bweVar, com.umeng.analytics.pro.b.M);
            return bwe.b.a.a(bwdVar, bweVar);
        }

        public static <R> R a(bwd bwdVar, R r, @cka bya<? super R, ? super bwe.b, ? extends R> byaVar) {
            bzs.j(byaVar, "operation");
            return (R) bwe.b.a.a(bwdVar, r, byaVar);
        }

        @cka
        public static bwe b(bwd bwdVar, @cka bwe.c<?> cVar) {
            bzs.j(cVar, "key");
            return bwe.b.a.b(bwdVar, cVar);
        }
    }

    @cka
    <T> bwc<T> a(@cka bwc<? super T> bwcVar);

    /* compiled from: ContinuationInterceptor.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0003¨\u0006\u0004"}, aMD = {"Lkotlin/coroutines/experimental/ContinuationInterceptor$Key;", "Lkotlin/coroutines/experimental/CoroutineContext$Key;", "Lkotlin/coroutines/experimental/ContinuationInterceptor;", "()V", "kotlin-stdlib"}, k = 1)
    public static final class b implements bwe.c<bwd> {
        static final /* synthetic */ b dOk = new b();

        private b() {
        }
    }
}
