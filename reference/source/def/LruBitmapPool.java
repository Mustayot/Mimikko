/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mr
 * 原始类名 : LruBitmapPool
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.os.Build;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Log;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/* compiled from: LruBitmapPool.java */
/* loaded from: classes.dex */
public class LruBitmapPool implements BitmapPool {
    private static final String TAG = "LruBitmapPool";
    private static final Bitmap.Config aBl = Bitmap.Config.ARGB_8888;
    private final ms aBm;
    private final Set<Bitmap.Config> aBn;
    private final long aBo;
    private final a aBp;
    private long aBq;
    private int aBr;
    private int aBs;
    private int aBt;
    private int aBu;
    private long maxSize;

    /* compiled from: LruBitmapPool.java */
    private interface R {
        void t(Bitmap bitmap);

        void u(Bitmap bitmap);
    }

    mr(long j, ms msVar, Set<Bitmap.Config> set) {
        this.aBo = j;
        this.maxSize = j;
        this.aBm = msVar;
        this.aBn = set;
        this.aBp = new ArchTaskExecutor();
    }

    public mr(long j) {
        this(j, yj(), yk());
    }

    public mr(long j, Set<Bitmap.Config> set) {
        this(j, yj(), set);
    }

    @Override // def.ml
    public long getMaxSize() {
        return this.maxSize;
    }

    @Override // def.ml
    public synchronized void ac(float f) {
        this.maxSize = Math.round(this.aBo * f);
        yf();
    }

    @Override // def.ml
    public synchronized void n(Bitmap bitmap) {
        if (bitmap == null) {
            throw new NullPointerException("Bitmap must not be null");
        }
        if (bitmap.isRecycled()) {
            throw new IllegalStateException("Cannot pool recycled bitmap");
        }
        if (bitmap.isMutable() && this.aBm.p(bitmap) <= this.maxSize && this.aBn.contains(bitmap.getConfig())) {
            int p = this.aBm.p(bitmap);
            this.aBm.n(bitmap);
            this.aBp.t(bitmap);
            this.aBt++;
            this.aBq += p;
            if (Log.isLoggable(TAG, 2)) {
                Log.v(TAG, "Put bitmap in pool=" + this.aBm.o(bitmap));
            }
            dump();
            yf();
            return;
        }
        if (Log.isLoggable(TAG, 2)) {
            Log.v(TAG, "Reject bitmap from pool, bitmap: " + this.aBm.o(bitmap) + ", is mutable: " + bitmap.isMutable() + ", is allowed config: " + this.aBn.contains(bitmap.getConfig()));
        }
        bitmap.recycle();
    }

    private void yf() {
        X(this.maxSize);
    }

    @Override // def.ml
    @NonNull
    public Bitmap b(int i, int i2, Bitmap.Config config) {
        Bitmap h = h(i, i2, config);
        if (h != null) {
            h.eraseColor(0);
            return h;
        }
        return createBitmap(i, i2, config);
    }

    @Override // def.ml
    @NonNull
    public Bitmap g(int i, int i2, Bitmap.Config config) {
        Bitmap h = h(i, i2, config);
        return h == null ? createBitmap(i, i2, config) : h;
    }

    @NonNull
    private static Bitmap createBitmap(int i, int i2, @Nullable Bitmap.Config config) {
        if (config == null) {
            config = aBl;
        }
        return Bitmap.createBitmap(i, i2, config);
    }

    @TargetApi(26)
    private static void b(Bitmap.Config config) {
        if (Build.VERSION.SDK_INT >= 26 && config == Bitmap.Config.HARDWARE) {
            throw new IllegalArgumentException("Cannot create a mutable Bitmap with config: " + config + ". Consider setting Downsampler#ALLOW_HARDWARE_CONFIG to false in your RequestOptions and/or in GlideBuilder.setDefaultRequestOptions");
        }
    }

