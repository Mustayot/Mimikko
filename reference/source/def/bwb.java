/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwb
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：CoroutineContextImpl.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwb.smali
 * ========================================================================= */
package def;

import def.bwe;

/* compiled from: CoroutineContextImpl.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\u0000\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0003\u001a\u00020\u0004H\u0002J\u0010\u0010\f\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u0000H\u0002J\u0013\u0010\u000e\u001a\u00020\u000b2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0096\u0002J5\u0010\u0011\u001a\u0002H\u0012\"\u0004\b\u0000\u0010\u00122\u0006\u0010\u0013\u001a\u0002H\u00122\u0018\u0010\u0014\u001a\u0014\u0012\u0004\u0012\u0002H\u0012\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u0002H\u00120\u0015H\u0016¢\u0006\u0002\u0010\u0016J(\u0010\u0017\u001a\u0004\u0018\u0001H\u0018\"\b\b\u0000\u0010\u0018*\u00020\u00042\f\u0010\u0019\u001a\b\u0012\u0004\u0012\u0002H\u00180\u001aH\u0096\u0002¢\u0006\u0002\u0010\u001bJ\b\u0010\u001c\u001a\u00020\u001dH\u0016J\u0014\u0010\u001e\u001a\u00020\u00012\n\u0010\u0019\u001a\u0006\u0012\u0002\b\u00030\u001aH\u0016J\b\u0010\u001f\u001a\u00020\u001dH\u0002J\b\u0010 \u001a\u00020!H\u0016R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0001¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\t¨\u0006\""}, aMD = {"Lkotlin/coroutines/experimental/CombinedContext;", "Lkotlin/coroutines/experimental/CoroutineContext;", "left", "element", "Lkotlin/coroutines/experimental/CoroutineContext$Element;", "(Lkotlin/coroutines/experimental/CoroutineContext;Lkotlin/coroutines/experimental/CoroutineContext$Element;)V", "getElement", "()Lkotlin/coroutines/experimental/CoroutineContext$Element;", "getLeft", "()Lkotlin/coroutines/experimental/CoroutineContext;", "contains", "", "containsAll", com.umeng.analytics.pro.b.M, "equals", "other", "", "fold", "R", "initial", "operation", "Lkotlin/Function2;", "(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;", "get", "E", "key", "Lkotlin/coroutines/experimental/CoroutineContext$Key;", "(Lkotlin/coroutines/experimental/CoroutineContext$Key;)Lkotlin/coroutines/experimental/CoroutineContext$Element;", "hashCode", "", "minusKey", "size", "toString", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
public final class bwb implements bwe {

    @cka
    private final bwe dOh;

    @cka
    private final bwe.b dOi;

    public bwb(@cka bwe bweVar, @cka bwe.b bVar) {
        bzs.j(bweVar, "left");
        bzs.j(bVar, "element");
        this.dOh = bweVar;
        this.dOi = bVar;
    }

    @Override // def.bwe
    @cka
    public bwe a(@cka bwe bweVar) {
        bzs.j(bweVar, com.umeng.analytics.pro.b.M);
        return bwe.a.a(this, bweVar);
    }

    @cka
    public final bwe aNM() {
        return this.dOh;
    }

    @cka
    public final bwe.b aNN() {
        return this.dOi;
    }

    @Override // def.bwe
    @ckb
    public <E extends bwe.b> E a(@cka bwe.c<E> cVar) {
        bzs.j(cVar, "key");
        bwe bweVar = this;
        do {
            bwb bwbVar = (bwb) bweVar;
            E e = (E) bwbVar.dOi.a(cVar);
            if (e != null) {
                return e;
            }
            bweVar = bwbVar.dOh;
        } while (bweVar instanceof bwb);
        return (E) bweVar.a(cVar);
    }

    @Override // def.bwe
    public <R> R a(R r, @cka bya<? super R, ? super bwe.b, ? extends R> byaVar) {
        bzs.j(byaVar, "operation");
        return byaVar.invoke((Object) this.dOh.a(r, byaVar), this.dOi);
    }

    @Override // def.bwe
    @cka
    public bwe b(@cka bwe.c<?> cVar) {
        bzs.j(cVar, "key");
        if (this.dOi.a(cVar) != null) {
            return this.dOh;
        }
        bwe b = this.dOh.b(cVar);
        return b == this.dOh ? this : b == bwg.dOl ? this.dOi : new bwb(b, this.dOi);
    }

    private final int size() {
        if (this.dOh instanceof bwb) {
            return ((bwb) this.dOh).size() + 1;
        }
        return 2;
    }

    private final boolean a(bwe.b bVar) {
        return bzs.n(a(bVar.aNL()), bVar);
    }

    private final boolean a(bwb bwbVar) {
        while (a(bwbVar.dOi)) {
            bwe bweVar = bwbVar.dOh;
            if (!(bweVar instanceof bwb)) {
                if (bweVar != null) {
                    return a((bwe.b) bweVar);
                }
                throw new kotlin.an("null cannot be cast to non-null type kotlin.coroutines.experimental.CoroutineContext.Element");
            }
            bwbVar = (bwb) bweVar;
        }
        return false;
    }

    public boolean equals(@ckb Object obj) {
        if (this != obj) {
            if (obj instanceof bwb) {
                bwb bwbVar = (bwb) obj;
                if (bwbVar.size() != size() || !bwbVar.a(this)) {
                }
            }
            return false;
        }
        return true;
    }

    public int hashCode() {
        return this.dOh.hashCode() + this.dOi.hashCode();
    }

    /* compiled from: CoroutineContextImpl.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0004H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "", "acc", "element", "Lkotlin/coroutines/experimental/CoroutineContext$Element;", "invoke"}, k = 3)
    static final class a extends bzt implements bya<String, bwe.b, String> {
        public static final a INSTANCE = new a();

        a() {
            super(2);
        }

        @Override // def.bya
        @cka
        public final String invoke(@cka String str, @cka bwe.b bVar) {
            bzs.j(str, "acc");
            bzs.j(bVar, "element");
            if (str.length() == 0) {
                return bVar.toString();
            }
            return str + ", " + bVar;
        }
    }

    @cka
    public String toString() {
        return "[" + ((String) a("", a.INSTANCE)) + "]";
    }
}
