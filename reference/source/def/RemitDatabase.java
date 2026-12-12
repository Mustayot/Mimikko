/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aoa
 * 原始类名 : RemitDatabase
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aoa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.FileDownloadDatabase;
import def.FileDownloadHelper;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.locks.LockSupport;

/* compiled from: RemitDatabase.java */
/* loaded from: classes3.dex */
public class RemitDatabase implements FileDownloadDatabase {
    private static final int bxr = 0;
    private volatile Thread bxq;
    private Handler handler;
    private final List<Integer> bxo = new ArrayList();
    private AtomicInteger bxp = new AtomicInteger();
    private final anz bxl = new NoDatabaseImpl();
    private final aob bxm = new SqliteDatabaseImpl();
    private final long bxn = apd.Vw().bBy;

    public aoa() {
        HandlerThread handlerThread = new HandlerThread(apf.dX("RemitHandoverToDB"));
        handlerThread.start();
        this.handler = new Handler(handlerThread.getLooper(), new Handler.Callback() { // from class: def.aoa.1
            @Override // android.os.Handler.Callback
            public boolean handleMessage(Message message) {
                int i = message.what;
                if (i == 0) {
                    if (aoa.this.bxq != null) {
                        LockSupport.unpark(aoa.this.bxq);
                        aoa.this.bxq = null;
                    }
                    return false;
                }
                try {
                    aoa.this.bxp.set(i);
                    aoa.this.it(i);
                    aoa.this.bxo.add(Integer.valueOf(i));
                    return false;
                } finally {
                    aoa.this.bxp.set(0);
                    if (aoa.this.bxq != null) {
                        LockSupport.unpark(aoa.this.bxq);
                        aoa.this.bxq = null;
                    }
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void it(int i) {
        if (apc.bBo) {
            apc.c(this, "sync cache to db %d", Integer.valueOf(i));
        }
        this.bxm.c(this.bxl.ip(i));
        List<com.liulishuo.filedownloader.model.a> iq = this.bxl.iq(i);
        this.bxm.ir(i);
        Iterator<com.liulishuo.filedownloader.model.a> it = iq.iterator();
        while (it.hasNext()) {
            this.bxm.a(it.next());
        }
    }

    private boolean iu(int i) {
        return !this.bxo.contains(Integer.valueOf(i));
    }

    @Override // def.any
    public void io(int i) {
        this.handler.sendEmptyMessageDelayed(i, this.bxn);
    }

    @Override // def.any
    public FileDownloadModel ip(int i) {
        return this.bxl.ip(i);
    }

    @Override // def.any
    public List<com.liulishuo.filedownloader.model.a> iq(int i) {
        return this.bxl.iq(i);
    }

    @Override // def.any
    public void ir(int i) {
        this.bxl.ir(i);
        if (iu(i)) {
            return;
        }
        this.bxm.ir(i);
    }

    @Override // def.any
    public void a(com.liulishuo.filedownloader.model.a aVar) {
        this.bxl.a(aVar);
        if (iu(aVar.getId())) {
            return;
        }
        this.bxm.a(aVar);
    }

    @Override // def.any
    public void a(int i, int i2, long j) {
        this.bxl.a(i, i2, j);
        if (iu(i)) {
            return;
        }
        this.bxm.a(i, i2, j);
    }

    @Override // def.any
    public void l(int i, long j) {
        this.bxl.l(i, j);
        if (iu(i)) {
            return;
        }
        this.bxm.l(i, j);
    }

    @Override // def.any
    public void bc(int i, int i2) {
        this.bxl.bc(i, i2);
        if (iu(i)) {
            return;
        }
        this.bxm.bc(i, i2);
    }

    @Override // def.any
    public void b(FileDownloadModel fileDownloadModel) {
        this.bxl.b(fileDownloadModel);
        if (iu(fileDownloadModel.getId())) {
            return;
        }
        this.bxm.b(fileDownloadModel);
    }

    @Override // def.any
    public void c(FileDownloadModel fileDownloadModel) {
        this.bxl.c(fileDownloadModel);
        if (iu(fileDownloadModel.getId())) {
            return;
        }
        this.bxm.c(fileDownloadModel);
    }

    @Override // def.any
    public boolean remove(int i) {
        this.bxm.remove(i);
        return this.bxl.remove(i);
    }

    @Override // def.any
    public void clear() {
        this.bxl.clear();
        this.bxm.clear();
    }

    @Override // def.any
    public void a(int i, String str, long j, long j2, int i2) {
        this.bxl.a(i, str, j, j2, i2);
        if (iu(i)) {
            return;
        }
        this.bxm.a(i, str, j, j2, i2);
    }

    @Override // def.any
    public void a(int i, long j, String str, String str2) {
        this.bxl.a(i, j, str, str2);
        if (iu(i)) {
            return;
        }
        this.bxm.a(i, j, str, str2);
    }

    @Override // def.any
    public void is(int i) {
        this.bxl.is(i);
        if (iu(i)) {
            return;
        }
        this.bxm.is(i);
    }

    @Override // def.any
    public void b(int i, Throwable th) {
        this.bxl.b(i, th);
        if (iu(i)) {
            return;
        }
        this.bxm.b(i, th);
    }

    private void iv(int i) {
        this.handler.removeMessages(i);
        if (this.bxp.get() == i) {
            this.bxq = Thread.currentThread();
            this.handler.sendEmptyMessage(0);
            LockSupport.park();
            return;
        }
        it(i);
    }

    @Override // def.any
    public void a(int i, Throwable th, long j) {
        this.bxl.a(i, th, j);
        if (iu(i)) {
            iv(i);
        }
        this.bxm.a(i, th, j);
        this.bxo.remove(Integer.valueOf(i));
    }

    @Override // def.any
    public void m(int i, long j) {
        this.bxl.m(i, j);
        if (iu(i)) {
            this.handler.removeMessages(i);
            if (this.bxp.get() == i) {
                this.bxq = Thread.currentThread();
                this.handler.sendEmptyMessage(0);
                LockSupport.park();
                this.bxm.m(i, j);
            }
        } else {
            this.bxm.m(i, j);
        }
        this.bxo.remove(Integer.valueOf(i));
    }

    @Override // def.any
    public void n(int i, long j) {
        this.bxl.n(i, j);
        if (iu(i)) {
            iv(i);
        }
        this.bxm.n(i, j);
        this.bxo.remove(Integer.valueOf(i));
    }

    @Override // def.any
    public any.a TB() {
        return this.bxm.a(this.bxl.bxi, this.bxl.bxj);
    }

    /* compiled from: RemitDatabase.java */
    public static class R implements FileDownloadHelper.c {
        @Override // def.apb.c
        public any TF() {
            return new RemitDatabase();
        }
    }
}
