package kotlin;

import def.bwz;
import def.bxo;
import def.bzs;
import def.cfr;
import def.cka;
import def.ckb;

/* compiled from: Lazy.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000&\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\"\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0004H\u0007\u001a,\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\b\u0010\u0005\u001a\u0004\u0018\u00010\u00062\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0004H\u0007\u001a*\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u0006\u0010\u0007\u001a\u00020\b2\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0004H\u0007\u001a\u001f\u0010\t\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\u0006\u0010\n\u001a\u0002H\u0002¢\u0006\u0002\u0010\u000b\u001a4\u0010\f\u001a\u0002H\u0002\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u00012\b\u0010\r\u001a\u0004\u0018\u00010\u00062\n\u0010\u000e\u001a\u0006\u0012\u0002\b\u00030\u000fH\u0087\n¢\u0006\u0002\u0010\u0010¨\u0006\u0011"}, aMD = {"lazy", "Lkotlin/Lazy;", "T", "initializer", "Lkotlin/Function0;", cfr.eaV, "", "mode", "Lkotlin/LazyThreadSafetyMode;", "lazyOf", "value", "(Ljava/lang/Object;)Lkotlin/Lazy;", "getValue", "thisRef", "property", "Lkotlin/reflect/KProperty;", "(Lkotlin/Lazy;Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;", "kotlin-stdlib"}, k = 2)
@bwz(name = "LazyKt")
/* loaded from: classes2.dex */
public final class m {
    @cka
    public static final <T> l<T> cP(T t) {
        return new h(t);
    }

    @cka
    public static final <T> l<T> a(@cka bxo<? extends T> bxoVar) {
        bzs.j(bxoVar, "initializer");
        return new aj(bxoVar, null, 2, null);
    }

    @cka
    public static final <T> l<T> a(@cka LazyThreadSafetyMode lazyThreadSafetyMode, @cka bxo<? extends T> bxoVar) {
        bzs.j(lazyThreadSafetyMode, "mode");
        bzs.j(bxoVar, "initializer");
        switch (n.dBf[lazyThreadSafetyMode.ordinal()]) {
            case 1:
                return new aj(bxoVar, null, 2, null);
            case 2:
                return new ac(bxoVar);
            case 3:
                return new ar(bxoVar);
            default:
                throw new t();
        }
    }

    @cka
    public static final <T> l<T> a(@ckb Object obj, @cka bxo<? extends T> bxoVar) {
        bzs.j(bxoVar, "initializer");
        return new aj(bxoVar, obj);
    }

    @kotlin.internal.f
    private static final <T> T a(@cka l<? extends T> lVar, Object obj, kotlin.reflect.k<?> kVar) {
        bzs.j(lVar, "$receiver");
        return lVar.getValue();
    }
}
