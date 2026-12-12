/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aog
 * 原始类名 : DownloadLaunchRunnable
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aog.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Process;
import com.liulishuo.filedownloader.model.FileDownloadHeader;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.ConnectTask;
import def.ConnectionProfile;
import def.DownloadRunnable;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.atomic.AtomicBoolean;

/* compiled from: DownloadLaunchRunnable.java */
/* loaded from: classes3.dex */
public class DownloadLaunchRunnable implements ProcessCallback, Runnable {
    private static final int byg = 416;
    private static final int byh = -1;
    private static final ThreadPoolExecutor byn = apa.dL("ConnectionBlock");
    private final any bxT;
    private final aoi bxX;
    private final int bxY;
    private final FileDownloadModel bxZ;
    private final FileDownloadHeader bya;
    private final boolean byb;
    private final boolean byc;
    private final ano byd;
    private boolean bye;
    int byf;
    private boolean byi;
    private final boolean byj;
    private final ArrayList<aoh> byk;
    private aoh byl;
    private boolean bym;
    private boolean byo;
    private boolean byp;
    private boolean byq;
    private final AtomicBoolean byr;
    private volatile boolean bys;
    private volatile Exception byt;
    private String byu;
    private long byv;
    private long byw;
    private long byx;
    private long byy;
    private volatile boolean paused;

    private int Uc() {
        return 5;
    }

    private aog(FileDownloadModel fileDownloadModel, FileDownloadHeader fileDownloadHeader, ano anoVar, int i, int i2, boolean z, boolean z2, int i3) {
        this.bxY = 5;
        this.byi = false;
        this.byk = new ArrayList<>(5);
        this.byv = 0L;
        this.byw = 0L;
        this.byx = 0L;
        this.byy = 0L;
        this.byr = new AtomicBoolean(true);
        this.paused = false;
        this.bye = false;
        this.bxZ = fileDownloadModel;
        this.bya = fileDownloadHeader;
        this.byb = z;
        this.byc = z2;
        this.bxT = aof.TO().TQ();
        this.byj = aof.TO().TT();
        this.byd = anoVar;
        this.byf = i3;
        this.bxX = new DownloadStatusCallback(fileDownloadModel, i3, i, i2);
    }

    private aog(aoi aoiVar, FileDownloadModel fileDownloadModel, FileDownloadHeader fileDownloadHeader, ano anoVar, int i, int i2, boolean z, boolean z2, int i3) {
        this.bxY = 5;
        this.byi = false;
        this.byk = new ArrayList<>(5);
        this.byv = 0L;
        this.byw = 0L;
        this.byx = 0L;
        this.byy = 0L;
        this.byr = new AtomicBoolean(true);
        this.paused = false;
        this.bye = false;
        this.bxZ = fileDownloadModel;
        this.bya = fileDownloadHeader;
        this.byb = z;
        this.byc = z2;
        this.bxT = aof.TO().TQ();
        this.byj = aof.TO().TT();
        this.byd = anoVar;
        this.byf = i3;
        this.bxX = aoiVar;
    }

    static aog a(aoi aoiVar, FileDownloadModel fileDownloadModel, FileDownloadHeader fileDownloadHeader, ano anoVar, int i, int i2, boolean z, boolean z2, int i3) {
        return new DownloadLaunchRunnable(aoiVar, fileDownloadModel, fileDownloadHeader, anoVar, i, i2, z, z2, i3);
    }

    public void pause() {
        this.paused = true;
        if (this.byl != null) {
            this.byl.pause();
        }
        Iterator it = ((ArrayList) this.byk.clone()).iterator();
        while (it.hasNext()) {
            aoh aohVar = (aoh) it.next();
            if (aohVar != null) {
                aohVar.pause();
            }
        }
    }

    public void TZ() {
        ab(this.bxT.iq(this.bxZ.getId()));
        this.bxX.Ul();
    }

