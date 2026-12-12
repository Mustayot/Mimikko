/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qd
 * 原始类名 : EncoderRegistry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.util.ArrayList;
import java.util.List;

/* compiled from: EncoderRegistry.java */
/* loaded from: classes.dex */
public class EncoderRegistry {
    private final List<a<?>> aHr = new ArrayList();

    @Nullable
    public synchronized <T> com.bumptech.glide.load.a<T> C(@NonNull Class<T> cls) {
        for (a<?> aVar : this.aHr) {
            if (aVar.B(cls)) {
                return (com.bumptech.glide.load.a<T>) aVar.ayN;
            }
        }
        return null;
    }

    public synchronized <T> void d(@NonNull Class<T> cls, @NonNull com.bumptech.glide.load.a<T> aVar) {
        this.aHr.add(new R<>(cls, aVar));
    }

    public synchronized <T> void e(@NonNull Class<T> cls, @NonNull com.bumptech.glide.load.a<T> aVar) {
        this.aHr.add(0, new R<>(cls, aVar));
    }

    /* compiled from: EncoderRegistry.java */
    private static final class R<T> {
        final com.bumptech.glide.load.a<T> ayN;
        private final Class<T> dataClass;

        a(@NonNull Class<T> cls, @NonNull com.bumptech.glide.load.a<T> aVar) {
            this.dataClass = cls;
            this.ayN = aVar;
        }

        boolean B(@NonNull Class<?> cls) {
            return this.dataClass.isAssignableFrom(cls);
        }
    }
}