    @Nullable
    private synchronized Bitmap h(int i, int i2, @Nullable Bitmap.Config config) {
        Bitmap b2;
        b(config);
        b2 = this.aBm.b(i, i2, config != null ? config : aBl);
        if (b2 == null) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Missing bitmap=" + this.aBm.c(i, i2, config));
            }
            this.aBs++;
        } else {
            this.aBr++;
            this.aBq -= this.aBm.p(b2);
            this.aBp.u(b2);
            r(b2);
        }
        if (Log.isLoggable(TAG, 2)) {
            Log.v(TAG, "Get bitmap=" + this.aBm.c(i, i2, config));
        }
        dump();
        return b2;
    }

    private static void r(Bitmap bitmap) {
        bitmap.setHasAlpha(true);
        s(bitmap);
    }

    @TargetApi(19)
    private static void s(Bitmap bitmap) {
        if (Build.VERSION.SDK_INT >= 19) {
            bitmap.setPremultiplied(true);
        }
    }

    @Override // def.ml
    public void vL() {
        if (Log.isLoggable(TAG, 3)) {
            Log.d(TAG, "clearMemory");
        }
        X(0L);
    }

    @Override // def.ml
    @SuppressLint({"InlinedApi"})
    public void cg(int i) {
        if (Log.isLoggable(TAG, 3)) {
            Log.d(TAG, "trimMemory, level=" + i);
        }
        if (i >= 40) {
            vL();
        } else if (i >= 20 || i == 15) {
            X(getMaxSize() / 2);
        }
    }

    private synchronized void X(long j) {
        while (this.aBq > j) {
            Bitmap xZ = this.aBm.xZ();
            if (xZ == null) {
                if (Log.isLoggable(TAG, 5)) {
                    Log.w(TAG, "Size mismatch, resetting");
                    yi();
                }
                this.aBq = 0L;
                return;
            }
            this.aBp.u(xZ);
            this.aBq -= this.aBm.p(xZ);
            this.aBu++;
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Evicting bitmap=" + this.aBm.o(xZ));
            }
            dump();
            xZ.recycle();
        }
    }

    private void dump() {
        if (Log.isLoggable(TAG, 2)) {
            yi();
        }
    }

    private void yi() {
        Log.v(TAG, "Hits=" + this.aBr + ", misses=" + this.aBs + ", puts=" + this.aBt + ", evictions=" + this.aBu + ", currentSize=" + this.aBq + ", maxSize=" + this.maxSize + "\nStrategy=" + this.aBm);
    }

    private static ms yj() {
        if (Build.VERSION.SDK_INT >= 19) {
            return new SizeConfigStrategy();
        }
        return new AttributeStrategy();
    }

    @TargetApi(26)
    private static Set<Bitmap.Config> yk() {
        HashSet hashSet = new HashSet(Arrays.asList(Bitmap.Config.values()));
        if (Build.VERSION.SDK_INT >= 19) {
            hashSet.add(null);
        }
        if (Build.VERSION.SDK_INT >= 26) {
            hashSet.remove(Bitmap.Config.HARDWARE);
        }
        return Collections.unmodifiableSet(hashSet);
    }

    /* compiled from: LruBitmapPool.java */
    private static class DefaultTaskExecutor implements R {
        private final Set<Bitmap> aBv = Collections.synchronizedSet(new HashSet());

        private c() {
        }

        @Override // def.mr.a
        public void t(Bitmap bitmap) {
            if (this.aBv.contains(bitmap)) {
                throw new IllegalStateException("Can't add already added bitmap: " + bitmap + " [" + bitmap.getWidth() + "x" + bitmap.getHeight() + "]");
            }
            this.aBv.add(bitmap);
        }

        @Override // def.mr.a
        public void u(Bitmap bitmap) {
            if (!this.aBv.contains(bitmap)) {
                throw new IllegalStateException("Cannot remove bitmap not in tracker");
            }
            this.aBv.remove(bitmap);
        }
    }

    /* compiled from: LruBitmapPool.java */
    private static final class ArchTaskExecutor implements R {
        @Override // def.mr.a
        public void t(Bitmap bitmap) {
        }

        @Override // def.mr.a
        public void u(Bitmap bitmap) {
        }

        b() {
        }
    }
}
