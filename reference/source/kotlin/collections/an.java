package kotlin.collections;

import def.bwz;
import def.bzs;
import def.cka;
import java.util.Map;

/* compiled from: MapAccessors.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000.\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0003\u001aK\u0010\u0000\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u0002\"\b\b\u0001\u0010\u0001*\u0002H\u0002*\u0015\u0012\u0006\b\u0000\u0012\u00020\u0004\u0012\t\u0012\u0007H\u0002¢\u0006\u0002\b\u00050\u00032\b\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\u0010\b\u001a\u0006\u0012\u0002\b\u00030\tH\u0087\n¢\u0006\u0002\u0010\n\u001a@\u0010\u0000\u001a\u0002H\u0002\"\u0004\b\u0000\u0010\u0002*\u0012\u0012\u0006\b\u0000\u0012\u00020\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00020\u000b2\b\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\u0010\b\u001a\u0006\u0012\u0002\b\u00030\tH\u0087\b¢\u0006\u0004\b\f\u0010\n\u001aO\u0010\u0000\u001a\u0002H\u0001\"\u0004\b\u0000\u0010\u0002\"\b\b\u0001\u0010\u0001*\u0002H\u0002*\u0017\u0012\u0006\b\u0000\u0012\u00020\u0004\u0012\u000b\b\u0001\u0012\u0007H\u0002¢\u0006\u0002\b\u00050\u000b2\b\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\u0010\b\u001a\u0006\u0012\u0002\b\u00030\tH\u0087\n¢\u0006\u0004\b\r\u0010\n\u001aF\u0010\u000e\u001a\u00020\u000f\"\u0004\b\u0000\u0010\u0002*\u0012\u0012\u0006\b\u0000\u0012\u00020\u0004\u0012\u0006\b\u0000\u0012\u0002H\u00020\u000b2\b\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\u0010\b\u001a\u0006\u0012\u0002\b\u00030\t2\u0006\u0010\u0010\u001a\u0002H\u0002H\u0087\n¢\u0006\u0002\u0010\u0011¨\u0006\u0012"}, aMD = {"getValue", "V1", "V", "", "", "Lkotlin/internal/Exact;", "thisRef", "", "property", "Lkotlin/reflect/KProperty;", "(Ljava/util/Map;Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;", "", "getVarContravariant", "getVar", "setValue", "", "value", "(Ljava/util/Map;Ljava/lang/Object;Lkotlin/reflect/KProperty;Ljava/lang/Object;)V", "kotlin-stdlib"}, k = 2)
@bwz(name = "MapAccessorsKt")
/* loaded from: classes.dex */
public final class an {
    @kotlin.internal.f
    private static final <V, V1 extends V> V1 a(@cka Map<? super String, ? extends V> map, Object obj, kotlin.reflect.k<?> kVar) {
        bzs.j(map, "$receiver");
        return (V1) aq.a((Map<String, ? extends V>) map, kVar.getName());
    }

    @bwz(name = "getVar")
    @kotlin.internal.f
    private static final <V, V1 extends V> V1 b(@cka Map<? super String, ? extends V> map, Object obj, kotlin.reflect.k<?> kVar) {
        bzs.j(map, "$receiver");
        return (V1) aq.a((Map<String, ? extends V>) map, kVar.getName());
    }

    @kotlin.b(message = "Use getValue() with two type parameters instead")
    @bwz(name = "getVarContravariant")
    @kotlin.internal.g
    @kotlin.internal.f
    private static final <V> V c(@cka Map<? super String, ? super V> map, Object obj, kotlin.reflect.k<?> kVar) {
        return (V) aq.a((Map<String, ? extends V>) map, kVar.getName());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @kotlin.internal.f
    private static final <V> void a(@cka Map<? super String, ? super V> map, Object obj, kotlin.reflect.k<?> kVar, V v) {
        bzs.j(map, "$receiver");
        map.put(kVar.getName(), v);
    }
}
