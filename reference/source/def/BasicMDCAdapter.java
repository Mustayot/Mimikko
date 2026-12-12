/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ckp
 * 原始类名 : BasicMDCAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ckp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.HashMap;
import java.util.Map;
import java.util.Set;

/* compiled from: BasicMDCAdapter.java */
/* loaded from: classes3.dex */
public class BasicMDCAdapter implements MDCAdapter {
    private InheritableThreadLocal<Map<String, String>> efB = new InheritableThreadLocal<Map<String, String>>() { // from class: def.ckp.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // java.lang.InheritableThreadLocal
        /* renamed from: P, reason: merged with bridge method [inline-methods] */
        public Map<String, String> childValue(Map<String, String> map) {
            if (map == null) {
                return null;
            }
            return new HashMap(map);
        }
    };

    @Override // def.clj
    public void put(String str, String str2) {
        if (str == null) {
            throw new IllegalArgumentException("key cannot be null");
        }
        Map<String, String> map = this.efB.get();
        if (map == null) {
            map = new HashMap<>();
            this.efB.set(map);
        }
        map.put(str, str2);
    }

    @Override // def.clj
    public String get(String str) {
        Map<String, String> map = this.efB.get();
        if (map == null || str == null) {
            return null;
        }
        return map.get(str);
    }

    @Override // def.clj
    public void remove(String str) {
        Map<String, String> map = this.efB.get();
        if (map != null) {
            map.remove(str);
        }
    }

    @Override // def.clj
    public void clear() {
        Map<String, String> map = this.efB.get();
        if (map != null) {
            map.clear();
            this.efB.remove();
        }
    }

    public Set<String> getKeys() {
        Map<String, String> map = this.efB.get();
        if (map != null) {
            return map.keySet();
        }
        return null;
    }

    @Override // def.clj
    public Map<String, String> baw() {
        Map<String, String> map = this.efB.get();
        if (map != null) {
            return new HashMap(map);
        }
        return null;
    }

    @Override // def.clj
    public void O(Map<String, String> map) {
        this.efB.set(new HashMap(map));
    }
}
