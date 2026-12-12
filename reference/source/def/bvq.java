/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvq
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Collections.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvq.smali
 * ========================================================================= */
package def;

import java.util.Map;

/* compiled from: Collections.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001c\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010$\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\u0010%\n\u0002\b\u0003\u001aA\u0010\u0000\u001a\u0002H\u0001\"\t\b\u0000\u0010\u0002¢\u0006\u0002\b\u0003\"\u0004\b\u0001\u0010\u0001*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00010\u00042\u0006\u0010\u0005\u001a\u0002H\u00022\u0006\u0010\u0006\u001a\u0002H\u0001H\u0087\b¢\u0006\u0002\u0010\u0007\u001aH\u0010\b\u001a\u00020\t\"\t\b\u0000\u0010\u0002¢\u0006\u0002\b\u0003\"\t\b\u0001\u0010\u0001¢\u0006\u0002\b\u0003*\u0012\u0012\u0006\b\u0001\u0012\u0002H\u0002\u0012\u0006\b\u0001\u0012\u0002H\u00010\n2\u0006\u0010\u0005\u001a\u0002H\u00022\u0006\u0010\u000b\u001a\u0002H\u0001H\u0087\b¢\u0006\u0002\u0010\f¨\u0006\r"}, aMD = {"getOrDefault", "V", "K", "Lkotlin/internal/OnlyInputTypes;", "", "key", "defaultValue", "(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", "remove", "", "", "value", "(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Z", "kotlin-stdlib-jdk8"}, aMF = "kotlin.collections", k = 2)
@bwz(name = "CollectionsJDK8Kt")
/* loaded from: classes3.dex */
public final class bvq {
    /* JADX WARN: Multi-variable type inference failed */
    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final <K, V> V b(@cka Map<? extends K, ? extends V> map, K k, V v) {
        if (map != null) {
            return map.getOrDefault(k, v);
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.Map<K, V>");
    }

    @kotlin.ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final <K, V> boolean c(@cka Map<? extends K, ? extends V> map, K k, V v) {
        if (map != null) {
            return cax.dy(map).remove(k, v);
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.collections.MutableMap<K, V>");
    }
}
