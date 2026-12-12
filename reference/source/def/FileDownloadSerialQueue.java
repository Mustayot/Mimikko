/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ape
 * 原始类名 : FileDownloadSerialQueue
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ape.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import def.BaseDownloadTask;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.LinkedBlockingQueue;

/* compiled from: FileDownloadSerialQueue.java */
/* loaded from: classes3.dex */
public class FileDownloadSerialQueue {
    private static final int bBL = 1;
    public static final int bBM = 0;
    volatile amm bBN;
    final a bBO;
    private final Handler mHandler;
    private final Object bBI = new Object();
    private final BlockingQueue<amm> bBJ = new LinkedBlockingQueue();
    private final List<amm> bBK = new ArrayList();
    volatile boolean paused = false;
    private final HandlerThread mHandlerThread = new HandlerThread(apf.dX("SerialDownloadManager"));

    public ape() {
        this.mHandlerThread.start();
        this.mHandler = new Handler(this.mHandlerThread.getLooper(), new ArchTaskExecutor());
        this.bBO = new R(new WeakReference(this));
        VB();
    }

    public void q(amm ammVar) {
        synchronized (this.bBO) {
            if (this.paused) {
                this.bBK.add(ammVar);
                return;
            }
            try {
                this.bBJ.put(ammVar);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
    }

    public void pause() {
        synchronized (this.bBO) {
            if (this.paused) {
                apc.d(this, "require pause this queue(remain %d), but it has already been paused", Integer.valueOf(this.bBJ.size()));
                return;
            }
            this.paused = true;
            this.bBJ.drainTo(this.bBK);
            if (this.bBN != null) {
                this.bBN.c(this.bBO);
                this.bBN.pause();
            }
        }
    }

    public void resume() {
        synchronized (this.bBO) {
            if (!this.paused) {
                apc.d(this, "require resume this queue(remain %d), but it is still running", Integer.valueOf(this.bBJ.size()));
                return;
            }
            this.paused = false;
            this.bBJ.addAll(this.bBK);
            this.bBK.clear();
            if (this.bBN == null) {
                VB();
            } else {
                this.bBN.b(this.bBO);
                this.bBN.start();
            }
        }
    }

    public int Vy() {
        if (this.bBN != null) {
            return this.bBN.getId();
        }
        return 0;
    }

    public int Vz() {
        return this.bBJ.size() + this.bBK.size();
    }

    public List<amm> VA() {
        ArrayList arrayList;
        synchronized (this.bBO) {
            if (this.bBN != null) {
                pause();
            }
            arrayList = new ArrayList(this.bBK);
            this.bBK.clear();
            this.mHandler.removeMessages(1);
            this.mHandlerThread.interrupt();
            this.mHandlerThread.quit();
        }
        return arrayList;
    }

    /* compiled from: FileDownloadSerialQueue.java */
    private class ArchTaskExecutor implements Handler.Callback {
        private b() {
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (message.what != 1) {
                return false;
            }
            try {
                if (ape.this.paused) {
                    return false;
                }
                ape.this.bBN = (amm) ape.this.bBJ.take();
                ape.this.bBN.b(ape.this.bBO).start();
                return false;
            } catch (InterruptedException unused) {
                return false;
            }
        }
    }

    /* compiled from: FileDownloadSerialQueue.java */
    private static class R implements BaseDownloadTask.a {
        private final WeakReference<ape> bBP;

        a(WeakReference<ape> weakReference) {
            this.bBP = weakReference;
        }

        @Override // def.amm.a
        public synchronized void a(amm ammVar) {
            ammVar.c(this);
            if (this.bBP == null) {
                return;
            }
            ape apeVar = this.bBP.get();
            if (apeVar == null) {
                return;
            }
            apeVar.bBN = null;
            if (apeVar.paused) {
                return;
            }
            apeVar.VB();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void VB() {
        this.mHandler.sendEmptyMessage(1);
    }
}
