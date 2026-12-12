/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.e
 * 原始类名 : FastSafeIterableMap
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/e.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.RestrictTo;
import def.SafeIterableMap;
import java.util.HashMap;
import java.util.Map;

/* compiled from: FastSafeIterableMap.java */
@RestrictTo({RestrictTo.Scope.LIBRARY_GROUP})
/* loaded from: classes3.dex */
public class FastSafeIterableMap<K, V> extends SafeIterableMap<K, V> {
    private HashMap<K, f.c<K, V>> aL = new HashMap<>();

    @Override // def.f
    protected f.c<K, V> g(K k) {
        return this.aL.get(k);
    }

    @Override // def.f
    public V putIfAbsent(@NonNull K k, @NonNull V v) {
        f.c<K, V> g = g(k);
        if (g != null) {
            return g.aQ;
        }
        this.aL.put(k, b(k, v));
        return null;
    }

    @Override // def.f
    public V remove(@NonNull K k) {
        V v = (V) super.remove(k);
        this.aL.remove(k);
        return v;
    }

    public boolean contains(K k) {
        return this.aL.containsKey(k);
    }

    public Map.Entry<K, V> h(K k) {
        if (contains(k)) {
            return this.aL.get(k).aS;
        }
        return null;
    }
}
