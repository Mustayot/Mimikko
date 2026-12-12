/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nb
 * 原始类名 : DiskLruCacheWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.Log;
import def.DiskLruCache;
import def.DiskCache;
import java.io.File;
import java.io.IOException;

/* compiled from: DiskLruCacheWrapper.java */
/* loaded from: classes.dex */
public class DiskLruCacheWrapper implements DiskCache {
    private static final String TAG = "DiskLruCacheWrapper";
    private static final int aBS = 1;
    private static final int aBT = 1;
    private static nb aBU;
    private le aBX;
    private final File directory;
    private final long maxSize;
    private final mz aBW = new DiskCacheWriteLocker();
    private final nj aBV = new SafeKeyGenerator();

    @Deprecated
    public static synchronized mx a(File file, long j) {
        nb nbVar;
        synchronized (nb.class) {
            if (aBU == null) {
                aBU = new DiskLruCacheWrapper(file, j);
            }
            nbVar = aBU;
        }
        return nbVar;
    }

    public static mx b(File file, long j) {
        return new DiskLruCacheWrapper(file, j);
    }

    @Deprecated
    protected nb(File file, long j) {
        this.directory = file;
        this.maxSize = j;
    }

    private synchronized le yq() throws IOException {
        if (this.aBX == null) {
            this.aBX = le.a(this.directory, 1, 1, this.maxSize);
        }
        return this.aBX;
    }

    @Override // def.mx
    public File e(com.bumptech.glide.load.d dVar) {
        String h = this.aBV.h(dVar);
        if (Log.isLoggable(TAG, 2)) {
            Log.v(TAG, "Get: Obtained: " + h + " for for Key: " + dVar);
        }
        try {
            le.d aQ = yq().aQ(h);
            if (aQ != null) {
                return aQ.cl(0);
            }
            return null;
        } catch (IOException e) {
            if (!Log.isLoggable(TAG, 5)) {
                return null;
            }
            Log.w(TAG, "Unable to get from disk cache", e);
            return null;
        }
    }

    @Override // def.mx
    public void a(com.bumptech.glide.load.d dVar, mx.b bVar) {
        le yq;
        String h = this.aBV.h(dVar);
        this.aBW.aU(h);
        try {
            if (Log.isLoggable(TAG, 2)) {
                Log.v(TAG, "Put: Obtained: " + h + " for for Key: " + dVar);
            }
            try {
                yq = yq();
            } catch (IOException e) {
                if (Log.isLoggable(TAG, 5)) {
                    Log.w(TAG, "Unable to put to disk cache", e);
                }
            }
            if (yq.aQ(h) != null) {
                return;
            }
            le.b aR = yq.aR(h);
            if (aR == null) {
                throw new IllegalStateException("Had two simultaneous puts for: " + h);
            }
            try {
                if (bVar.l(aR.cl(0))) {
                    aR.commit();
                }
                aR.abortUnlessCommitted();
            } catch (Throwable th) {
                aR.abortUnlessCommitted();
                throw th;
            }
        } finally {
            this.aBW.aV(h);
        }
    }

    @Override // def.mx
    public void f(com.bumptech.glide.load.d dVar) {
        try {
            yq().remove(this.aBV.h(dVar));
        } catch (IOException e) {
            if (Log.isLoggable(TAG, 5)) {
                Log.w(TAG, "Unable to delete from disk cache", e);
            }
        }
    }

    @Override // def.mx
    public synchronized void clear() {
        try {
            try {
                yq().delete();
            } catch (IOException e) {
                if (Log.isLoggable(TAG, 5)) {
                    Log.w(TAG, "Unable to clear disk cache or disk cache cleared externally", e);
                }
            }
        } finally {
            yr();
        }
    }

    private synchronized void yr() {
        this.aBX = null;
    }
}
