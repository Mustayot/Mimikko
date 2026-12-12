/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nh
 * 原始类名 : MemoryCacheAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import def.MemoryCache;

/* compiled from: MemoryCacheAdapter.java */
/* loaded from: classes.dex */
public class MemoryCacheAdapter implements MemoryCache {
    private ng.a aBY;

    @Override // def.ng
    public void ac(float f) {
    }

    @Override // def.ng
    public void cg(int i) {
    }

    @Override // def.ng
    @Nullable
    public com.bumptech.glide.load.engine.t<?> g(@NonNull com.bumptech.glide.load.d dVar) {
        return null;
    }

    @Override // def.ng
    public long getMaxSize() {
        return 0L;
    }

    @Override // def.ng
    public void vL() {
    }

    @Override // def.ng
    public long yt() {
        return 0L;
    }

    @Override // def.ng
    @Nullable
    public com.bumptech.glide.load.engine.t<?> b(@NonNull com.bumptech.glide.load.d dVar, @Nullable com.bumptech.glide.load.engine.t<?> tVar) {
        if (tVar == null) {
            return null;
        }
        this.aBY.e(tVar);
        return null;
    }

    @Override // def.ng
    public void a(@NonNull ng.a aVar) {
        this.aBY = aVar;
    }
}
