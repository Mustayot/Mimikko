/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amq
 * 原始类名 : DownloadTaskHunter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.liulishuo.filedownloader.message.MessageSnapshot;
import com.liulishuo.filedownloader.model.FileDownloadHeader;
import def.BaseDownloadTask;
import def.IDownloadSpeed;
import def.ITaskHunter;
import java.io.File;
import java.io.IOException;
import java.security.InvalidParameterException;
import java.util.ArrayList;

/* compiled from: DownloadTaskHunter.java */
/* loaded from: classes3.dex */
public class DownloadTaskHunter implements BaseDownloadTask.d, ann, ann.a, ann.b {
    private long buP;
    private final Object bvh;
    private anj bvl;
    private final a bvm;
    private final ani.b bvp;
    private final ani.a bvq;
    private long bvr;
    private int bvs;
    private boolean bvt;
    private boolean bvu;
    private String bvv;
    private volatile byte bvn = 0;
    private Throwable bvo = null;
    private boolean bvw = false;

    /* compiled from: DownloadTaskHunter.java */
    interface R {
        FileDownloadHeader Sp();

        amm.b Sq();

        ArrayList<amm.a> Sr();

        void dr(String str);
    }

    @Override // def.ann.a
    public boolean a(MessageSnapshot messageSnapshot) {
        if (!com.liulishuo.filedownloader.model.b.bd(RN(), messageSnapshot.RN())) {
            if (apc.bBo) {
                apc.c(this, "can't update mStatus change by keep ahead, %d, but the current mStatus is %d, %d", Byte.valueOf(this.bvn), Byte.valueOf(RN()), Integer.valueOf(getId()));
            }
            return false;
        }
        e(messageSnapshot);
        return true;
    }

    @Override // def.ann.a
    public boolean b(MessageSnapshot messageSnapshot) {
        byte RN = RN();
        byte RN2 = messageSnapshot.RN();
        if (-2 == RN && com.liulishuo.filedownloader.model.b.iH(RN2)) {
            if (apc.bBo) {
                apc.c(this, "High concurrent cause, callback pending, but has already be paused %d", Integer.valueOf(getId()));
            }
            return true;
        }
        if (!com.liulishuo.filedownloader.model.b.be(RN, RN2)) {
            if (apc.bBo) {
                apc.c(this, "can't update mStatus change by keep flow, %d, but the current mStatus is %d, %d", Byte.valueOf(this.bvn), Byte.valueOf(RN()), Integer.valueOf(getId()));
            }
            return false;
        }
        e(messageSnapshot);
        return true;
    }

    @Override // def.ann.a
    public boolean c(MessageSnapshot messageSnapshot) {
        if (!com.liulishuo.filedownloader.model.b.k(this.bvm.Sq().RZ())) {
            return false;
        }
        e(messageSnapshot);
        return true;
    }

    @Override // def.ann.a
    public boolean d(MessageSnapshot messageSnapshot) {
        if (!this.bvm.Sq().RZ().RD() || messageSnapshot.RN() != -4 || RN() != 2) {
            return false;
        }
        e(messageSnapshot);
        return true;
    }

    @Override // def.ann.a
    public anj Ss() {
        return this.bvl;
    }

