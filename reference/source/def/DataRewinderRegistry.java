/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.lt
 * 原始类名 : DataRewinderRegistry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/lt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import def.DataRewinder;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* compiled from: DataRewinderRegistry.java */
/* loaded from: classes.dex */
public class DataRewinderRegistry {
    private static final ls.a<?> axM = new DataRewinder.a<Object>() { // from class: def.lt.1
        @Override // def.ls.a
        @NonNull
        public ls<Object> H(@NonNull Object obj) {
            return new R(obj);
        }

        @Override // def.ls.a
        @NonNull
        public Class<Object> wW() {
            throw new UnsupportedOperationException("Not implemented");
        }
    };
    private final Map<Class<?>, ls.a<?>> axL = new HashMap();

    public synchronized void b(@NonNull ls.a<?> aVar) {
        this.axL.put(aVar.wW(), aVar);
    }

    @NonNull
    public synchronized <T> ls<T> H(@NonNull T t) {
        ls.a<?> aVar;
        rx.checkNotNull(t);
        aVar = this.axL.get(t.getClass());
        if (aVar == null) {
            Iterator<ls.a<?>> it = this.axL.values().iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                ls.a<?> next = it.next();
                if (next.wW().isAssignableFrom(t.getClass())) {
                    aVar = next;
                    break;
                }
            }
        }
        if (aVar == null) {
            aVar = axM;
        }
        return (ls<T>) aVar.H(t);
    }

    /* compiled from: DataRewinderRegistry.java */
    private static final class R implements DataRewinder<Object> {
        private final Object data;

        @Override // def.ls
        public void cleanup() {
        }

        a(@NonNull Object obj) {
            this.data = obj;
        }

        @Override // def.ls
        @NonNull
        public Object wZ() {
            return this.data;
        }
    }
}
