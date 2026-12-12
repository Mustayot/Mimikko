/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahg
 * 原始类名 : RangeStartMap
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.Comparable;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

/* compiled from: RangeStartMap.java */
/* loaded from: classes3.dex */
public class RangeStartMap<K extends Comparable, V> implements Map<K, V> {
    TreeMap<K, V> bpd = new TreeMap<>(new Comparator<K>() { // from class: def.ahg.1
        @Override // java.util.Comparator
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public int compare(K k, K k2) {
            return -k.compareTo(k2);
        }
    });

    @Override // java.util.Map
    public boolean containsValue(Object obj) {
        return false;
    }

    public ahg() {
    }

    public ahg(K k, V v) {
        put(k, v);
    }

    @Override // java.util.Map
    public int size() {
        return this.bpd.size();
    }

    @Override // java.util.Map
    public boolean isEmpty() {
        return this.bpd.isEmpty();
    }

    @Override // java.util.Map
    public boolean containsKey(Object obj) {
        return this.bpd.get(obj) != null;
    }

    @Override // java.util.Map
    public V get(Object obj) {
        if (!(obj instanceof Comparable)) {
            return null;
        }
        Comparable comparable = (Comparable) obj;
        if (isEmpty()) {
            return null;
        }
        Iterator<K> it = this.bpd.keySet().iterator();
        K next = it.next();
        while (true) {
            K k = next;
            if (it.hasNext()) {
                if (comparable.compareTo(k) < 0) {
                    next = it.next();
                } else {
                    return this.bpd.get(k);
                }
            } else {
                return this.bpd.get(k);
            }
        }
    }

    @Override // java.util.Map
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public V put(K k, V v) {
        return this.bpd.put(k, v);
    }

    @Override // java.util.Map
    public V remove(Object obj) {
        if (!(obj instanceof Comparable)) {
            return null;
        }
        Comparable comparable = (Comparable) obj;
        if (isEmpty()) {
            return null;
        }
        Iterator<K> it = this.bpd.keySet().iterator();
        K next = it.next();
        while (true) {
            K k = next;
            if (it.hasNext()) {
                if (comparable.compareTo(k) < 0) {
                    next = it.next();
                } else {
                    return this.bpd.remove(k);
                }
            } else {
                return this.bpd.remove(k);
            }
        }
    }

    @Override // java.util.Map
    public void putAll(Map<? extends K, ? extends V> map) {
        this.bpd.putAll(map);
    }

    @Override // java.util.Map
    public void clear() {
        this.bpd.clear();
    }

    @Override // java.util.Map
    public Set<K> keySet() {
        return this.bpd.keySet();
    }

    @Override // java.util.Map
    public Collection<V> values() {
        return this.bpd.values();
    }

    @Override // java.util.Map
    public Set<Map.Entry<K, V>> entrySet() {
        return this.bpd.entrySet();
    }
}
