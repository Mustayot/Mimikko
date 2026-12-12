package kotlin.collections;

import com.mimikko.servant.service.filesystem.FileManagerService;
import def.bxp;
import def.bzs;
import def.cka;
import def.ckb;
import java.util.Collection;
import java.util.Map;
import java.util.Set;

/* compiled from: MapWithDefault.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000h\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010#\n\u0002\u0010'\n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u001f\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0000\n\u0002\b\t\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\b\u0002\u0018\u0000*\u0004\b\u0000\u0010\u0001*\u0004\b\u0001\u0010\u00022\u000e\u0012\u0004\u0012\u0002H\u0001\u0012\u0004\u0012\u0002H\u00020\u0003B<\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u0005\u0012!\u0010\u0006\u001a\u001d\u0012\u0013\u0012\u00118\u0000¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\n\u0012\u0004\u0012\u00028\u00010\u0007¢\u0006\u0002\u0010\u000bJ\b\u0010\u001d\u001a\u00020\u001eH\u0016J\u0015\u0010\u001f\u001a\u00020 2\u0006\u0010\n\u001a\u00028\u0000H\u0016¢\u0006\u0002\u0010!J\u001a\u0010\"\u001a\u00020 2\u000b\u0010#\u001a\u00078\u0001¢\u0006\u0002\b$H\u0016¢\u0006\u0002\u0010!J\u0013\u0010%\u001a\u00020 2\b\u0010&\u001a\u0004\u0018\u00010'H\u0096\u0002J\u0018\u0010(\u001a\u0004\u0018\u00018\u00012\u0006\u0010\n\u001a\u00028\u0000H\u0096\u0002¢\u0006\u0002\u0010)J\u0015\u0010*\u001a\u00028\u00012\u0006\u0010\n\u001a\u00028\u0000H\u0016¢\u0006\u0002\u0010)J\b\u0010+\u001a\u00020\u0016H\u0016J\b\u0010,\u001a\u00020 H\u0016J\u001f\u0010-\u001a\u0004\u0018\u00018\u00012\u0006\u0010\n\u001a\u00028\u00002\u0006\u0010#\u001a\u00028\u0001H\u0016¢\u0006\u0002\u0010.J\u001e\u0010/\u001a\u00020\u001e2\u0014\u00100\u001a\u0010\u0012\u0006\b\u0001\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u000101H\u0016J\u0017\u00102\u001a\u0004\u0018\u00018\u00012\u0006\u0010\n\u001a\u00028\u0000H\u0016¢\u0006\u0002\u0010)J\b\u00103\u001a\u000204H\u0016R)\u0010\u0006\u001a\u001d\u0012\u0013\u0012\u00118\u0000¢\u0006\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\n\u0012\u0004\u0012\u00028\u00010\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\f\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u000e0\r8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\b\u0012\u0004\u0012\u00028\u00000\r8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0012\u0010\u0010R \u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u0005X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0014\u0010\u0015\u001a\u00020\u00168VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0017\u0010\u0018R\u001a\u0010\u0019\u001a\b\u0012\u0004\u0012\u00028\u00010\u001a8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u001b\u0010\u001c¨\u00065"}, aMD = {"Lkotlin/collections/MutableMapWithDefaultImpl;", "K", "V", "Lkotlin/collections/MutableMapWithDefault;", "map", "", "default", "Lkotlin/Function1;", "Lkotlin/ParameterName;", "name", "key", "(Ljava/util/Map;Lkotlin/jvm/functions/Function1;)V", "entries", "", "", "getEntries", "()Ljava/util/Set;", "keys", "getKeys", "getMap", "()Ljava/util/Map;", "size", "", "getSize", "()I", "values", "", "getValues", "()Ljava/util/Collection;", FileManagerService.djf, "", "containsKey", "", "(Ljava/lang/Object;)Z", "containsValue", "value", "Lkotlin/UnsafeVariance;", "equals", "other", "", "get", "(Ljava/lang/Object;)Ljava/lang/Object;", "getOrImplicitDefault", "hashCode", "isEmpty", "put", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", "putAll", "from", "", "remove", "toString", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
final class ax<K, V> implements aw<K, V> {
    private final bxp<K, V> dNN;

    @cka
    private final Map<K, V> map;

    /* JADX WARN: Multi-variable type inference failed */
    public ax(@cka Map<K, V> map, @cka bxp<? super K, ? extends V> bxpVar) {
        bzs.j(map, "map");
        bzs.j(bxpVar, "default");
        this.map = map;
        this.dNN = bxpVar;
    }

    @Override // kotlin.collections.aw, kotlin.collections.ao
    @cka
    public Map<K, V> aNt() {
        return this.map;
    }

    @Override // java.util.Map
    public final Set<Map.Entry<K, V>> entrySet() {
        return getEntries();
    }

    @Override // java.util.Map
    public final Set<K> keySet() {
        return getKeys();
    }

    @Override // java.util.Map
    public final int size() {
        return getSize();
    }

    @Override // java.util.Map
    public final Collection<V> values() {
        return getValues();
    }

    @Override // java.util.Map
    public boolean equals(@ckb Object obj) {
        return aNt().equals(obj);
    }

    @Override // java.util.Map
    public int hashCode() {
        return aNt().hashCode();
    }

    @cka
    public String toString() {
        return aNt().toString();
    }

    public int getSize() {
        return aNt().size();
    }

    @Override // java.util.Map
    public boolean isEmpty() {
        return aNt().isEmpty();
    }

    @Override // java.util.Map
    public boolean containsKey(Object obj) {
        return aNt().containsKey(obj);
    }

    @Override // java.util.Map
    public boolean containsValue(Object obj) {
        return aNt().containsValue(obj);
    }

    @Override // java.util.Map
    @ckb
    public V get(Object obj) {
        return aNt().get(obj);
    }

    @cka
    public Set<K> getKeys() {
        return aNt().keySet();
    }

    @cka
    public Collection<V> getValues() {
        return aNt().values();
    }

    @cka
    public Set<Map.Entry<K, V>> getEntries() {
        return aNt().entrySet();
    }

    @Override // java.util.Map
    @ckb
    public V put(K k, V v) {
        return aNt().put(k, v);
    }

    @Override // java.util.Map
    @ckb
    public V remove(Object obj) {
        return aNt().remove(obj);
    }

    @Override // java.util.Map
    public void putAll(@cka Map<? extends K, ? extends V> map) {
        bzs.j(map, "from");
        aNt().putAll(map);
    }

    @Override // java.util.Map
    public void clear() {
        aNt().clear();
    }

    @Override // kotlin.collections.ao
    public V cW(K k) {
        Map<K, V> aNt = aNt();
        V v = aNt.get(k);
        return (v != null || aNt.containsKey(k)) ? v : this.dNN.invoke(k);
    }
}
