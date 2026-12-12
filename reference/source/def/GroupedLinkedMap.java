/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mo
 * 原始类名 : GroupedLinkedMap
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.Nullable;
import def.Poolable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* compiled from: GroupedLinkedMap.java */
/* loaded from: classes.dex */
class GroupedLinkedMap<K extends Poolable, V> {
    private final a<K, V> aAZ = new R<>();
    private final Map<K, a<K, V>> aBa = new HashMap();

    mo() {
    }

    public void a(K k, V v) {
        a<K, V> aVar = this.aBa.get(k);
        if (aVar == null) {
            aVar = new R<>(k);
            b(aVar);
            this.aBa.put(k, aVar);
        } else {
            k.ya();
        }
        aVar.add(v);
    }

    @Nullable
    public V b(K k) {
        a<K, V> aVar = this.aBa.get(k);
        if (aVar == null) {
            aVar = new R<>(k);
            this.aBa.put(k, aVar);
        } else {
            k.ya();
        }
        a(aVar);
        return aVar.removeLast();
    }

    @Nullable
    public V removeLast() {
        for (a aVar = this.aAZ.aBc; !aVar.equals(this.aAZ); aVar = aVar.aBc) {
            V v = (V) aVar.removeLast();
            if (v != null) {
                return v;
            }
            d(aVar);
            this.aBa.remove(aVar.key);
            ((mt) aVar.key).ya();
        }
        return null;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("GroupedLinkedMap( ");
        boolean z = false;
        for (a aVar = this.aAZ.aBb; !aVar.equals(this.aAZ); aVar = aVar.aBb) {
            z = true;
            sb.append('{');
            sb.append(aVar.key);
            sb.append(':');
            sb.append(aVar.size());
            sb.append("}, ");
        }
        if (z) {
            sb.delete(sb.length() - 2, sb.length());
        }
        sb.append(" )");
        return sb.toString();
    }

    private void a(a<K, V> aVar) {
        d(aVar);
        aVar.aBc = this.aAZ;
        aVar.aBb = this.aAZ.aBb;
        c(aVar);
    }

    private void b(a<K, V> aVar) {
        d(aVar);
        aVar.aBc = this.aAZ.aBc;
        aVar.aBb = this.aAZ;
        c(aVar);
    }

    private static <K, V> void c(a<K, V> aVar) {
        aVar.aBb.aBc = aVar;
        aVar.aBc.aBb = aVar;
    }

    private static <K, V> void d(a<K, V> aVar) {
        aVar.aBc.aBb = aVar.aBb;
        aVar.aBb.aBc = aVar.aBc;
    }

    /* compiled from: GroupedLinkedMap.java */
    private static class R<K, V> {
        a<K, V> aBb;
        a<K, V> aBc;
        final K key;
        private List<V> values;

        a() {
            this(null);
        }

        a(K k) {
            this.aBc = this;
            this.aBb = this;
            this.key = k;
        }

        @Nullable
        public V removeLast() {
            int size = size();
            if (size > 0) {
                return this.values.remove(size - 1);
            }
            return null;
        }

        public int size() {
            if (this.values != null) {
                return this.values.size();
            }
            return 0;
        }

        public void add(V v) {
            if (this.values == null) {
                this.values = new ArrayList();
            }
            this.values.add(v);
        }
    }
}
