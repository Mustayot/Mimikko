/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwa
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：CoroutineContextImpl.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwa.smali
 * ========================================================================= */
package def;

import def.bwe;

/* compiled from: CoroutineContextImpl.kt */
@kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\b'\u0018\u00002\u00020\u0001B\u0011\u0012\n\u0010\u0002\u001a\u0006\u0012\u0002\b\u00030\u0003¢\u0006\u0002\u0010\u0004R\u0018\u0010\u0002\u001a\u0006\u0012\u0002\b\u00030\u0003X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0007"}, aMD = {"Lkotlin/coroutines/experimental/AbstractCoroutineContextElement;", "Lkotlin/coroutines/experimental/CoroutineContext$Element;", "key", "Lkotlin/coroutines/experimental/CoroutineContext$Key;", "(Lkotlin/coroutines/experimental/CoroutineContext$Key;)V", "getKey", "()Lkotlin/coroutines/experimental/CoroutineContext$Key;", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
public abstract class bwa implements bwe.b {

    @cka
    private final bwe.c<?> dOg;

    public bwa(@cka bwe.c<?> cVar) {
        bzs.j(cVar, "key");
        this.dOg = cVar;
    }

    @Override // def.bwe.b, def.bwe
    @ckb
    public <E extends bwe.b> E a(@cka bwe.c<E> cVar) {
        bzs.j(cVar, "key");
        return (E) bwe.b.a.a(this, cVar);
    }

    @Override // def.bwe
    @cka
    public bwe a(@cka bwe bweVar) {
        bzs.j(bweVar, com.umeng.analytics.pro.b.M);
        return bwe.b.a.a(this, bweVar);
    }

    @Override // def.bwe.b, def.bwe
    public <R> R a(R r, @cka bya<? super R, ? super bwe.b, ? extends R> byaVar) {
        bzs.j(byaVar, "operation");
        return (R) bwe.b.a.a(this, r, byaVar);
    }

    @Override // def.bwe.b
    @cka
    public bwe.c<?> aNL() {
        return this.dOg;
    }

    @Override // def.bwe.b, def.bwe
    @cka
    public bwe b(@cka bwe.c<?> cVar) {
        bzs.j(cVar, "key");
        return bwe.b.a.b(this, cVar);
    }
}
