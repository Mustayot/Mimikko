/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nf
 * 原始类名 : LruResourceCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import def.MemoryCache;

/* compiled from: LruResourceCache.java */
/* loaded from: classes.dex */
public class LruResourceCache extends LruCache<com.bumptech.glide.load.d, com.bumptech.glide.load.engine.t<?>> implements MemoryCache {
    private ng.a aBY;

    @Override // def.ng
    @Nullable
    public /* synthetic */ com.bumptech.glide.load.engine.t b(@NonNull com.bumptech.glide.load.d dVar, @Nullable com.bumptech.glide.load.engine.t tVar) {
        return (com.bumptech.glide.load.engine.t) super.put(dVar, tVar);
    }

    @Override // def.ng
    @Nullable
    public /* synthetic */ com.bumptech.glide.load.engine.t g(@NonNull com.bumptech.glide.load.d dVar) {
        return (com.bumptech.glide.load.engine.t) super.remove(dVar);
    }

    public nf(long j) {
        super(j);
    }

    @Override // def.ng
    public void a(@NonNull ng.a aVar) {
        this.aBY = aVar;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.ru
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void e(@NonNull com.bumptech.glide.load.d dVar, @Nullable com.bumptech.glide.load.engine.t<?> tVar) {
        if (this.aBY == null || tVar == null) {
            return;
        }
        this.aBY.e(tVar);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.ru
    /* renamed from: i, reason: merged with bridge method [inline-methods] */
    public int L(@Nullable com.bumptech.glide.load.engine.t<?> tVar) {
        if (tVar == null) {
            return super.L(null);
        }
        return tVar.getSize();
    }

    @Override // def.ng
    @SuppressLint({"InlinedApi"})
    public void cg(int i) {
        if (i >= 40) {
            vL();
        } else if (i >= 20 || i == 15) {
            X(getMaxSize() / 2);
        }
    }
}
