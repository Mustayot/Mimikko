/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwe
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：CoroutineContext.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwe.smali
 * ========================================================================= */
package def;

/* compiled from: CoroutineContext.kt */
@kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0007\bg\u0018\u00002\u00020\u0001:\u0002\u0011\u0012J5\u0010\u0002\u001a\u0002H\u0003\"\u0004\b\u0000\u0010\u00032\u0006\u0010\u0004\u001a\u0002H\u00032\u0018\u0010\u0005\u001a\u0014\u0012\u0004\u0012\u0002H\u0003\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u0002H\u00030\u0006H&¢\u0006\u0002\u0010\bJ(\u0010\t\u001a\u0004\u0018\u0001H\n\"\b\b\u0000\u0010\n*\u00020\u00072\f\u0010\u000b\u001a\b\u0012\u0004\u0012\u0002H\n0\fH¦\u0002¢\u0006\u0002\u0010\rJ\u0014\u0010\u000e\u001a\u00020\u00002\n\u0010\u000b\u001a\u0006\u0012\u0002\b\u00030\fH&J\u0011\u0010\u000f\u001a\u00020\u00002\u0006\u0010\u0010\u001a\u00020\u0000H\u0096\u0002¨\u0006\u0013"}, aMD = {"Lkotlin/coroutines/experimental/CoroutineContext;", "", "fold", "R", "initial", "operation", "Lkotlin/Function2;", "Lkotlin/coroutines/experimental/CoroutineContext$Element;", "(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;", "get", "E", "key", "Lkotlin/coroutines/experimental/CoroutineContext$Key;", "(Lkotlin/coroutines/experimental/CoroutineContext$Key;)Lkotlin/coroutines/experimental/CoroutineContext$Element;", "minusKey", "plus", com.umeng.analytics.pro.b.M, "Element", "Key", "kotlin-stdlib"}, k = 1)
/* loaded from: classes3.dex */
public interface bwe {

    /* compiled from: CoroutineContext.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\bf\u0018\u0000*\b\b\u0000\u0010\u0001*\u00020\u00022\u00020\u0003¨\u0006\u0004"}, aMD = {"Lkotlin/coroutines/experimental/CoroutineContext$Key;", "E", "Lkotlin/coroutines/experimental/CoroutineContext$Element;", "", "kotlin-stdlib"}, k = 1)
    public interface c<E extends b> {
    }

    @ckb
    <E extends b> E a(@cka c<E> cVar);

    @cka
    bwe a(@cka bwe bweVar);

    <R> R a(R r, @cka bya<? super R, ? super b, ? extends R> byaVar);

    @cka
    bwe b(@cka c<?> cVar);

    /* compiled from: CoroutineContext.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, k = 3)
    public static final class a {
        @cka
        public static bwe a(bwe bweVar, @cka bwe bweVar2) {
            bzs.j(bweVar2, com.umeng.analytics.pro.b.M);
            return bweVar2 == bwg.dOl ? bweVar : (bwe) bweVar2.a(bweVar, C0144a.INSTANCE);
        }

        /* compiled from: CoroutineContext.kt */
        @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0004H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "Lkotlin/coroutines/experimental/CoroutineContext;", "acc", "element", "Lkotlin/coroutines/experimental/CoroutineContext$Element;", "invoke"}, k = 3)
        /* renamed from: def.bwe$a$a, reason: collision with other inner class name */
        static final class C0144a extends bzt implements bya<bwe, b, bwe> {
            public static final C0144a INSTANCE = new C0144a();

            C0144a() {
                super(2);
            }

            @Override // def.bya
            @cka
            public final bwe invoke(@cka bwe bweVar, @cka b bVar) {
                bwb bwbVar;
                bzs.j(bweVar, "acc");
                bzs.j(bVar, "element");
                bwe b = bweVar.b(bVar.aNL());
                if (b == bwg.dOl) {
                    return bVar;
                }
                bwd bwdVar = (bwd) b.a(bwd.dOj);
                if (bwdVar == null) {
                    bwbVar = new bwb(b, bVar);
                } else {
                    bwe b2 = b.b(bwd.dOj);
                    bwbVar = b2 == bwg.dOl ? new bwb(bVar, bwdVar) : new bwb(new bwb(b2, bVar), bwdVar);
                }
                return bwbVar;
            }
        }
    }

    /* compiled from: CoroutineContext.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0006\bf\u0018\u00002\u00020\u0001J5\u0010\u0006\u001a\u0002H\u0007\"\u0004\b\u0000\u0010\u00072\u0006\u0010\b\u001a\u0002H\u00072\u0018\u0010\t\u001a\u0014\u0012\u0004\u0012\u0002H\u0007\u0012\u0004\u0012\u00020\u0000\u0012\u0004\u0012\u0002H\u00070\nH\u0016¢\u0006\u0002\u0010\u000bJ(\u0010\f\u001a\u0004\u0018\u0001H\r\"\b\b\u0000\u0010\r*\u00020\u00002\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u0002H\r0\u0003H\u0097\u0002¢\u0006\u0002\u0010\u000eJ\u0014\u0010\u000f\u001a\u00020\u00012\n\u0010\u0002\u001a\u0006\u0012\u0002\b\u00030\u0003H\u0016R\u0016\u0010\u0002\u001a\u0006\u0012\u0002\b\u00030\u0003X¦\u0004¢\u0006\u0006\u001a\u0004\b\u0004\u0010\u0005¨\u0006\u0010"}, aMD = {"Lkotlin/coroutines/experimental/CoroutineContext$Element;", "Lkotlin/coroutines/experimental/CoroutineContext;", "key", "Lkotlin/coroutines/experimental/CoroutineContext$Key;", "getKey", "()Lkotlin/coroutines/experimental/CoroutineContext$Key;", "fold", "R", "initial", "operation", "Lkotlin/Function2;", "(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/lang/Object;", "get", "E", "(Lkotlin/coroutines/experimental/CoroutineContext$Key;)Lkotlin/coroutines/experimental/CoroutineContext$Element;", "minusKey", "kotlin-stdlib"}, k = 1)
    public interface b extends bwe {
        @Override // def.bwe
        @ckb
        <E extends b> E a(@cka c<E> cVar);

        @Override // def.bwe
        <R> R a(R r, @cka bya<? super R, ? super b, ? extends R> byaVar);

        @cka
        c<?> aNL();

        @Override // def.bwe
        @cka
        bwe b(@cka c<?> cVar);

        /* compiled from: CoroutineContext.kt */
        @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, k = 3)
        public static final class a {
            @cka
            public static bwe a(b bVar, @cka bwe bweVar) {
                bzs.j(bweVar, com.umeng.analytics.pro.b.M);
                return a.a(bVar, bweVar);
            }

            /* JADX WARN: Multi-variable type inference failed */
            @ckb
            public static <E extends b> E a(b bVar, @cka c<E> cVar) {
                bzs.j(cVar, "key");
                if (bVar.aNL() != cVar) {
                    return null;
                }
                if (bVar != 0) {
                    return bVar;
                }
                throw new kotlin.an("null cannot be cast to non-null type E");
            }

            public static <R> R a(b bVar, R r, @cka bya<? super R, ? super b, ? extends R> byaVar) {
                bzs.j(byaVar, "operation");
                return byaVar.invoke(r, bVar);
            }

            @cka
            public static bwe b(b bVar, @cka c<?> cVar) {
                bzs.j(cVar, "key");
                c<?> aNL = bVar.aNL();
                Object obj = bVar;
                if (aNL == cVar) {
                    obj = bwg.dOl;
                }
                return (bwe) obj;
            }
        }
    }
}
