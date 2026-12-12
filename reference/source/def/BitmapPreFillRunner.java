/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nm
 * 原始类名 : BitmapPreFillRunner
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.support.annotation.NonNull;
import android.support.annotation.VisibleForTesting;
import android.util.Log;
import java.security.MessageDigest;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.TimeUnit;

/* compiled from: BitmapPreFillRunner.java */
/* loaded from: classes.dex */
final class BitmapPreFillRunner implements Runnable {

    @VisibleForTesting
    static final String TAG = "PreFillRunner";
    static final long aCR = 32;
    static final long aCS = 40;
    static final int aCT = 4;
    private final no aCV;
    private final a aCW;
    private final Set<np> aCX;
    private long aCY;
    private final ml auo;
    private final ng aup;
    private final Handler handler;
    private boolean isCancelled;
    private static final a aCQ = new R();
    static final long aCU = TimeUnit.SECONDS.toMillis(1);

    public nm(ml mlVar, ng ngVar, no noVar) {
        this(mlVar, ngVar, noVar, aCQ, new Handler(Looper.getMainLooper()));
    }

    @VisibleForTesting
    nm(ml mlVar, ng ngVar, no noVar, a aVar, Handler handler) {
        this.aCX = new HashSet();
        this.aCY = aCS;
        this.auo = mlVar;
        this.aup = ngVar;
        this.aCV = noVar;
        this.aCW = aVar;
        this.handler = handler;
    }

    public void cancel() {
        this.isCancelled = true;
    }

    @VisibleForTesting
    boolean yH() {
        Bitmap createBitmap;
        long now = this.aCW.now();
        while (!this.aCV.isEmpty() && !Y(now)) {
            np yK = this.aCV.yK();
            if (!this.aCX.contains(yK)) {
                this.aCX.add(yK);
                createBitmap = this.auo.g(yK.getWidth(), yK.getHeight(), yK.getConfig());
            } else {
                createBitmap = Bitmap.createBitmap(yK.getWidth(), yK.getHeight(), yK.getConfig());
            }
            int z = rz.z(createBitmap);
            if (yI() >= z) {
                this.aup.b(new ArchTaskExecutor(), com.bumptech.glide.load.resource.bitmap.f.a(createBitmap, this.auo));
            } else {
                this.auo.n(createBitmap);
            }
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "allocated [" + yK.getWidth() + "x" + yK.getHeight() + "] " + yK.getConfig() + " size: " + z);
            }
        }
        return (this.isCancelled || this.aCV.isEmpty()) ? false : true;
    }

    private boolean Y(long j) {
        return this.aCW.now() - j >= 32;
    }

    private long yI() {
        return this.aup.getMaxSize() - this.aup.yt();
    }

    @Override // java.lang.Runnable
    public void run() {
        if (yH()) {
            this.handler.postDelayed(this, yJ());
        }
    }

    private long yJ() {
        long j = this.aCY;
        this.aCY = Math.min(this.aCY * 4, aCU);
        return j;
    }

    /* compiled from: BitmapPreFillRunner.java */
    private static final class ArchTaskExecutor implements com.bumptech.glide.load.d {
        b() {
        }

        @Override // com.bumptech.glide.load.d
        public void a(@NonNull MessageDigest messageDigest) {
            throw new UnsupportedOperationException();
        }
    }

    /* compiled from: BitmapPreFillRunner.java */
    @VisibleForTesting
    static class R {
        a() {
        }

        long now() {
            return SystemClock.currentThreadTimeMillis();
        }
    }
}
