/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amu
 * 原始类名 : FileDownloadLine
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Notification;
import android.os.Looper;
import java.io.File;

/* compiled from: FileDownloadLine.java */
/* loaded from: classes3.dex */
public class FileDownloadLine {

    /* compiled from: FileDownloadLine.java */
    interface ArchTaskExecutor {
        void Sv();

        Object getValue();
    }

    public void startForeground(final int i, final Notification notification) {
        if (anh.Tc().Tk()) {
            anh.Tc().startForeground(i, notification);
        } else {
            a(new ArchTaskExecutor() { // from class: def.amu.1
                @Override // def.amu.b
                public Object getValue() {
                    return null;
                }

                @Override // def.amu.b
                public void Sv() {
                    anh.Tc().startForeground(i, notification);
                }
            });
        }
    }

    public long hP(final int i) {
        if (anh.Tc().Tk()) {
            return anh.Tc().hP(i);
        }
        b bVar = new ArchTaskExecutor() { // from class: def.amu.2
            private long bvC;

            @Override // def.amu.b
            public void Sv() {
                this.bvC = anh.Tc().hP(i);
            }

            @Override // def.amu.b
            public Object getValue() {
                return Long.valueOf(this.bvC);
            }
        };
        a(bVar);
        return ((Long) bVar.getValue()).longValue();
    }

    public long hQ(final int i) {
        if (anh.Tc().Tk()) {
            return anh.Tc().hQ(i);
        }
        b bVar = new ArchTaskExecutor() { // from class: def.amu.3
            private long bvC;

            @Override // def.amu.b
            public void Sv() {
                this.bvC = anh.Tc().hQ(i);
            }

            @Override // def.amu.b
            public Object getValue() {
                return Long.valueOf(this.bvC);
            }
        };
        a(bVar);
        return ((Long) bVar.getValue()).longValue();
    }

    public byte n(final int i, final String str) {
        if (anh.Tc().Tk()) {
            return anh.Tc().n(i, str);
        }
        if (str != null && new File(str).exists()) {
            return (byte) -3;
        }
        b bVar = new ArchTaskExecutor() { // from class: def.amu.4
            private byte bvD;

            @Override // def.amu.b
            public void Sv() {
                this.bvD = anh.Tc().n(i, str);
            }

            @Override // def.amu.b
            public Object getValue() {
                return Byte.valueOf(this.bvD);
            }
        };
        a(bVar);
        return ((Byte) bVar.getValue()).byteValue();
    }

    private void a(b bVar) {
        a aVar = new R(bVar);
        synchronized (aVar) {
            anh.Tc().s(aVar);
            if (!aVar.isFinished()) {
                if (Thread.currentThread() == Looper.getMainLooper().getThread()) {
                    throw new IllegalThreadStateException("Sorry, FileDownloader can not block the main thread, because the system is also  callbacks ServiceConnection#onServiceConnected method in the main thread.");
                }
                try {
                    aVar.wait(200000L);
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    /* compiled from: FileDownloadLine.java */
    static class R implements Runnable {
        private boolean bvE = false;
        private final b bvF;

        a(b bVar) {
            this.bvF = bVar;
        }

        public boolean isFinished() {
            return this.bvE;
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (this) {
                this.bvF.Sv();
                this.bvE = true;
                notifyAll();
            }
        }
    }
}
