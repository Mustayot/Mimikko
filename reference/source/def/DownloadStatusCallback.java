/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aoi
 * 原始类名 : DownloadStatusCallback
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aoi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.sqlite.SQLiteFullException;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import android.os.SystemClock;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import java.io.File;
import java.io.IOException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.locks.LockSupport;

/* compiled from: DownloadStatusCallback.java */
/* loaded from: classes3.dex */
public class DownloadStatusCallback implements Handler.Callback {
    private static final int byK = 1;
    private static final int byL = 5;
    private static final int byM = -1;
    private static final String byU = "require callback %d but the host thread of the flow has already dead, what is occurred because of there are several reason can final this flow on different thread.";
    private final FileDownloadModel bxZ;
    private volatile Thread bxq;
    private final a byI;
    private final int byJ;
    private final int byN;
    private final int byO;
    private long byP;
    private HandlerThread byQ;
    private Handler handler;
    private volatile boolean byR = false;
    private volatile long byw = 0;
    private final AtomicLong byS = new AtomicLong();
    private final AtomicBoolean byT = new AtomicBoolean(false);
    private final AtomicBoolean byV = new AtomicBoolean(false);
    private final AtomicBoolean byW = new AtomicBoolean(true);
    private final any bxT = aof.TO().TQ();

    aoi(FileDownloadModel fileDownloadModel, int i, int i2, int i3) {
        this.bxZ = fileDownloadModel;
        this.byN = i2 >= 5 ? i2 : 5;
        this.byO = i3;
        this.byI = new R();
        this.byJ = i;
    }

    public boolean isAlive() {
        return this.byQ != null && this.byQ.isAlive();
    }

    void Uk() {
        if (this.handler != null) {
            this.handler.removeCallbacksAndMessages(null);
            this.byQ.quit();
            this.bxq = Thread.currentThread();
            while (this.byR) {
                LockSupport.parkNanos(TimeUnit.MILLISECONDS.toNanos(100L));
            }
            this.bxq = null;
        }
    }

    public void Ul() {
        this.bxZ.n((byte) 1);
        this.bxT.is(this.bxZ.getId());
        m((byte) 1);
    }

    void Um() {
        this.bxZ.n((byte) 6);
        m((byte) 6);
        this.bxT.io(this.bxZ.getId());
    }

    void a(boolean z, long j, String str, String str2) throws IllegalArgumentException {
        String eTag = this.bxZ.getETag();
        if (eTag != null && !eTag.equals(str)) {
            throw new IllegalArgumentException(apf.h("callback onConnected must with precondition succeed, but the etag is changes(%s != %s)", str, eTag));
        }
        this.byI.cn(z);
        this.bxZ.n((byte) 2);
        this.bxZ.bR(j);
        this.bxZ.setETag(str);
        this.bxZ.dF(str2);
        this.bxT.a(this.bxZ.getId(), j, str, str2);
        m((byte) 2);
        this.byP = q(j, this.byO);
        this.byV.compareAndSet(false, true);
    }

    void Un() {
        this.byQ = new HandlerThread("source-status-callback");
        this.byQ.start();
        this.handler = new Handler(this.byQ.getLooper(), this);
    }

    void bL(long j) {
        this.byS.addAndGet(j);
        this.bxZ.bQ(j);
        bM(SystemClock.elapsedRealtime());
        if (this.handler == null) {
            Ur();
        } else if (this.byT.get()) {
            c(this.handler.obtainMessage(3));
        }
    }

    void c(Exception exc, int i) {
        this.byS.set(0L);
        if (this.handler == null) {
            d(exc, i);
        } else {
            c(this.handler.obtainMessage(5, i, 0, exc));
        }
    }

    void Uo() {
        Uu();
    }

    void h(Exception exc) {
        j(exc);
    }

    void Up() throws IOException {
        if (Ut()) {
            return;
        }
        Us();
    }

