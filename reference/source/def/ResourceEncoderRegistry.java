/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qi
 * 原始类名 : ResourceEncoderRegistry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.util.ArrayList;
import java.util.List;

/* compiled from: ResourceEncoderRegistry.java */
/* loaded from: classes.dex */
public class ResourceEncoderRegistry {
    private final List<a<?>> aHr = new ArrayList();

    public synchronized <Z> void d(@NonNull Class<Z> cls, @NonNull com.bumptech.glide.load.i<Z> iVar) {
        this.aHr.add(new R<>(cls, iVar));
    }

    public synchronized <Z> void e(@NonNull Class<Z> cls, @NonNull com.bumptech.glide.load.i<Z> iVar) {
        this.aHr.add(0, new R<>(cls, iVar));
    }

    @Nullable
    public synchronized <Z> com.bumptech.glide.load.i<Z> D(@NonNull Class<Z> cls) {
        int size = this.aHr.size();
        for (int i = 0; i < size; i++) {
            a<?> aVar = this.aHr.get(i);
            if (aVar.B(cls)) {
                return (com.bumptech.glide.load.i<Z>) aVar.azx;
            }
        }
        return null;
    }

    /* compiled from: ResourceEncoderRegistry.java */
    private static final class R<T> {
        private final Class<T> ayQ;
        final com.bumptech.glide.load.i<T> azx;

        a(@NonNull Class<T> cls, @NonNull com.bumptech.glide.load.i<T> iVar) {
            this.ayQ = cls;
            this.azx = iVar;
        }

        boolean B(@NonNull Class<?> cls) {
            return this.ayQ.isAssignableFrom(cls);
        }
    }
}