    @Override // java.lang.Runnable
    public void run() {
        List<com.liulishuo.filedownloader.model.a> iq;
        try {
            Process.setThreadPriority(10);
            if (this.bxZ.RN() != 1) {
                if (this.bxZ.RN() != -2) {
                    f(new RuntimeException(apf.h("Task[%d] can't start the download runnable, because its status is %d not %d", Integer.valueOf(this.bxZ.getId()), Byte.valueOf(this.bxZ.RN()), (byte) 1)));
                } else if (apc.bBo) {
                    apc.c(this, "High concurrent cause, start runnable but already paused %d", Integer.valueOf(this.bxZ.getId()));
                }
                this.bxX.Uk();
                if (this.paused) {
                    this.bxX.Uo();
                } else if (this.bys) {
                    this.bxX.h(this.byt);
                } else {
                    try {
                        this.bxX.Up();
                    } catch (IOException e) {
                        this.bxX.h(e);
                    }
                }
                this.byr.set(false);
                return;
            }
            if (!this.paused) {
                this.bxX.Um();
            }
            while (!this.paused) {
                try {
                    try {
                        Ue();
                        Ua();
                        Uf();
                        iq = this.bxT.iq(this.bxZ.getId());
                        ab(iq);
                    } catch (aol | aop | IOException | IllegalAccessException | IllegalArgumentException | InterruptedException e2) {
                        if (e(e2)) {
                            g(e2);
                        } else {
                            f(e2);
                        }
                    }
                    if (this.paused) {
                        this.bxZ.n((byte) -2);
                        this.bxX.Uk();
                        if (this.paused) {
                            this.bxX.Uo();
                        } else if (this.bys) {
                            this.bxX.h(this.byt);
                        } else {
                            try {
                                this.bxX.Up();
                            } catch (IOException e3) {
                                this.bxX.h(e3);
                            }
                        }
                        this.byr.set(false);
                        return;
                    }
                    long total = this.bxZ.getTotal();
                    b(total, this.bxZ.Ug());
                    int bJ = bJ(total);
                    if (bJ <= 0) {
                        throw new IllegalAccessException(apf.h("invalid connection count %d, the connection count must be larger than 0", Integer.valueOf(bJ)));
                    }
                    if (total == 0) {
                        this.bxX.Uk();
                        if (this.paused) {
                            this.bxX.Uo();
                        } else if (this.bys) {
                            this.bxX.h(this.byt);
                        } else {
                            try {
                                this.bxX.Up();
                            } catch (IOException e4) {
                                this.bxX.h(e4);
                            }
                        }
                        this.byr.set(false);
                        return;
                    }
                    if (this.paused) {
                        this.bxZ.n((byte) -2);
                        this.bxX.Uk();
                        if (this.paused) {
                            this.bxX.Uo();
                        } else if (this.bys) {
                            this.bxX.h(this.byt);
                        } else {
                            try {
                                this.bxX.Up();
                            } catch (IOException e5) {
                                this.bxX.h(e5);
                            }
                        }
                        this.byr.set(false);
                        return;
                    }
                    this.bym = bJ == 1;
                    if (this.bym) {
                        bK(total);
                    } else {
                        this.bxX.Un();
                        if (this.byo) {
                            d(bJ, iq);
                        } else {
                            i(total, bJ);
                        }
                    }
                    this.bxX.Uk();
                    if (this.paused) {
                        this.bxX.Uo();
                    } else if (this.bys) {
                        this.bxX.h(this.byt);
                    } else {
                        try {
                            this.bxX.Up();
                        } catch (IOException e6) {
                            this.bxX.h(e6);
                        }
                    }
                    this.byr.set(false);
                    return;
                } catch (b unused) {
                    this.bxX.Uk();
                    if (this.paused) {
                        this.bxX.Uo();
                    } else if (this.bys) {
                        this.bxX.h(this.byt);
                    } else {
                        try {
                            this.bxX.Up();
                        } catch (IOException e7) {
                            this.bxX.h(e7);
                        }
                    }
                    this.byr.set(false);
                    return;
                } catch (c unused2) {
                    this.bxZ.n((byte) 5);
                }
            }
            if (apc.bBo) {
                apc.c(this, "High concurrent cause, start runnable but already paused %d", Integer.valueOf(this.bxZ.getId()));
            }
            this.bxX.Uk();
            if (this.paused) {
                this.bxX.Uo();
            } else if (this.bys) {
                this.bxX.h(this.byt);
            } else {
                try {
                    this.bxX.Up();
                } catch (IOException e8) {
                    this.bxX.h(e8);
                }
            }
            this.byr.set(false);
        } catch (Throwable th) {
            this.bxX.Uk();
            if (this.paused) {
                this.bxX.Uo();
            } else if (this.bys) {
                this.bxX.h(this.byt);
            } else {
                try {
                    this.bxX.Up();
                } catch (IOException e9) {
                    this.bxX.h(e9);
                }
            }
            this.byr.set(false);
            throw th;
        }
    }

