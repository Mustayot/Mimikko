/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ang
 * 原始类名 : FileDownloadTaskLauncher
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ang.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.ITaskHunter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;

/* compiled from: FileDownloadTaskLauncher.java */
/* loaded from: classes3.dex */
class FileDownloadTaskLauncher {
    private final b bws = new ArchTaskExecutor();

    ang() {
    }

    /* compiled from: FileDownloadTaskLauncher.java */
    private static class R {
        private static final ang bwt = new FileDownloadTaskLauncher();

        private a() {
        }

        static {
            com.liulishuo.filedownloader.message.c.UF().a(new MessageSnapshotGate());
        }
    }

    public static ang SY() {
        return a.bwt;
    }

    synchronized void a(ann.b bVar) {
        this.bws.c(bVar);
    }

    synchronized void SZ() {
        this.bws.SZ();
    }

    synchronized void b(ann.b bVar) {
        this.bws.b(bVar);
    }

    synchronized void e(amx amxVar) {
        this.bws.e(amxVar);
    }

    /* compiled from: FileDownloadTaskLauncher.java */
    private static class ArchTaskExecutor {
        private ThreadPoolExecutor bwu;
        private LinkedBlockingQueue<Runnable> bwv;

        b() {
            init();
        }

        public void c(ann.b bVar) {
            this.bwu.execute(new DefaultTaskExecutor(bVar));
        }

        public void b(ann.b bVar) {
            this.bwv.remove(bVar);
        }

        public void e(amx amxVar) {
            if (amxVar == null) {
                apc.d(this, "want to expire by listener, but the listener provided is null", new Object[0]);
                return;
            }
            ArrayList arrayList = new ArrayList();
            Iterator<Runnable> it = this.bwv.iterator();
            while (it.hasNext()) {
                Runnable next = it.next();
                c cVar = (c) next;
                if (cVar.f(amxVar)) {
                    cVar.Tb();
                    arrayList.add(next);
                }
            }
            if (arrayList.isEmpty()) {
                return;
            }
            if (apc.bBo) {
                apc.c(this, "expire %d tasks with listener[%s]", Integer.valueOf(arrayList.size()), amxVar);
            }
            Iterator it2 = arrayList.iterator();
            while (it2.hasNext()) {
                this.bwu.remove((Runnable) it2.next());
            }
        }

        public void SZ() {
            if (apc.bBo) {
                apc.c(this, "expire %d tasks", Integer.valueOf(this.bwv.size()));
            }
            this.bwu.shutdownNow();
            init();
        }

        private void init() {
            this.bwv = new LinkedBlockingQueue<>();
            this.bwu = apa.a(3, this.bwv, "LauncherTask");
        }
    }

    /* compiled from: FileDownloadTaskLauncher.java */
    private static class DefaultTaskExecutor implements Runnable {
        private final ann.b bww;
        private boolean bwx = false;

        c(ann.b bVar) {
            this.bww = bVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.bwx) {
                return;
            }
            this.bww.start();
        }

        public boolean f(amx amxVar) {
            return this.bww != null && this.bww.c(amxVar);
        }

        public boolean equals(Object obj) {
            return super.equals(obj) || obj == this.bww;
        }

        public void Tb() {
            this.bwx = true;
        }
    }
}
