package kotlin.collections;

import def.bwz;
import def.bxp;
import def.bzs;
import def.cka;
import java.util.Map;
import java.util.NoSuchElementException;

/* compiled from: MapWithDefault.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001e\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\b\u0002\u001a3\u0010\u0000\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\u0001*\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00010\u00032\u0006\u0010\u0004\u001a\u0002H\u0002H\u0001¢\u0006\u0004\b\u0005\u0010\u0006\u001aQ\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00010\u0003\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\u0001*\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00010\u00032!\u0010\b\u001a\u001d\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b\n\u0012\b\b\u000b\u0012\u0004\b\b(\u0004\u0012\u0004\u0012\u0002H\u00010\t\u001aX\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00010\f\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\u0001*\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00010\f2!\u0010\b\u001a\u001d\u0012\u0013\u0012\u0011H\u0002¢\u0006\f\b\n\u0012\b\b\u000b\u0012\u0004\b\b(\u0004\u0012\u0004\u0012\u0002H\u00010\tH\u0007¢\u0006\u0002\b\r¨\u0006\u000e"}, aMD = {"getOrImplicitDefault", "V", "K", "", "key", "getOrImplicitDefaultNullable", "(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;", "withDefault", "defaultValue", "Lkotlin/Function1;", "Lkotlin/ParameterName;", "name", "", "withDefaultMutable", "kotlin-stdlib"}, aME = "kotlin/collections/MapsKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class ar {
    @bwz(name = "getOrImplicitDefaultNullable")
    @kotlin.aa
    public static final <K, V> V a(@cka Map<K, ? extends V> map, K k) {
        bzs.j(map, "$receiver");
        if (map instanceof ao) {
            return (V) ((ao) map).cW(k);
        }
        V v = map.get(k);
        if (v != null || map.containsKey(k)) {
            return v;
        }
        throw new NoSuchElementException("Key " + k + " is missing in the map.");
    }

    @cka
    public static final <K, V> Map<K, V> b(@cka Map<K, ? extends V> map, @cka bxp<? super K, ? extends V> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(bxpVar, "defaultValue");
        return map instanceof ao ? aq.b((Map) ((ao) map).aNt(), (bxp) bxpVar) : new ap(map, bxpVar);
    }

    @bwz(name = "withDefaultMutable")
    @cka
    public static final <K, V> Map<K, V> c(@cka Map<K, V> map, @cka bxp<? super K, ? extends V> bxpVar) {
        bzs.j(map, "$receiver");
        bzs.j(bxpVar, "defaultValue");
        return map instanceof aw ? aq.c((Map) ((aw) map).aNt(), (bxp) bxpVar) : new ax(map, bxpVar);
    }
}
