/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mx
 * 原始类名 : DiskCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.io.File;

/* compiled from: DiskCache.java */
/* loaded from: classes.dex */
public interface DiskCache {

    /* compiled from: DiskCache.java */
    public interface R {
        public static final int aBI = 262144000;
        public static final String auk = "image_manager_disk_cache";

        @Nullable
        mx yn();
    }

    /* compiled from: DiskCache.java */
    public interface ArchTaskExecutor {
        boolean l(@NonNull File file);
    }

    void a(com.bumptech.glide.load.d dVar, b bVar);

    void clear();

    @Nullable
    File e(com.bumptech.glide.load.d dVar);

    void f(com.bumptech.glide.load.d dVar);
}
