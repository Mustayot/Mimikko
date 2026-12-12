/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pm
 * 原始类名 : GifFrameLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;

/* compiled from: GifFrameLoader.java */
/* loaded from: classes.dex */
class GifFrameLoader {
    private com.bumptech.glide.load.j<Bitmap> aAM;
    private boolean aGg;
    private final li aGn;
    private boolean aGo;
    private boolean aGp;
    private com.bumptech.glide.k<Bitmap> aGq;
    private a aGr;
    private boolean aGs;
    private a aGt;
    private Bitmap aGu;
    private a aGv;

    @Nullable
    private d aGw;
    final com.bumptech.glide.l auM;
    private final ml auo;
    private final List<b> callbacks;
    private final Handler handler;

    /* compiled from: GifFrameLoader.java */
    public interface ArchTaskExecutor {
        void zG();
    }

    /* compiled from: GifFrameLoader.java */
    @VisibleForTesting
    interface TaskExecutor {
        void zG();
    }

    pm(com.bumptech.glide.d dVar, li liVar, int i, int i2, com.bumptech.glide.load.j<Bitmap> jVar, Bitmap bitmap) {
        this(dVar.vH(), com.bumptech.glide.d.bd(dVar.getContext()), liVar, null, a(com.bumptech.glide.d.bd(dVar.getContext()), i, i2), jVar, bitmap);
    }

    pm(ml mlVar, com.bumptech.glide.l lVar, li liVar, Handler handler, com.bumptech.glide.k<Bitmap> kVar, com.bumptech.glide.load.j<Bitmap> jVar, Bitmap bitmap) {
        this.callbacks = new ArrayList();
        this.auM = lVar;
        handler = handler == null ? new Handler(Looper.getMainLooper(), new DefaultTaskExecutor()) : handler;
        this.auo = mlVar;
        this.handler = handler;
        this.aGq = kVar;
        this.aGn = liVar;
        a(jVar, bitmap);
    }

    void a(com.bumptech.glide.load.j<Bitmap> jVar, Bitmap bitmap) {
        this.aAM = (com.bumptech.glide.load.j) rx.checkNotNull(jVar);
        this.aGu = (Bitmap) rx.checkNotNull(bitmap);
        this.aGq = this.aGq.b(new com.bumptech.glide.request.g().b(jVar));
    }

    com.bumptech.glide.load.j<Bitmap> zy() {
        return this.aAM;
    }

    Bitmap zx() {
        return this.aGu;
    }

    void a(b bVar) {
        if (this.aGs) {
            throw new IllegalStateException("Cannot subscribe to a cleared frame loader");
        }
        if (this.callbacks.contains(bVar)) {
            throw new IllegalStateException("Cannot subscribe twice in a row");
        }
        boolean isEmpty = this.callbacks.isEmpty();
        this.callbacks.add(bVar);
        if (isEmpty) {
            start();
        }
    }

    void b(b bVar) {
        this.callbacks.remove(bVar);
        if (this.callbacks.isEmpty()) {
            stop();
        }
    }

    int getWidth() {
        return zI().getWidth();
    }

    int getHeight() {
        return zI().getHeight();
    }

    int getSize() {
        return this.aGn.wD() + zH();
    }

    int getCurrentIndex() {
        if (this.aGr != null) {
            return this.aGr.index;
        }
        return -1;
    }

    private int zH() {
        return rz.i(zI().getWidth(), zI().getHeight(), zI().getConfig());
    }

    ByteBuffer getBuffer() {
        return this.aGn.getData().asReadOnlyBuffer();
    }

    int getFrameCount() {
        return this.aGn.getFrameCount();
    }

    int wA() {
        return this.aGn.wC();
    }

    private void start() {
        if (this.aGg) {
            return;
        }
        this.aGg = true;
        this.aGs = false;
        zJ();
    }

    private void stop() {
        this.aGg = false;
    }

