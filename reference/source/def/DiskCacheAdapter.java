/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.my
 * 原始类名 : DiskCacheAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/my.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.DiskCache;
import java.io.File;

/* compiled from: DiskCacheAdapter.java */
/* loaded from: classes.dex */
public class DiskCacheAdapter implements DiskCache {
    @Override // def.mx
    public void a(com.bumptech.glide.load.d dVar, mx.b bVar) {
    }

    @Override // def.mx
    public void clear() {
    }

    @Override // def.mx
    public File e(com.bumptech.glide.load.d dVar) {
        return null;
    }

    @Override // def.mx
    public void f(com.bumptech.glide.load.d dVar) {
    }

    /* compiled from: DiskCacheAdapter.java */
    public static final class R implements DiskCache.a {
        @Override // def.mx.a
        public mx yn() {
            return new DiskCacheAdapter();
        }
    }
}
