/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amy
 * 原始类名 : FileDownloadMessageStation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.Executor;
import java.util.concurrent.LinkedBlockingQueue;

/* compiled from: FileDownloadMessageStation.java */
/* loaded from: classes3.dex */
public class FileDownloadMessageStation {
    static final int bvM = 1;
    static final int bvN = 2;
    public static final int bvP = 10;
    public static final int bvQ = 5;
    static int bvR = 10;
    static int bvS = 5;
    private final Executor bvJ;
    private final LinkedBlockingQueue<anj> bvK;
    private final Object bvL;
    private final ArrayList<anj> bvO;
    private final Handler handler;

    /* compiled from: FileDownloadMessageStation.java */
    private static final class R {
        private static final amy bvV = new FileDownloadMessageStation();

        private a() {
        }
    }

    public static amy SD() {
        return a.bvV;
    }

    private amy() {
        this.bvJ = apa.p(5, "BlockCompleted");
        this.bvL = new Object();
        this.bvO = new ArrayList<>();
        this.handler = new Handler(Looper.getMainLooper(), new ArchTaskExecutor());
        this.bvK = new LinkedBlockingQueue<>();
    }

    void a(anj anjVar) {
        a(anjVar, false);
    }

    void a(final anj anjVar, boolean z) {
        if (anjVar.SI()) {
            anjVar.SH();
            return;
        }
        if (anjVar.SJ()) {
            this.bvJ.execute(new Runnable() { // from class: def.amy.1
                @Override // java.lang.Runnable
                public void run() {
                    anjVar.SH();
                }
            });
            return;
        }
        if (!SE() && !this.bvK.isEmpty()) {
            synchronized (this.bvL) {
                if (!this.bvK.isEmpty()) {
                    Iterator<anj> it = this.bvK.iterator();
                    while (it.hasNext()) {
                        b(it.next());
                    }
                }
                this.bvK.clear();
            }
        }
        if (!SE() || z) {
            b(anjVar);
        } else {
            c(anjVar);
        }
    }

    private void b(anj anjVar) {
        this.handler.sendMessage(this.handler.obtainMessage(1, anjVar));
    }

    private void c(anj anjVar) {
        synchronized (this.bvL) {
            this.bvK.offer(anjVar);
        }
        push();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void push() {
        int i;
        synchronized (this.bvL) {
            if (this.bvO.isEmpty()) {
                if (this.bvK.isEmpty()) {
                    return;
                }
                if (!SE()) {
                    this.bvK.drainTo(this.bvO);
                    i = 0;
                } else {
                    i = bvR;
                    int min = Math.min(this.bvK.size(), bvS);
                    for (int i2 = 0; i2 < min; i2++) {
                        this.bvO.add(this.bvK.remove());
                    }
                }
                this.handler.sendMessageDelayed(this.handler.obtainMessage(2, this.bvO), i);
            }
        }
    }

    /* compiled from: FileDownloadMessageStation.java */
    private static class ArchTaskExecutor implements Handler.Callback {
        private b() {
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (message.what == 1) {
                ((anj) message.obj).SH();
            } else if (message.what == 2) {
                q((ArrayList) message.obj);
                amy.SD().push();
            }
            return true;
        }

        private void q(ArrayList<anj> arrayList) {
            Iterator<anj> it = arrayList.iterator();
            while (it.hasNext()) {
                it.next().SH();
            }
            arrayList.clear();
        }
    }

    public static boolean SE() {
        return bvR > 0;
    }
}