    void clear() {
        this.callbacks.clear();
        zK();
        stop();
        if (this.aGr != null) {
            this.auM.d(this.aGr);
            this.aGr = null;
        }
        if (this.aGt != null) {
            this.auM.d(this.aGt);
            this.aGt = null;
        }
        if (this.aGv != null) {
            this.auM.d(this.aGv);
            this.aGv = null;
        }
        this.aGn.clear();
        this.aGs = true;
    }

    Bitmap zI() {
        return this.aGr != null ? this.aGr.zN() : this.aGu;
    }

    private void zJ() {
        if (!this.aGg || this.aGo) {
            return;
        }
        if (this.aGp) {
            rx.b(this.aGv == null, "Pending target must be null when starting from the first frame");
            this.aGn.wz();
            this.aGp = false;
        }
        if (this.aGv != null) {
            a aVar = this.aGv;
            this.aGv = null;
            a(aVar);
        } else {
            this.aGo = true;
            long uptimeMillis = SystemClock.uptimeMillis() + this.aGn.wx();
            this.aGn.advance();
            this.aGt = new R(this.handler, this.aGn.wy(), uptimeMillis);
            this.aGq.b(com.bumptech.glide.request.g.j(zM())).y(this.aGn).b((com.bumptech.glide.k<Bitmap>) this.aGt);
        }
    }

    private void zK() {
        if (this.aGu != null) {
            this.auo.n(this.aGu);
            this.aGu = null;
        }
    }

    void zL() {
        rx.b(!this.aGg, "Can't restart a running animation");
        this.aGp = true;
        if (this.aGv != null) {
            this.auM.d(this.aGv);
            this.aGv = null;
        }
    }

    @VisibleForTesting
    void a(@Nullable d dVar) {
        this.aGw = dVar;
    }

    @VisibleForTesting
    void a(a aVar) {
        if (this.aGw != null) {
            this.aGw.zG();
        }
        this.aGo = false;
        if (this.aGs) {
            this.handler.obtainMessage(2, aVar).sendToTarget();
            return;
        }
        if (!this.aGg) {
            this.aGv = aVar;
            return;
        }
        if (aVar.zN() != null) {
            zK();
            a aVar2 = this.aGr;
            this.aGr = aVar;
            for (int size = this.callbacks.size() - 1; size >= 0; size--) {
                this.callbacks.get(size).zG();
            }
            if (aVar2 != null) {
                this.handler.obtainMessage(2, aVar2).sendToTarget();
            }
        }
        zJ();
    }

    /* compiled from: GifFrameLoader.java */
    private class DefaultTaskExecutor implements Handler.Callback {
        static final int aGA = 2;
        static final int aGz = 1;

        c() {
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (message.what == 1) {
                pm.this.a((a) message.obj);
                return true;
            }
            if (message.what != 2) {
                return false;
            }
            pm.this.auM.d((a) message.obj);
            return false;
        }
    }

    /* compiled from: GifFrameLoader.java */
    @VisibleForTesting
    static class R extends SimpleTarget<Bitmap> {
        private final long aGx;
        private Bitmap aGy;
        private final Handler handler;
        final int index;

        @Override // def.qw
        public /* bridge */ /* synthetic */ void a(@NonNull Object obj, @Nullable re reVar) {
            a((Bitmap) obj, (re<? super Bitmap>) reVar);
        }

        a(Handler handler, int i, long j) {
            this.handler = handler;
            this.index = i;
            this.aGx = j;
        }

        Bitmap zN() {
            return this.aGy;
        }

        public void a(@NonNull Bitmap bitmap, @Nullable re<? super Bitmap> reVar) {
            this.aGy = bitmap;
            this.handler.sendMessageAtTime(this.handler.obtainMessage(1, this), this.aGx);
        }
    }

    private static com.bumptech.glide.k<Bitmap> a(com.bumptech.glide.l lVar, int i, int i2) {
        return lVar.wd().b(com.bumptech.glide.request.g.a(com.bumptech.glide.load.engine.h.azJ).bl(true).bn(true).au(i, i2));
    }

    private static com.bumptech.glide.load.d zM() {
        return new ObjectKey(Double.valueOf(Math.random()));
    }
}
