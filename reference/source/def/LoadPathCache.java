/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qf
 * 原始类名 : LoadPathCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.Nullable;
import android.support.v4.util.ArrayMap;
import java.util.Collections;
import java.util.concurrent.atomic.AtomicReference;

/* compiled from: LoadPathCache.java */
/* loaded from: classes.dex */
public class LoadPathCache {
    private static final com.bumptech.glide.load.engine.r<?, ?, ?> aHs = new com.bumptech.glide.load.engine.r<>(Object.class, Object.class, Object.class, Collections.singletonList(new com.bumptech.glide.load.engine.g(Object.class, Object.class, Object.class, Collections.emptyList(), new UnitTranscoder(), null)), null);
    private final ArrayMap<rw, com.bumptech.glide.load.engine.r<?, ?, ?>> aHt = new ArrayMap<>();
    private final AtomicReference<rw> aHu = new AtomicReference<>();

    public boolean a(@Nullable com.bumptech.glide.load.engine.r<?, ?, ?> rVar) {
        return aHs.equals(rVar);
    }

    @Nullable
    public <Data, TResource, Transcode> com.bumptech.glide.load.engine.r<Data, TResource, Transcode> d(Class<Data> cls, Class<TResource> cls2, Class<Transcode> cls3) {
        com.bumptech.glide.load.engine.r<Data, TResource, Transcode> rVar;
        rw e = e(cls, cls2, cls3);
        synchronized (this.aHt) {
            rVar = (com.bumptech.glide.load.engine.r) this.aHt.get(e);
        }
        this.aHu.set(e);
        return rVar;
    }

    public void a(Class<?> cls, Class<?> cls2, Class<?> cls3, @Nullable com.bumptech.glide.load.engine.r<?, ?, ?> rVar) {
        synchronized (this.aHt) {
            ArrayMap<rw, com.bumptech.glide.load.engine.r<?, ?, ?>> arrayMap = this.aHt;
            rw rwVar = new MultiClassKey(cls, cls2, cls3);
            if (rVar == null) {
                rVar = aHs;
            }
            arrayMap.put(rwVar, rVar);
        }
    }

    private rw e(Class<?> cls, Class<?> cls2, Class<?> cls3) {
        rw andSet = this.aHu.getAndSet(null);
        if (andSet == null) {
            andSet = new MultiClassKey();
        }
        andSet.f(cls, cls2, cls3);
        return andSet;
    }
}
