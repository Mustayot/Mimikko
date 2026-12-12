/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwg
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：CoroutineContextImpl.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwg.smali
 * ========================================================================= */
package def;

import def.bwe;

/* compiled from: CoroutineContextImpl.kt */
@kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0000\bÇ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J5\u0010\u0003\u001a\u0002H\u0004\"\u0004\b\u0000\u0010\u00042\u0006\u0010\u0005\u001a\u0002H\u00042\u0018\u0010\u0006\u001a\u0014\u0012\u0004\u0012\u0002H\u0004\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u0002H\u00040\u0007H\u0016¢\u0006\u0002\u0010\tJ(\u0010\n\u001a\u0004\u0018\u0001H\u000b\"\b\b\u0000\u0010\u000b*\u00020\b2\f\u0010\f\u001a\b\u0012\u0004\u0012\u0002H\u000b0\rH\u0096\u0002¢\u0006\u0002\u0010\u000eJ\b\u0010\u000f\u001a\u00020\u0010H\u0016J\u0014\u0010\u0011\u001a\u00020\u00012\n\u0010\f\u001a\u0006\u0012\u0002\b\u00030\rH\u0016J\u0011\u0010\u0012\u001a\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u0001H\u0096\u0002J\b\u0010\u0014\u001a\u00020\u0015H\u0016¨\u0006\u0016"}, aMD = {"Lkotlin/coroutines/experimental/EmptyCoroutineContext;", "Lkotlin/coroutines/experimental/CoroutineContext;", "()V", "fold", "R", "initial", "operation", "Lkotlin/Function2;", "Lkotlin/coroutines/experimental/CoroutineContext$Element;", "(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;", "get", "E", "key", "Lkotlin/coroutines/experimental/CoroutineContext$Key;", "(Lkotlin/coroutines/experimental/CoroutineContext$Key;)Lkotlin/coroutines/experimental/CoroutineContext$Element;", "hashCode", "", "minusKey", "plus", com.umeng.analytics.pro.b.M, "toString", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
public final class bwg implements bwe {
    public static final bwg dOl = new bwg();

    @Override // def.bwe
    @ckb
    public <E extends bwe.b> E a(@cka bwe.c<E> cVar) {
        bzs.j(cVar, "key");
        return null;
    }

    @Override // def.bwe
    @cka
    public bwe a(@cka bwe bweVar) {
        bzs.j(bweVar, com.umeng.analytics.pro.b.M);
        return bweVar;
    }

    @Override // def.bwe
    public <R> R a(R r, @cka bya<? super R, ? super bwe.b, ? extends R> byaVar) {
        bzs.j(byaVar, "operation");
        return r;
    }

    public int hashCode() {
        return 0;
    }

    @cka
    public String toString() {
        return "EmptyCoroutineContext";
    }

    private bwg() {
    }

    @Override // def.bwe
    @cka
    public bwe b(@cka bwe.c<?> cVar) {
        bzs.j(cVar, "key");
        return this;
    }
}
