/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aoh
 * 原始类名 : DownloadRunnable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aoh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Process;
import com.liulishuo.filedownloader.model.FileDownloadHeader;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.ConnectTask;
import def.FetchDataTask;
import java.io.IOException;
import java.net.SocketException;

/* compiled from: DownloadRunnable.java */
/* loaded from: classes3.dex */
public class DownloadRunnable implements Runnable {
    private final int bxC;
    private final aod byC;
    private final aok byD;
    private aoj byE;
    final int byF;
    private final boolean byc;
    private final String path;
    private volatile boolean paused;

    private aoh(int i, int i2, aod aodVar, aok aokVar, boolean z, String str) {
        this.bxC = i;
        this.byF = i2;
        this.paused = false;
        this.byD = aokVar;
        this.path = str;
        this.byC = aodVar;
        this.byc = z;
    }

    public void pause() {
        this.paused = true;
        if (this.byE != null) {
            this.byE.pause();
        }
    }

    public void SK() {
        pause();
    }

    /* JADX WARN: Removed duplicated region for block: B:45:0x0105  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x013c A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:73:0x014b  */
    @Override // java.lang.Runnable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void run() {
        anv anvVar;
        Exception e;
        anv anvVar2;
        Process.setThreadPriority(10);
        long j = this.byC.TK().bxL;
        anv anvVar3 = null;
        boolean z = false;
        while (!this.paused) {
            try {
                try {
                    try {
                        anvVar2 = this.byC.TH();
                        try {
                            try {
                                int responseCode = anvVar2.getResponseCode();
                                if (apc.bBo) {
                                    apc.c(this, "the connection[%d] for %d, is connected %s with code[%d]", Integer.valueOf(this.byF), Integer.valueOf(this.bxC), this.byC.TK(), Integer.valueOf(responseCode));
                                }
                                if (responseCode != 206 && responseCode != 200) {
                                    throw new SocketException(apf.h("Connection failed with request[%s] response[%s] http-state[%d] on task[%d-%d], which is changed after verify connection, so please try again.", this.byC.getRequestHeader(), anvVar2.getResponseHeaderFields(), Integer.valueOf(responseCode), Integer.valueOf(this.bxC), Integer.valueOf(this.byF)));
                                }
                            } catch (aol | IOException | IllegalAccessException | IllegalArgumentException e2) {
                                e = e2;
                                anvVar = anvVar2;
                                z = false;
                                try {
                                    if (this.byD.e(e)) {
                                        this.byD.f(e);
                                        if (anvVar == null) {
                                            return;
                                        }
                                    } else if (z && this.byE == null) {
                                        apc.d(this, "it is valid to retry and connection is valid but create fetch-data-task failed, so give up directly with %s", e);
                                        this.byD.f(e);
                                        if (anvVar == null) {
                                            return;
                                        }
                                    } else {
                                        if (this.byE != null) {
                                            long Ui = Ui();
                                            if (Ui > 0) {
                                                this.byC.bH(Ui);
                                            }
                                        }
                                        this.byD.g(e);
                                        if (anvVar != null) {
                                            anvVar.TA();
                                        }
                                        anvVar3 = anvVar;
                                    }
                                    anvVar.TA();
                                    return;
                                } catch (Throwable th) {
                                    th = th;
                                    anvVar2 = anvVar;
                                    if (anvVar2 != null) {
                                        anvVar2.TA();
                                    }
                                    throw th;
                                }
                            }
                            try {
                                aoj.a aVar = new FetchDataTask.a();
                                if (this.paused) {
                                    if (anvVar2 != null) {
                                        anvVar2.TA();
                                        return;
                                    }
                                    return;
                                }
                                this.byE = aVar.iA(this.bxC).iz(this.byF).b(this.byD).a(this).co(this.byc).e(anvVar2).c(this.byC.TK()).dC(this.path).Uw();
                                this.byE.run();
                                if (this.paused) {
                                    this.byE.pause();
                                }
                                if (anvVar2 != null) {
                                    anvVar2.TA();
                                    return;
                                }
                                return;
                            } catch (aol | IOException | IllegalAccessException | IllegalArgumentException e3) {
                                e = e3;
                                anvVar = anvVar2;
                                z = true;
                                if (this.byD.e(e)) {
                                }
                                anvVar.TA();
                                return;
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            if (anvVar2 != null) {
                            }
                            throw th;
                        }
                    } catch (aol | IOException | IllegalAccessException | IllegalArgumentException e4) {
                        anvVar = anvVar3;
                        e = e4;
                    }
                } catch (Throwable th3) {
                    th = th3;
                    anvVar2 = anvVar3;
                }
            } catch (aol | IOException | IllegalAccessException | IllegalArgumentException e5) {
                anvVar = anvVar3;
                e = e5;
            }
        }
        if (anvVar3 != null) {
            anvVar3.TA();
        }
    }

    private long Ui() {
        any TQ = aof.TO().TQ();
        if (this.byF >= 0) {
            for (com.liulishuo.filedownloader.model.a aVar : TQ.iq(this.bxC)) {
                if (aVar.getIndex() == this.byF) {
                    return aVar.UH();
                }
            }
            return 0L;
        }
        FileDownloadModel ip = TQ.ip(this.bxC);
        if (ip != null) {
            return ip.UK();
        }
        return 0L;
    }

    /* compiled from: DownloadRunnable.java */
    public static class R {
        private Boolean bwh;
        private aok byD;
        private final aod.a byG = new ConnectTask.a();
        private Integer byH;
        private String path;

        public a a(aok aokVar) {
            this.byD = aokVar;
            return this;
        }

        public a ix(int i) {
            this.byG.iw(i);
            return this;
        }

        public a dz(String str) {
            this.byG.dw(str);
            return this;
        }

        public a dA(String str) {
            this.byG.dx(str);
            return this;
        }

        public a c(FileDownloadHeader fileDownloadHeader) {
            this.byG.a(fileDownloadHeader);
            return this;
        }

        public a b(aoe aoeVar) {
            this.byG.a(aoeVar);
            return this;
        }

        public a dB(String str) {
            this.path = str;
            return this;
        }

        public a cm(boolean z) {
            this.bwh = Boolean.valueOf(z);
            return this;
        }

        public a k(Integer num) {
            this.byH = num;
            return this;
        }

        public aoh Uj() {
            if (this.byD == null || this.path == null || this.bwh == null || this.byH == null) {
                throw new IllegalArgumentException(apf.h("%s %s %B", this.byD, this.path, this.bwh));
            }
            aod TL = this.byG.TL();
            return new DownloadRunnable(TL.bxC, this.byH.intValue(), TL, this.byD, this.bwh.booleanValue(), this.path);
        }

        aoh a(aod aodVar) {
            return new DownloadRunnable(aodVar.bxC, 0, aodVar, this.byD, false, "");
        }
    }
}