    private int bJ(long j) {
        if (!Ub()) {
            return 1;
        }
        if (this.byo) {
            return this.bxZ.UM();
        }
        return aof.TO().a(this.bxZ.getId(), this.bxZ.getUrl(), this.bxZ.getPath(), j);
    }

    private void Ua() throws IOException, c, IllegalAccessException, aop {
        aoe TM;
        anv anvVar = null;
        try {
            if (this.byi) {
                TM = aoe.a.TN();
            } else {
                TM = aoe.a.TM();
            }
            aod TL = new ConnectTask.a().iw(this.bxZ.getId()).dw(this.bxZ.getUrl()).dx(this.bxZ.getETag()).a(this.bya).a(TM).TL();
            anv TH = TL.TH();
            try {
                a(TL.getRequestHeader(), TL, TH);
                if (TH != null) {
                    TH.TA();
                }
            } catch (Throwable th) {
                th = th;
                anvVar = TH;
                if (anvVar != null) {
                    anvVar.TA();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    private boolean Ub() {
        return (!this.byo || this.bxZ.UM() > 1) && this.byp && this.byj && !this.byq;
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x0068  */
    /* JADX WARN: Removed duplicated region for block: B:15:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0061  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    void ab(List<com.liulishuo.filedownloader.model.a> list) {
        long UK;
        int UM = this.bxZ.UM();
        String Ug = this.bxZ.Ug();
        String targetFilePath = this.bxZ.getTargetFilePath();
        boolean z = UM > 1;
        if (!this.byi && ((!z || this.byj) && apf.b(this.bxZ.getId(), this.bxZ))) {
            if (!this.byj) {
                UK = new File(Ug).length();
            } else if (z) {
                if (UM == list.size()) {
                    UK = com.liulishuo.filedownloader.model.a.ac(list);
                }
            } else {
                UK = this.bxZ.UK();
            }
            this.bxZ.bP(UK);
            this.byo = UK > 0;
            if (this.byo) {
                this.bxT.ir(this.bxZ.getId());
                apf.N(targetFilePath, Ug);
                return;
            }
            return;
        }
        UK = 0;
        this.bxZ.bP(UK);
        this.byo = UK > 0;
        if (this.byo) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x008a  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x011b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(Map<String, List<String>> map, aod aodVar, anv anvVar) throws IOException, c, IllegalArgumentException, aop {
        boolean z;
        int id = this.bxZ.getId();
        int responseCode = anvVar.getResponseCode();
        this.byp = apf.b(responseCode, anvVar);
        boolean z2 = responseCode == 200 || responseCode == 201 || responseCode == 0;
        long f = apf.f(anvVar);
        String eTag = this.bxZ.getETag();
        String a2 = apf.a(id, anvVar);
        if (responseCode != 412 && ((eTag == null || eTag.equals(a2) || (!z2 && !this.byp)) && (responseCode != 201 || !aodVar.TI()))) {
            if (responseCode == byg) {
                if (this.byp && f >= 0) {
                    apc.d(this, "get 416 but the Content-Range is returned, no need to retry", new Object[0]);
                } else if (this.bxZ.UK() > 0) {
                    apc.d(this, "get 416, precondition failed and just retry", new Object[0]);
                } else if (!this.byi) {
                    this.byi = true;
                    apc.d(this, "get 416, precondition failed and need to retry with discarding range", new Object[0]);
                }
            }
            z = false;
            if (!z) {
                if (this.byo) {
                    apc.d(this, "there is precondition failed on this request[%d] with old etag[%s]、new etag[%s]、response code is %d", Integer.valueOf(id), eTag, a2, Integer.valueOf(responseCode));
                }
                this.bxT.ir(this.bxZ.getId());
                apf.N(this.bxZ.getTargetFilePath(), this.bxZ.Ug());
                this.byo = false;
                if (eTag != null && eTag.equals(a2)) {
                    apc.d(this, "the old etag[%s] is the same to the new etag[%s], but the response status code is %d not Partial(206), so wo have to start this task from very beginning for task[%d]!", eTag, a2, Integer.valueOf(responseCode), Integer.valueOf(id));
                    a2 = null;
                }
                this.bxZ.bP(0L);
                this.bxZ.bR(0L);
                this.bxZ.setETag(a2);
                this.bxZ.UN();
                this.bxT.a(id, this.bxZ.getETag(), this.bxZ.UK(), this.bxZ.getTotal(), this.bxZ.UM());
                throw new DefaultTaskExecutor();
            }
            this.byu = aodVar.TJ();
            if (this.byp || z2) {
                String a3 = this.bxZ.RD() ? apf.a(anvVar, this.bxZ.getUrl()) : null;
                this.byq = f == -1;
                this.bxX.a(this.byo && this.byp, f, a2, a3);
                return;
            }
            throw new FileDownloadHttpException(responseCode, map, anvVar.getResponseHeaderFields());
        }
        z = true;
        if (!z) {
        }
    }

    private void bK(long j) throws IOException, IllegalAccessException {
        aoe d;
        if (!this.byp) {
            this.bxZ.bP(0L);
            d = aoe.a.bI(j);
        } else {
            d = aoe.a.d(this.bxZ.UK(), this.bxZ.UK(), j - this.bxZ.UK());
        }
        this.byl = new DownloadRunnable.a().ix(this.bxZ.getId()).k(-1).a(this).dz(this.bxZ.getUrl()).dA(this.bxZ.getETag()).c(this.bya).cm(this.byc).b(d).dB(this.bxZ.Ug()).Uj();
        this.bxZ.iE(1);
        this.bxT.bc(this.bxZ.getId(), 1);
        if (this.paused) {
            this.bxZ.n((byte) -2);
            this.byl.pause();
        } else {
            this.byl.run();
        }
    }

    private void d(int i, List<com.liulishuo.filedownloader.model.a> list) throws InterruptedException {
        if (i <= 1 || list.size() != i) {
            throw new IllegalArgumentException();
        }
        a(list, this.bxZ.getTotal());
    }

    private void i(long j, int i) throws InterruptedException {
        long j2 = j / i;
        int id = this.bxZ.getId();
        ArrayList arrayList = new ArrayList();
        long j3 = 0;
        int i2 = 0;
        while (i2 < i) {
            long j4 = i2 == i + (-1) ? -1L : (j3 + j2) - 1;
            com.liulishuo.filedownloader.model.a aVar = new com.liulishuo.filedownloader.model.a();
            aVar.setId(id);
            aVar.setIndex(i2);
            aVar.setStartOffset(j3);
            aVar.bN(j3);
            aVar.bO(j4);
            arrayList.add(aVar);
            this.bxT.a(aVar);
            j3 += j2;
            i2++;
        }
        this.bxZ.iE(i);
        this.bxT.bc(id, i);
        a(arrayList, j);
    }

    private void a(List<com.liulishuo.filedownloader.model.a> list, long j) throws InterruptedException {
        long UI;
        int id = this.bxZ.getId();
        String eTag = this.bxZ.getETag();
        String url = this.byu != null ? this.byu : this.bxZ.getUrl();
        String Ug = this.bxZ.Ug();
        if (apc.bBo) {
            apc.c(this, "fetch data with multiple connection(count: [%d]) for task[%d] totalLength[%d]", Integer.valueOf(list.size()), Integer.valueOf(id), Long.valueOf(j));
        }
        boolean z = this.byo;
        long j2 = 0;
        long j3 = 0;
        for (com.liulishuo.filedownloader.model.a aVar : list) {
            if (aVar.UI() == -1) {
                UI = j - aVar.UH();
            } else {
                UI = (aVar.UI() - aVar.UH()) + 1;
            }
            long j4 = UI;
            j3 += aVar.UH() - aVar.getStartOffset();
            if (j4 == j2) {
                if (apc.bBo) {
                    apc.c(this, "pass connection[%d-%d], because it has been completed", Integer.valueOf(aVar.getId()), Integer.valueOf(aVar.getIndex()));
                }
            } else {
                aoh Uj = new DownloadRunnable.a().ix(id).k(Integer.valueOf(aVar.getIndex())).a(this).dz(url).dA(z ? eTag : null).c(this.bya).cm(this.byc).b(aoe.a.a(aVar.getStartOffset(), aVar.UH(), aVar.UI(), j4)).dB(Ug).Uj();
                if (apc.bBo) {
                    apc.c(this, "enable multiple connection: %s", aVar);
                }
                if (Uj == null) {
                    throw new IllegalArgumentException("the download runnable must not be null!");
                }
                this.byk.add(Uj);
            }
            j2 = 0;
        }
        if (j3 != this.bxZ.UK()) {
            apc.d(this, "correct the sofar[%d] from connection table[%d]", Long.valueOf(this.bxZ.UK()), Long.valueOf(j3));
            this.bxZ.bP(j3);
        }
        ArrayList arrayList = new ArrayList(this.byk.size());
        Iterator<aoh> it = this.byk.iterator();
        while (it.hasNext()) {
            aoh next = it.next();
            if (this.paused) {
                next.pause();
            } else {
                arrayList.add(Executors.callable(next));
            }
        }
        if (this.paused) {
            this.bxZ.n((byte) -2);
            return;
        }
        List<Future> invokeAll = byn.invokeAll(arrayList);
        if (apc.bBo) {
            for (Future future : invokeAll) {
                apc.c(this, "finish sub-task for [%d] %B %B", Integer.valueOf(id), Boolean.valueOf(future.isDone()), Boolean.valueOf(future.isCancelled()));
            }
        }
    }

    private void b(long j, String str) throws IOException, IllegalAccessException {
        aow aowVar;
        if (j != -1) {
            try {
                aowVar = apf.eb(this.bxZ.Ug());
                try {
                    long length = new File(str).length();
                    long j2 = j - length;
                    long dT = apf.dT(str);
                    if (dT < j2) {
                        throw new FileDownloadOutOfSpaceException(dT, j2, length);
                    }
                    if (!apd.Vw().bBC) {
                        aowVar.setLength(j);
                    }
                } catch (Throwable th) {
                    th = th;
                    if (aowVar != null) {
                        aowVar.close();
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
                aowVar = null;
            }
        } else {
            aowVar = null;
        }
        if (aowVar != null) {
            aowVar.close();
        }
    }

    @Override // def.aok
    public void bL(long j) {
        if (this.paused) {
            return;
        }
        this.bxX.bL(j);
    }

    @Override // def.aok
    public void a(aoh aohVar, long j, long j2) {
        if (this.paused) {
            if (apc.bBo) {
                apc.c(this, "the task[%d] has already been paused, so pass the completed callback", Integer.valueOf(this.bxZ.getId()));
                return;
            }
            return;
        }
        int i = aohVar.byF;
        if (apc.bBo) {
            apc.c(this, "the connection has been completed(%d): [%d, %d)  %d", Integer.valueOf(i), Long.valueOf(j), Long.valueOf(j2), Long.valueOf(this.bxZ.getTotal()));
        }
        if (!this.bym) {
            synchronized (this.byk) {
                this.byk.remove(aohVar);
            }
        } else {
            if (j == 0 || j2 == this.bxZ.getTotal()) {
                return;
            }
            apc.a(this, "the single task not completed corrected(%d, %d != %d) for task(%d)", Long.valueOf(j), Long.valueOf(j2), Long.valueOf(this.bxZ.getTotal()), Integer.valueOf(this.bxZ.getId()));
        }
    }

    @Override // def.aok
    public boolean e(Exception exc) {
        if (exc instanceof FileDownloadHttpException) {
            int code = ((aom) exc).getCode();
            if (this.bym && code == byg && !this.bye) {
                apf.N(this.bxZ.getTargetFilePath(), this.bxZ.Ug());
                this.bye = true;
                return true;
            }
        }
        return this.byf > 0 && !(exc instanceof FileDownloadGiveUpRetryException);
    }

    @Override // def.aok
    public void f(Exception exc) {
        this.bys = true;
        this.byt = exc;
        if (this.paused) {
            if (apc.bBo) {
                apc.c(this, "the task[%d] has already been paused, so pass the error callback", Integer.valueOf(this.bxZ.getId()));
            }
        } else {
            Iterator it = ((ArrayList) this.byk.clone()).iterator();
            while (it.hasNext()) {
                aoh aohVar = (aoh) it.next();
                if (aohVar != null) {
                    aohVar.SK();
                }
            }
        }
    }

    @Override // def.aok
    public void g(Exception exc) {
        if (this.paused) {
            if (apc.bBo) {
                apc.c(this, "the task[%d] has already been paused, so pass the retry callback", Integer.valueOf(this.bxZ.getId()));
            }
        } else {
            int i = this.byf;
            this.byf = i - 1;
            if (i < 0) {
                apc.a(this, "valid retry times is less than 0(%d) for download task(%d)", Integer.valueOf(this.byf), Integer.valueOf(this.bxZ.getId()));
            }
            this.bxX.c(exc, this.byf);
        }
    }

    @Override // def.aok
    public void Ud() {
        this.bxT.l(this.bxZ.getId(), this.bxZ.UK());
    }

    private void Ue() throws FileDownloadGiveUpRetryException {
        if (this.byc && !apf.dY("android.permission.ACCESS_NETWORK_STATE")) {
            throw new FileDownloadGiveUpRetryException(apf.h("Task[%d] can't start the download runnable, because this task require wifi, but user application nor current process has %s, so we can't check whether the network type connection.", Integer.valueOf(this.bxZ.getId()), "android.permission.ACCESS_NETWORK_STATE"));
        }
        if (this.byc && apf.VG()) {
            throw new FileDownloadNetworkPolicyException();
        }
    }

    private void Uf() throws DefaultTaskExecutor, b {
        int id = this.bxZ.getId();
        if (this.bxZ.RD()) {
            String targetFilePath = this.bxZ.getTargetFilePath();
            int M = apf.M(this.bxZ.getUrl(), targetFilePath);
            if (apb.a(id, targetFilePath, this.byb, false)) {
                this.bxT.remove(id);
                this.bxT.ir(id);
                throw new ArchTaskExecutor();
            }
            FileDownloadModel ip = this.bxT.ip(M);
            if (ip != null) {
                if (apb.a(id, ip, this.byd, false)) {
                    this.bxT.remove(id);
                    this.bxT.ir(id);
                    throw new ArchTaskExecutor();
                }
                List<com.liulishuo.filedownloader.model.a> iq = this.bxT.iq(M);
                this.bxT.remove(M);
                this.bxT.ir(M);
                apf.ed(this.bxZ.getTargetFilePath());
                if (apf.b(M, ip)) {
                    this.bxZ.bP(ip.UK());
                    this.bxZ.bR(ip.getTotal());
                    this.bxZ.setETag(ip.getETag());
                    this.bxZ.iE(ip.UM());
                    this.bxT.c(this.bxZ);
                    if (iq != null) {
                        for (com.liulishuo.filedownloader.model.a aVar : iq) {
                            aVar.setId(id);
                            this.bxT.a(aVar);
                        }
                    }
                    throw new DefaultTaskExecutor();
                }
            }
            if (apb.a(id, this.bxZ.UK(), this.bxZ.Ug(), targetFilePath, this.byd)) {
                this.bxT.remove(id);
                this.bxT.ir(id);
                throw new ArchTaskExecutor();
            }
        }
    }

    public int getId() {
        return this.bxZ.getId();
    }

    public boolean isAlive() {
        return this.byr.get() || this.bxX.isAlive();
    }

    public String Ug() {
        return this.bxZ.Ug();
    }

    /* compiled from: DownloadLaunchRunnable.java */
    class DefaultTaskExecutor extends Throwable {
        c() {
        }
    }

    /* compiled from: DownloadLaunchRunnable.java */
    class ArchTaskExecutor extends Throwable {
        b() {
        }
    }

    /* compiled from: DownloadLaunchRunnable.java */
    public static class R {
        private Boolean bwg;
        private Boolean bwh;
        private FileDownloadHeader bxD;
        private FileDownloadModel bxZ;
        private Integer byA;
        private Integer byB;
        private ano byd;
        private Integer byz;

        public a f(FileDownloadModel fileDownloadModel) {
            this.bxZ = fileDownloadModel;
            return this;
        }

        public a b(FileDownloadHeader fileDownloadHeader) {
            this.bxD = fileDownloadHeader;
            return this;
        }

        public a a(ano anoVar) {
            this.byd = anoVar;
            return this;
        }

        public a h(Integer num) {
            this.byz = num;
            return this;
        }

        public a i(Integer num) {
            this.byA = num;
            return this;
        }

        public a d(Boolean bool) {
            this.bwg = bool;
            return this;
        }

        public a e(Boolean bool) {
            this.bwh = bool;
            return this;
        }

        public a j(Integer num) {
            this.byB = num;
            return this;
        }

        public aog Uh() {
            if (this.bxZ == null || this.byd == null || this.byz == null || this.byA == null || this.bwg == null || this.bwh == null || this.byB == null) {
                throw new IllegalArgumentException();
            }
            return new DownloadLaunchRunnable(this.bxZ, this.bxD, this.byd, this.byz.intValue(), this.byA.intValue(), this.bwg.booleanValue(), this.bwh.booleanValue(), this.byB.intValue());
        }
    }
}