    @Override // def.ann.a
    public MessageSnapshot n(Throwable th) {
        this.bvn = (byte) -1;
        this.bvo = th;
        return com.liulishuo.filedownloader.message.d.a(getId(), Su(), th);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void e(MessageSnapshot messageSnapshot) {
        amm RZ = this.bvm.Sq().RZ();
        byte RN = messageSnapshot.RN();
        this.bvn = RN;
        this.bvt = messageSnapshot.RX();
        switch (RN) {
            case -4:
                this.bvp.reset();
                int hR = amw.SA().hR(RZ.getId());
                if (hR + ((hR > 1 || !RZ.RD()) ? 0 : amw.SA().hR(apf.M(RZ.getUrl(), RZ.getTargetFilePath()))) <= 1) {
                    byte ib = and.SQ().ib(RZ.getId());
                    apc.d(this, "warn, but no mListener to receive, switch to pending %d %d", Integer.valueOf(RZ.getId()), Integer.valueOf(ib));
                    if (com.liulishuo.filedownloader.model.b.iH(ib)) {
                        this.bvn = (byte) 1;
                        this.buP = messageSnapshot.UA();
                        this.bvr = messageSnapshot.Uz();
                        this.bvp.bE(this.bvr);
                        this.bvl.f(((MessageSnapshot.a) messageSnapshot).UE());
                        break;
                    }
                }
                amw.SA().a(this.bvm.Sq(), messageSnapshot);
                break;
            case -3:
                this.bvw = messageSnapshot.UD();
                this.bvr = messageSnapshot.UA();
                this.buP = messageSnapshot.UA();
                amw.SA().a(this.bvm.Sq(), messageSnapshot);
                break;
            case -1:
                this.bvo = messageSnapshot.getThrowable();
                this.bvr = messageSnapshot.Uz();
                amw.SA().a(this.bvm.Sq(), messageSnapshot);
                break;
            case 1:
                this.bvr = messageSnapshot.Uz();
                this.buP = messageSnapshot.UA();
                this.bvl.f(messageSnapshot);
                break;
            case 2:
                this.buP = messageSnapshot.UA();
                this.bvu = messageSnapshot.RT();
                this.bvv = messageSnapshot.getEtag();
                String fileName = messageSnapshot.getFileName();
                if (fileName != null) {
                    if (RZ.RE() != null) {
                        apc.d(this, "already has mFilename[%s], but assign mFilename[%s] again", RZ.RE(), fileName);
                    }
                    this.bvm.dr(fileName);
                }
                this.bvp.bE(this.bvr);
                this.bvl.h(messageSnapshot);
                break;
            case 3:
                this.bvr = messageSnapshot.Uz();
                this.bvp.bG(messageSnapshot.Uz());
                this.bvl.i(messageSnapshot);
                break;
            case 5:
                this.bvr = messageSnapshot.Uz();
                this.bvo = messageSnapshot.getThrowable();
                this.bvs = messageSnapshot.RV();
                this.bvp.reset();
                this.bvl.k(messageSnapshot);
                break;
            case 6:
                this.bvl.g(messageSnapshot);
                break;
        }
    }

    @Override // def.amm.d
    public void onBegin() {
        if (ana.isValid()) {
            ana.SM().g(this.bvm.Sq().RZ());
        }
        if (apc.bBo) {
            apc.e(this, "filedownloader:lifecycle:start %s by %d ", toString(), Byte.valueOf(RN()));
        }
    }

    @Override // def.amm.d
    public void Sl() {
        if (ana.isValid() && RN() == 6) {
            ana.SM().h(this.bvm.Sq().RZ());
        }
    }

    @Override // def.amm.d
    public void Sm() {
        amm RZ = this.bvm.Sq().RZ();
        if (ana.isValid()) {
            ana.SM().i(RZ);
        }
        if (apc.bBo) {
            apc.e(this, "filedownloader:lifecycle:over %s by %d ", toString(), Byte.valueOf(RN()));
        }
        this.bvp.bF(this.bvr);
        if (this.bvm.Sr() != null) {
            ArrayList arrayList = (ArrayList) this.bvm.Sr().clone();
            int size = arrayList.size();
            for (int i = 0; i < size; i++) {
                ((amm.a) arrayList.get(i)).a(RZ);
            }
        }
        anh.Tc().To().e(this.bvm.Sq());
    }

    amq(a aVar, Object obj) {
        this.bvh = obj;
        this.bvm = aVar;
        amo amoVar = new DownloadSpeedMonitor();
        this.bvp = amoVar;
        this.bvq = amoVar;
        this.bvl = new FileDownloadMessenger(aVar.Sq(), this);
    }

    @Override // def.ann
    public void St() {
        boolean z;
        synchronized (this.bvh) {
            if (this.bvn != 0) {
                apc.d(this, "High concurrent cause, this task %d will not input to launch pool, because of the status isn't idle : %d", Integer.valueOf(getId()), Byte.valueOf(this.bvn));
                return;
            }
            this.bvn = (byte) 10;
            amm.b Sq = this.bvm.Sq();
            amm RZ = Sq.RZ();
            if (ana.isValid()) {
                ana.SM().f(RZ);
            }
            if (apc.bBo) {
                apc.e(this, "call start Url[%s], Path[%s] Listener[%s], Tag[%s]", RZ.getUrl(), RZ.getPath(), RZ.RF(), RZ.getTag());
            }
            try {
                prepare();
                z = true;
            } catch (Throwable th) {
                amw.SA().b(Sq);
                amw.SA().a(Sq, n(th));
                z = false;
            }
            if (z) {
                ang.SY().a(this);
            }
            if (apc.bBo) {
                apc.e(this, "the task[%d] has been into the launch pool.", Integer.valueOf(getId()));
            }
        }
    }

    @Override // def.ann
    public boolean pause() {
        if (com.liulishuo.filedownloader.model.b.iG(RN())) {
            if (apc.bBo) {
                apc.c(this, "High concurrent cause, Already is over, can't pause again, %d %d", Byte.valueOf(RN()), Integer.valueOf(this.bvm.Sq().RZ().getId()));
            }
            return false;
        }
        this.bvn = (byte) -2;
        amm.b Sq = this.bvm.Sq();
        amm RZ = Sq.RZ();
        ang.SY().b(this);
        if (apc.bBo) {
            apc.e(this, "the task[%d] has been expired from the launch pool.", Integer.valueOf(getId()));
        }
        if (!anh.Tc().Tk()) {
            if (apc.bBo) {
                apc.c(this, "request pause the task[%d] to the download service, but the download service isn't connected yet.", Integer.valueOf(RZ.getId()));
            }
        } else {
            and.SQ().hZ(RZ.getId());
        }
        amw.SA().b(Sq);
        amw.SA().a(Sq, com.liulishuo.filedownloader.message.d.j(RZ));
        anh.Tc().To().e(Sq);
        return true;
    }

    @Override // def.ann
    public byte RN() {
        return this.bvn;
    }

    @Override // def.ann
    public void reset() {
        this.bvo = null;
        this.bvv = null;
        this.bvu = false;
        this.bvs = 0;
        this.bvw = false;
        this.bvt = false;
        this.bvr = 0L;
        this.buP = 0L;
        this.bvp.reset();
        if (com.liulishuo.filedownloader.model.b.iG(this.bvn)) {
            this.bvl.SK();
            this.bvl = new FileDownloadMessenger(this.bvm.Sq(), this);
        } else {
            this.bvl.b(this.bvm.Sq(), this);
        }
        this.bvn = (byte) 0;
    }

    @Override // def.ani.a
    public void hO(int i) {
        this.bvq.hO(i);
    }

    @Override // def.ani.a
    public int RM() {
        return this.bvq.RM();
    }

    @Override // def.ann
    public long Su() {
        return this.bvr;
    }

    @Override // def.ann
    public long getTotalBytes() {
        return this.buP;
    }

    @Override // def.ann
    public Throwable RQ() {
        return this.bvo;
    }

    @Override // def.ann
    public int RV() {
        return this.bvs;
    }

    @Override // def.ann
    public boolean RR() {
        return this.bvw;
    }

    @Override // def.ann
    public boolean RT() {
        return this.bvu;
    }

    @Override // def.ann
    public String getEtag() {
        return this.bvv;
    }

    @Override // def.ann
    public boolean RX() {
        return this.bvt;
    }

    @Override // def.ann
    public void free() {
        if (apc.bBo) {
            apc.c(this, "free the task %d, when the status is %d", Integer.valueOf(getId()), Byte.valueOf(this.bvn));
        }
        this.bvn = (byte) 0;
    }

    private void prepare() throws IOException {
        File file;
        amm RZ = this.bvm.Sq().RZ();
        if (RZ.getPath() == null) {
            RZ.mo302do(apf.dN(RZ.getUrl()));
            if (apc.bBo) {
                apc.c(this, "save Path is null to %s", RZ.getPath());
            }
        }
        if (RZ.RD()) {
            file = new File(RZ.getPath());
        } else {
            String dW = apf.dW(RZ.getPath());
            if (dW == null) {
                throw new InvalidParameterException(apf.h("the provided mPath[%s] is invalid, can't find its directory", RZ.getPath()));
            }
            file = new File(dW);
        }
        if (!file.exists() && !file.mkdirs() && !file.exists()) {
            throw new IOException(apf.h("Create parent directory failed, please make sure you have permission to create file or directory on the path: %s", file.getAbsolutePath()));
        }
    }

    private int getId() {
        return this.bvm.Sq().RZ().getId();
    }

    @Override // def.ann.b
    public void start() {
        if (this.bvn != 10) {
            apc.d(this, "High concurrent cause, this task %d will not start, because the of status isn't toLaunchPool: %d", Integer.valueOf(getId()), Byte.valueOf(this.bvn));
            return;
        }
        amm.b Sq = this.bvm.Sq();
        amm RZ = Sq.RZ();
        anl To = anh.Tc().To();
        try {
            if (To.f(Sq)) {
                return;
            }
            synchronized (this.bvh) {
                if (this.bvn != 10) {
                    apc.d(this, "High concurrent cause, this task %d will not start, the status can't assign to toFileDownloadService, because the status isn't toLaunchPool: %d", Integer.valueOf(getId()), Byte.valueOf(this.bvn));
                    return;
                }
                this.bvn = (byte) 11;
                amw.SA().b(Sq);
                if (apb.a(RZ.getId(), RZ.getTargetFilePath(), RZ.RO(), true)) {
                    return;
                }
                boolean a2 = and.SQ().a(RZ.getUrl(), RZ.getPath(), RZ.RD(), RZ.RB(), RZ.RC(), RZ.RU(), RZ.RO(), this.bvm.Sp(), RZ.RY());
                if (this.bvn == -2) {
                    apc.d(this, "High concurrent cause, this task %d will be paused,because of the status is paused, so the pause action must be applied", Integer.valueOf(getId()));
                    if (a2) {
                        and.SQ().hZ(getId());
                        return;
                    }
                    return;
                }
                if (!a2) {
                    if (To.f(Sq)) {
                        return;
                    }
                    MessageSnapshot n = n(new RuntimeException("Occur Unknown Error, when request to start maybe some problem in binder, maybe the process was killed in unexpected."));
                    if (amw.SA().a(Sq)) {
                        To.e(Sq);
                        amw.SA().b(Sq);
                    }
                    amw.SA().a(Sq, n);
                    return;
                }
                To.e(Sq);
            }
        } catch (Throwable th) {
            th.printStackTrace();
            amw.SA().a(Sq, n(th));
        }
    }

    @Override // def.ann.b
    public boolean c(amx amxVar) {
        return this.bvm.Sq().RZ().RF() == amxVar;
    }
}
