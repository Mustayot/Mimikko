/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pv
 * 原始类名 : TranscoderRegistry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: TranscoderRegistry.java */
/* loaded from: classes.dex */
public class TranscoderRegistry {
    private final List<a<?, ?>> aGG = new ArrayList();

    public synchronized <Z, R> void b(@NonNull Class<Z> cls, @NonNull Class<R> cls2, @NonNull pu<Z, R> puVar) {
        this.aGG.add(new R<>(cls, cls2, puVar));
    }

    @NonNull
    public synchronized <Z, R> pu<Z, R> e(@NonNull Class<Z> cls, @NonNull Class<R> cls2) {
        if (cls2.isAssignableFrom(cls)) {
            return pw.zO();
        }
        for (a<?, ?> aVar : this.aGG) {
            if (aVar.d(cls, cls2)) {
                return (pu<Z, R>) aVar.azF;
            }
        }
        throw new IllegalArgumentException("No transcoder registered to transcode from " + cls + " to " + cls2);
    }

    @NonNull
    public synchronized <Z, R> List<Class<R>> f(@NonNull Class<Z> cls, @NonNull Class<R> cls2) {
        ArrayList arrayList = new ArrayList();
        if (cls2.isAssignableFrom(cls)) {
            arrayList.add(cls2);
            return arrayList;
        }
        Iterator<a<?, ?>> it = this.aGG.iterator();
        while (it.hasNext()) {
            if (it.next().d(cls, cls2)) {
                arrayList.add(cls2);
            }
        }
        return arrayList;
    }

    /* compiled from: TranscoderRegistry.java */
    private static final class R<Z, R> {
        private final Class<Z> aGH;
        private final Class<R> aGI;
        final pu<Z, R> azF;

        a(@NonNull Class<Z> cls, @NonNull Class<R> cls2, @NonNull pu<Z, R> puVar) {
            this.aGH = cls;
            this.aGI = cls2;
            this.azF = puVar;
        }

        public boolean d(@NonNull Class<?> cls, @NonNull Class<?> cls2) {
            return this.aGH.isAssignableFrom(cls) && cls2.isAssignableFrom(this.aGI);
        }
    }
}