    private synchronized void c(Message message) {
        if (!this.byQ.isAlive()) {
            if (apc.bBo) {
                apc.c(this, byU, Integer.valueOf(message.what));
            }
            return;
        }
        try {
            this.handler.sendMessage(message);
        } catch (IllegalStateException e) {
            if (!this.byQ.isAlive()) {
                if (apc.bBo) {
                    apc.c(this, byU, Integer.valueOf(message.what));
                }
            } else {
                throw e;
            }
        }
    }

    private static long q(long j, long j2) {
        if (j2 <= 0) {
            return -1L;
        }
        if (j == -1) {
            return 1L;
        }
        long j3 = j / j2;
        if (j3 <= 0) {
            return 1L;
        }
        return j3;
    }

    private Exception i(Exception exc) {
        long length;
        String Ug = this.bxZ.Ug();
        if ((!this.bxZ.isChunked() && !apd.Vw().bBC) || !(exc instanceof IOException) || !new File(Ug).exists()) {
            return exc;
        }
        long dT = apf.dT(Ug);
        if (dT > 4096) {
            return exc;
        }
        File file = new File(Ug);
        if (!file.exists()) {
            apc.a(this, exc, "Exception with: free space isn't enough, and the target file not exist.", new Object[0]);
            length = 0;
        } else {
            length = file.length();
        }
        if (Build.VERSION.SDK_INT >= 9) {
            return new FileDownloadOutOfSpaceException(dT, 4096L, length, exc);
        }
        return new FileDownloadOutOfSpaceException(dT, 4096L, length);
    }

    private void b(SQLiteFullException sQLiteFullException) {
        int id = this.bxZ.getId();
        if (apc.bBo) {
            apc.c(this, "the data of the task[%d] is dirty, because the SQLite full exception[%s], so remove it from the database directly.", Integer.valueOf(id), sQLiteFullException.toString());
        }
        this.bxZ.dE(sQLiteFullException.toString());
        this.bxZ.n((byte) -1);
        this.bxT.remove(id);
        this.bxT.ir(id);
    }

