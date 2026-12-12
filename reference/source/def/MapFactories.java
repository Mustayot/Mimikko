/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aag
 * 原始类名 : MapFactories
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aag.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.HashMap;
import java.util.Map;

/* compiled from: MapFactories.java */
/* loaded from: classes3.dex */
public final class MapFactories {
    private static volatile b aZQ = new R();

    /* compiled from: MapFactories.java */
    public interface ArchTaskExecutor {
        <K, V> Map<K, V> l(Map<K, V> map);
    }

    static void a(b bVar) {
        aZQ = bVar;
    }

    public static b Jv() {
        return aZQ;
    }

    /* compiled from: MapFactories.java */
    private static class R implements ArchTaskExecutor {
        private a() {
        }

        @Override // def.aag.b
        public <K, V> Map<K, V> l(Map<K, V> map) {
            return map == null ? new HashMap() : map;
        }
    }

    private aag() {
    }
}
