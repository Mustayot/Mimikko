/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.anh
 * 原始类名 : FileDownloader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/anh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Application;
import android.app.Notification;
import android.content.Context;
import com.liulishuo.filedownloader.event.DownloadServiceConnectChangedEvent;
import com.liulishuo.filedownloader.model.FileDownloadTaskAtom;
import com.liulishuo.filedownloader.services.c;
import def.BaseDownloadTask;
import java.io.File;
import java.util.Iterator;
import java.util.List;

/* compiled from: FileDownloader.java */
/* loaded from: classes3.dex */
public class FileDownloader {
    private anl bwB;
    private anm bwz;
    private static final Object bwy = new Object();
    private static final Object bwA = new Object();

    public static void bD(Context context) {
        apb.bG(context.getApplicationContext());
    }

    public static c.a d(Application application) {
        apb.bG(application.getApplicationContext());
        c.a aVar = new DefaultTaskExecutor.a();
        aof.TO().a(aVar);
        return aVar;
    }

    public static void init(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("the provided context must not be null!");
        }
        bD(context);
    }

    public static void a(Context context, c.a aVar) {
        if (apc.bBo) {
            apc.c(anh.class, "init Downloader with params: %s %s", context, aVar);
        }
        if (context == null) {
            throw new IllegalArgumentException("the provided context must not be null!");
        }
        apb.bG(context.getApplicationContext());
        aof.TO().a(aVar);
    }

    /* compiled from: FileDownloader.java */
    private static final class R {
        private static final anh bwC = new FileDownloader();

        private a() {
        }
    }

    public static anh Tc() {
        return a.bwC;
    }

    public static void ie(int i) {
        amy.bvR = i;
    }

    /* renamed from: if, reason: not valid java name */
    public static void m303if(int i) {
        if (i <= 0) {
            throw new IllegalArgumentException("sub package size must more than 0");
        }
        amy.bvS = i;
    }

    public static void Td() {
        ie(10);
    }

    public static void Te() {
        ie(-1);
    }

    public static boolean Tf() {
        return amy.SE();
    }

    public amm dt(String str) {
        return new DownloadTask(str);
    }

    public boolean a(amx amxVar, boolean z) {
        if (amxVar == null) {
            apc.d(this, "Tasks with the listener can't start, because the listener provided is null: [null, %B]", Boolean.valueOf(z));
            return false;
        }
        if (z) {
            return Tn().i(amxVar);
        }
        return Tn().h(amxVar);
    }

    public void g(amx amxVar) {
        ang.SY().e(amxVar);
        Iterator<amm.b> it = amw.SA().d(amxVar).iterator();
        while (it.hasNext()) {
            it.next().RZ().pause();
        }
    }

    public void Tg() {
        ang.SY().SZ();
        for (amm.b bVar : amw.SA().SB()) {
            bVar.RZ().pause();
        }
        if (and.SQ().isConnected()) {
            and.SQ().SS();
        } else {
            anr.Ts();
        }
    }

    public int ig(int i) {
        List<amm.b> hU = amw.SA().hU(i);
        if (hU == null || hU.isEmpty()) {
            apc.d(this, "request pause but not exist %d", Integer.valueOf(i));
            return 0;
        }
        Iterator<amm.b> it = hU.iterator();
        while (it.hasNext()) {
            it.next().RZ().pause();
        }
        return hU.size();
    }

    public boolean o(int i, String str) {
        ig(i);
        if (!and.SQ().id(i)) {
            return false;
        }
        File file = new File(apf.dQ(str));
        if (file.exists()) {
            file.delete();
        }
        File file2 = new File(str);
        if (!file2.exists()) {
            return true;
        }
        file2.delete();
        return true;
    }

    public void ST() {
        Tg();
        and.SQ().ST();
    }

    public long hP(int i) {
        amm.b hS = amw.SA().hS(i);
        if (hS == null) {
            return and.SQ().ia(i);
        }
        return hS.RZ().RI();
    }

    public long hQ(int i) {
        amm.b hS = amw.SA().hS(i);
        if (hS == null) {
            return and.SQ().hQ(i);
        }
        return hS.RZ().RL();
    }

    public byte ih(int i) {
        return n(i, null);
    }

    public byte J(String str, String str2) {
        return n(apf.M(str, str2), str2);
    }

    public byte n(int i, String str) {
        byte RN;
        amm.b hS = amw.SA().hS(i);
        if (hS == null) {
            RN = and.SQ().ib(i);
        } else {
            RN = hS.RZ().RN();
        }
        if (str != null && RN == 0 && apf.bJ(apb.getAppContext()) && new File(str).exists()) {
            return (byte) -3;
        }
        return RN;
    }

    public int a(String str, amx amxVar) {
        return a(str, apf.dN(str), amxVar);
    }

    public int a(String str, String str2, amx amxVar) {
        return b(apf.M(str, str2), amxVar);
    }

    public int b(int i, amx amxVar) {
        amm.b hS = amw.SA().hS(i);
        if (hS == null) {
            return 0;
        }
        hS.RZ().a(amxVar);
        return hS.RZ().getId();
    }

    public void Th() {
        if (Tk()) {
            return;
        }
        and.SQ().bB(apb.getAppContext());
    }

    public void s(Runnable runnable) {
        if (Tk()) {
            runnable.run();
        } else {
            and.SQ().b(apb.getAppContext(), runnable);
        }
    }

    public void Ti() {
        if (Tk()) {
            and.SQ().bC(apb.getAppContext());
        }
    }

    public boolean Tj() {
        if (!Tk() || !amw.SA().isEmpty() || !and.SQ().isIdle()) {
            return false;
        }
        Ti();
        return true;
    }

    public boolean Tk() {
        return and.SQ().isConnected();
    }

    public void a(amr amrVar) {
        ams.Sy().a(DownloadServiceConnectChangedEvent.ID, amrVar);
    }

    public void b(amr amrVar) {
        ams.Sy().b(DownloadServiceConnectChangedEvent.ID, amrVar);
    }

    public void startForeground(int i, Notification notification) {
        and.SQ().startForeground(i, notification);
    }

    public void stopForeground(boolean z) {
        and.SQ().stopForeground(z);
    }

    public boolean a(String str, String str2, long j) {
        apc.d(this, "If you invoked this method, please remove it directly feel free, it doesn't need any longer", new Object[0]);
        return true;
    }

    public boolean Y(List<FileDownloadTaskAtom> list) {
        apc.d(this, "If you invoked this method, please remove it directly feel free, it doesn't need any longer", new Object[0]);
        return true;
    }

    public boolean ic(int i) {
        if (!amw.SA().isEmpty()) {
            apc.d(this, "Can't change the max network thread count, because there are actively executing tasks in FileDownloader, please try again after all actively executing tasks are completed or invoking FileDownloader#pauseAll directly.", new Object[0]);
            return false;
        }
        return and.SQ().ic(i);
    }

    public amu Tl() {
        return new FileDownloadLine();
    }

    public amv Tm() {
        return new FileDownloadLineAsync();
    }

    anm Tn() {
        if (this.bwz == null) {
            synchronized (bwy) {
                if (this.bwz == null) {
                    this.bwz = new QueuesHandler();
                }
            }
        }
        return this.bwz;
    }

    anl To() {
        if (this.bwB == null) {
            synchronized (bwA) {
                if (this.bwB == null) {
                    this.bwB = new LostServiceConnectedHandler();
                    a((amr) this.bwB);
                }
            }
        }
        return this.bwB;
    }
}