    private void Uq() throws IOException {
        boolean z;
        String Ug = this.bxZ.Ug();
        String targetFilePath = this.bxZ.getTargetFilePath();
        File file = new File(Ug);
        try {
            File file2 = new File(targetFilePath);
            if (file2.exists()) {
                long length = file2.length();
                if (!file2.delete()) {
                    throw new IOException(apf.h("Can't delete the old file([%s], [%d]), so can't replace it with the new downloaded one.", targetFilePath, Long.valueOf(length)));
                }
                apc.d(this, "The target file([%s], [%d]) will be replaced with the new downloaded file[%d]", targetFilePath, Long.valueOf(length), Long.valueOf(file.length()));
            }
            z = !file.renameTo(file2);
            if (z) {
                try {
                    throw new IOException(apf.h("Can't rename the  temp downloaded file(%s) to the target file(%s)", Ug, targetFilePath));
                } catch (Throwable th) {
                    th = th;
                    if (z && file.exists() && !file.delete()) {
                        apc.d(this, "delete the temp file(%s) failed, on completed downloading.", Ug);
                    }
                    throw th;
                }
            }
            if (z && file.exists() && !file.delete()) {
                apc.d(this, "delete the temp file(%s) failed, on completed downloading.", Ug);
            }
        } catch (Throwable th2) {
            th = th2;
            z = true;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x0020 A[DONT_GENERATE] */
    @Override // android.os.Handler.Callback
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean handleMessage(Message message) {
        this.byR = true;
        int i = message.what;
        try {
            if (i != 3) {
                if (i == 5) {
                    d((Exception) message.obj, message.arg1);
                }
                return true;
            }
            Ur();
            return true;
        } finally {
            this.byR = false;
            if (this.bxq != null) {
                LockSupport.unpark(this.bxq);
            }
        }
    }

    private void Ur() {
        if (this.bxZ.UK() == this.bxZ.getTotal()) {
            this.bxT.l(this.bxZ.getId(), this.bxZ.UK());
            return;
        }
        if (this.byV.compareAndSet(true, false)) {
            if (apc.bBo) {
                apc.b(this, "handleProgress update model's status with progress", new Object[0]);
            }
            this.bxZ.n((byte) 3);
        }
        if (this.byT.compareAndSet(true, false)) {
            if (apc.bBo) {
                apc.b(this, "handleProgress notify user progress status", new Object[0]);
            }
            m((byte) 3);
        }
    }

    private void Us() throws IOException {
        Uq();
        this.bxZ.n((byte) -3);
        this.bxT.m(this.bxZ.getId(), this.bxZ.getTotal());
        this.bxT.ir(this.bxZ.getId());
        m((byte) -3);
        if (apd.Vw().bBD) {
            com.liulishuo.filedownloader.services.f.g(this.bxZ);
        }
    }

    private boolean Ut() {
        if (this.bxZ.isChunked()) {
            this.bxZ.bR(this.bxZ.UK());
        } else if (this.bxZ.UK() != this.bxZ.getTotal()) {
            h(new FileDownloadGiveUpRetryException(apf.h("sofar[%d] not equal total[%d]", Long.valueOf(this.bxZ.UK()), Long.valueOf(this.bxZ.getTotal()))));
            return true;
        }
        return false;
    }

    private void d(Exception exc, int i) {
        Exception i2 = i(exc);
        this.byI.k(i2);
        this.byI.iy(this.byJ - i);
        this.bxZ.n((byte) 5);
        this.bxZ.dE(i2.toString());
        this.bxT.b(this.bxZ.getId(), i2);
        m((byte) 5);
    }

    private void Uu() {
        this.bxZ.n((byte) -2);
        this.bxT.n(this.bxZ.getId(), this.bxZ.UK());
        m((byte) -2);
    }

    private void j(Exception exc) {
        Exception i = i(exc);
        if (i instanceof SQLiteFullException) {
            b((SQLiteFullException) i);
        } else {
            try {
                this.bxZ.n((byte) -1);
                this.bxZ.dE(exc.toString());
                this.bxT.a(this.bxZ.getId(), i, this.bxZ.UK());
            } catch (SQLiteFullException e) {
                i = e;
                b((SQLiteFullException) i);
            }
        }
        this.byI.k(i);
        m((byte) -1);
    }

    private void bM(long j) {
        boolean z;
        if (!this.byW.compareAndSet(true, false)) {
            long j2 = j - this.byw;
            if (this.byP == -1 || this.byS.get() < this.byP || j2 < this.byN) {
                z = false;
                if (z || !this.byT.compareAndSet(false, true)) {
                }
                if (apc.bBo) {
                    apc.b(this, "inspectNeedCallbackToUser need callback to user", new Object[0]);
                }
                this.byw = j;
                this.byS.set(0L);
                return;
            }
        }
        z = true;
        if (z) {
        }
    }

    private void m(byte b) {
        if (b == -2) {
            if (apc.bBo) {
                apc.c(this, "High concurrent cause, Already paused and we don't need to call-back to Task in here, %d", Integer.valueOf(this.bxZ.getId()));
                return;
            }
            return;
        }
        com.liulishuo.filedownloader.message.c.UF().s(com.liulishuo.filedownloader.message.d.a(b, this.bxZ, this.byI));
    }

    /* compiled from: DownloadStatusCallback.java */
    public static class R {
        private boolean byX;
        private Exception byY;
        private int byZ;

        void cn(boolean z) {
            this.byX = z;
        }

        public boolean RT() {
            return this.byX;
        }

        void k(Exception exc) {
            this.byY = exc;
        }

        void iy(int i) {
            this.byZ = i;
        }

        public Exception getException() {
            return this.byY;
        }

        public int RV() {
            return this.byZ;
        }
    }
}
