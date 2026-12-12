/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ng
 * 原始类名 : MemoryCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ng.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: MemoryCache.java */
/* loaded from: classes.dex */
public interface MemoryCache {

    /* compiled from: MemoryCache.java */
    public interface R {
        void e(@NonNull com.bumptech.glide.load.engine.t<?> tVar);
    }

    void a(@NonNull a aVar);

    void ac(float f);

    @Nullable
    com.bumptech.glide.load.engine.t<?> b(@NonNull com.bumptech.glide.load.d dVar, @Nullable com.bumptech.glide.load.engine.t<?> tVar);

    void cg(int i);

    @Nullable
    com.bumptech.glide.load.engine.t<?> g(@NonNull com.bumptech.glide.load.d dVar);

    long getMaxSize();

    void vL();

    long yt();
}
