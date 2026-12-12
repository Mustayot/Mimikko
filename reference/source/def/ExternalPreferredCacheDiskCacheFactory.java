/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nd
 * 原始类名 : ExternalPreferredCacheDiskCacheFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.Nullable;
import def.DiskCache;
import def.DiskLruCacheFactory;
import java.io.File;

/* compiled from: ExternalPreferredCacheDiskCacheFactory.java */
/* loaded from: classes.dex */
public final class ExternalPreferredCacheDiskCacheFactory extends DiskLruCacheFactory {
    public nd(Context context) {
        this(context, mx.a.auk, 262144000L);
    }

    public nd(Context context, long j) {
        this(context, mx.a.auk, j);
    }

    public nd(final Context context, final String str, long j) {
        super(new DiskLruCacheFactory.a() { // from class: def.nd.1
            @Nullable
            private File ys() {
                File cacheDir = context.getCacheDir();
                if (cacheDir == null) {
                    return null;
                }
                return str != null ? new File(cacheDir, str) : cacheDir;
            }

            @Override // def.na.a
            public File yp() {
                File externalCacheDir;
                File ys = ys();
                return ((ys == null || !ys.exists()) && (externalCacheDir = context.getExternalCacheDir()) != null && externalCacheDir.canWrite()) ? str != null ? new File(externalCacheDir, str) : externalCacheDir : ys;
            }
        }, j);
    }
}
