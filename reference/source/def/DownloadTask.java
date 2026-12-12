/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amp
 * 原始类名 : DownloadTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import android.util.SparseArray;
import com.liulishuo.filedownloader.model.FileDownloadHeader;
import def.BaseDownloadTask;
import def.DownloadTaskHunter;
import def.ITaskHunter;
import java.io.File;
import java.util.ArrayList;

/* compiled from: DownloadTask.java */
/* loaded from: classes3.dex */
public class DownloadTask implements BaseDownloadTask, amm.b, amq.a {
    public static final int buK = 10;
    private final ann buR;
    private final ann.a buS;
    private ArrayList<amm.a> buT;
    private String buU;
    private boolean buV;
    private FileDownloadHeader buW;
    private amx buX;
    private SparseArray<Object> buY;
    private int mId;
    private String mPath;
    private Object mTag;
    private final String mUrl;
    private int buZ = 0;
    private boolean bva = false;
    private boolean bvb = false;
    private int bvc = 100;
    private int bvd = 10;
    private boolean bve = false;
    volatile int bvf = 0;
    private boolean bvg = false;
    private final Object bvi = new Object();
    private volatile boolean bvj = false;
    private final Object bvh = new Object();

    @Override // def.amm.b
    public amm RZ() {
        return this;
    }

    @Override // def.amq.a
    public amm.b Sq() {
        return this;
    }

    amp(String str) {
        this.mUrl = str;
        amq amqVar = new DownloadTaskHunter(this, this.bvh);
        this.buR = amqVar;
        this.buS = amqVar;
    }

    @Override // def.amm
    public amm hI(int i) {
        this.buR.hO(i);
        return this;
    }

    @Override // def.amm
    /* renamed from: do */
    public amm mo302do(String str) {
        return e(str, false);
    }

    @Override // def.amm
    public amm e(String str, boolean z) {
        this.mPath = str;
        if (apc.bBo) {
            apc.c(this, "setPath %s", str);
        }
        this.buV = z;
        if (z) {
            this.buU = null;
        } else {
            this.buU = new File(str).getName();
        }
        return this;
    }

    @Override // def.amm
    public amm a(amx amxVar) {
        this.buX = amxVar;
        if (apc.bBo) {
            apc.c(this, "setListener %s", amxVar);
        }
        return this;
    }

    @Override // def.amm
    public amm hJ(int i) {
        this.bvc = i;
        return this;
    }

    @Override // def.amm
    public amm hK(int i) {
        this.bvd = i;
        return this;
    }

    @Override // def.amm
    public amm Ru() {
        return hJ(-1);
    }

    @Override // def.amm
    public amm ag(Object obj) {
        this.mTag = obj;
        if (apc.bBo) {
            apc.c(this, "setTag %s", obj);
        }
        return this;
    }

    @Override // def.amm
    public amm g(int i, Object obj) {
        if (this.buY == null) {
            this.buY = new SparseArray<>(2);
        }
        this.buY.put(i, obj);
        return this;
    }

    @Override // def.amm
    public amm cg(boolean z) {
        this.bve = z;
        return this;
    }

    @Override // def.amm
    public amm a(amm.a aVar) {
        b(aVar);
        return this;
    }

    @Override // def.amm
    public amm b(amm.a aVar) {
        if (this.buT == null) {
            this.buT = new ArrayList<>();
        }
        if (!this.buT.contains(aVar)) {
            this.buT.add(aVar);
        }
        return this;
    }

    @Override // def.amm
    public boolean c(amm.a aVar) {
        return this.buT != null && this.buT.remove(aVar);
    }

    @Override // def.amm
    public amm hL(int i) {
        this.buZ = i;
        return this;
    }

    @Override // def.amm
    public amm H(String str, String str2) {
        So();
        this.buW.add(str, str2);
        return this;
    }

    @Override // def.amm
    public amm dp(String str) {
        So();
        this.buW.ci(str);
        return this;
    }

    @Override // def.amm
    public amm dq(String str) {
        if (this.buW == null) {
            synchronized (this.bvi) {
                if (this.buW == null) {
                    return this;
                }
            }
        }
        this.buW.dD(str);
        return this;
    }

    @Override // def.amm
    public amm ch(boolean z) {
        this.bva = z;
        return this;
    }

    @Override // def.amm
    public amm ci(boolean z) {
        this.bvb = z;
        return this;
    }

    @Override // def.amm
    public int Rv() {
        return Rw().Sk();
    }

    @Override // def.amm
    public amm.c Rw() {
        return new R();
    }

    @Override // def.amm
    public boolean Rx() {
        if (isRunning()) {
            apc.d(this, "This task[%d] is running, if you want start the same task, please create a new one by FileDownloader#create", Integer.valueOf(getId()));
            return false;
        }
        this.bvf = 0;
        this.bvg = false;
        this.bvj = false;
        this.buR.reset();
        return true;
    }

    @Override // def.amm
    public boolean Ry() {
        return this.buR.RN() != 0;
    }

    @Override // def.amm
    public boolean isRunning() {
        if (anh.Tc().To().d(this)) {
            return true;
        }
        return com.liulishuo.filedownloader.model.b.iH(RN());
    }

    @Override // def.amm
    public boolean Rz() {
        return this.bvf != 0;
    }

    @Override // def.amm
    public int start() {
        if (this.bvg) {
            throw new IllegalStateException("If you start the task manually, it means this task doesn't belong to a queue, so you must not invoke BaseDownloadTask#ready() or InQueueTask#enqueue() before you start() this method. For detail: If this task doesn't belong to a queue, what is just an isolated task, you just need to invoke BaseDownloadTask#start() to start this task, that's all. In other words, If this task doesn't belong to a queue, you must not invoke BaseDownloadTask#ready() method or InQueueTask#enqueue() method before invoke BaseDownloadTask#start(), If you do that and if there is the same listener object to start a queue in another thread, this task may be assembled by the queue, in that case, when you invoke BaseDownloadTask#start() manually to start this task or this task is started by the queue, there is an exception buried in there, because this task object is started two times without declare BaseDownloadTask#reuse() : 1. you invoke BaseDownloadTask#start() manually;  2. the queue start this task automatically.");
        }
        return Sn();
    }

    private int Sn() {
        if (Ry()) {
            if (isRunning()) {
                throw new IllegalStateException(apf.h("This task is running %d, if you want to start the same task, please create a new one by FileDownloader.create", Integer.valueOf(getId())));
            }
            throw new IllegalStateException("This task is dirty to restart, If you want to reuse this task, please invoke #reuse method manually and retry to restart again." + this.buR.toString());
        }
        if (!Rz()) {
            Sd();
        }
        this.buR.St();
        return getId();
    }

    @Override // def.amm
    public boolean pause() {
        boolean pause;
        synchronized (this.bvh) {
            pause = this.buR.pause();
        }
        return pause;
    }

    @Override // def.amm
    public boolean cancel() {
        return pause();
    }

    @Override // def.amm
    public int getId() {
        if (this.mId != 0) {
            return this.mId;
        }
        if (TextUtils.isEmpty(this.mPath) || TextUtils.isEmpty(this.mUrl)) {
            return 0;
        }
        int b = apf.b(this.mUrl, this.mPath, this.buV);
        this.mId = b;
        return b;
    }

    @Override // def.amm
    public int RA() {
        return getId();
    }

    @Override // def.amm
    public String getUrl() {
        return this.mUrl;
    }

    @Override // def.amm
    public int RB() {
        return this.bvc;
    }

    @Override // def.amm
    public int RC() {
        return this.bvd;
    }

    @Override // def.amm
    public String getPath() {
        return this.mPath;
    }

    @Override // def.amm
    public boolean RD() {
        return this.buV;
    }

    @Override // def.amm
    public String RE() {
        return this.buU;
    }

    @Override // def.amm
    public String getTargetFilePath() {
        return apf.a(getPath(), RD(), RE());
    }

    @Override // def.amm
    public amx RF() {
        return this.buX;
    }

    @Override // def.amm
    public int RG() {
        return RH();
    }

    @Override // def.amm
    public int RH() {
        if (this.buR.Su() > 2147483647L) {
            return Integer.MAX_VALUE;
        }
        return (int) this.buR.Su();
    }

    @Override // def.amm
    public long RI() {
        return this.buR.Su();
    }

    @Override // def.amm
    public int RJ() {
        return RK();
    }

    @Override // def.amm
    public int RK() {
        if (this.buR.getTotalBytes() > 2147483647L) {
            return Integer.MAX_VALUE;
        }
        return (int) this.buR.getTotalBytes();
    }

    @Override // def.amm
    public long RL() {
        return this.buR.getTotalBytes();
    }

    @Override // def.amm
    public int RM() {
        return this.buR.RM();
    }

    @Override // def.amm
    public byte RN() {
        return this.buR.RN();
    }

    @Override // def.amm
    public boolean RO() {
        return this.bve;
    }

    @Override // def.amm
    public Throwable RP() {
        return RQ();
    }

    @Override // def.amm
    public Throwable RQ() {
        return this.buR.RQ();
    }

    @Override // def.amm
    public boolean RR() {
        return this.buR.RR();
    }

    @Override // def.amm
    public Object getTag() {
        return this.mTag;
    }

    @Override // def.amm
    public Object getTag(int i) {
        if (this.buY == null) {
            return null;
        }
        return this.buY.get(i);
    }

    @Override // def.amm
    public boolean RS() {
        return RT();
    }

    @Override // def.amm
    public boolean RT() {
        return this.buR.RT();
    }

    @Override // def.amm
    public String getEtag() {
        return this.buR.getEtag();
    }

    @Override // def.amm
    public int RU() {
        return this.buZ;
    }

    @Override // def.amm
    public int RV() {
        return this.buR.RV();
    }

    @Override // def.amm
    public boolean RW() {
        return this.bva;
    }

    @Override // def.amm
    public boolean RX() {
        return this.buR.RX();
    }

    @Override // def.amm
    public boolean RY() {
        return this.bvb;
    }

    private void So() {
        if (this.buW == null) {
            synchronized (this.bvi) {
                if (this.buW == null) {
                    this.buW = new FileDownloadHeader();
                }
            }
        }
    }

    @Override // def.amq.a
    public FileDownloadHeader Sp() {
        return this.buW;
    }

    @Override // def.amm.b
    public void Sf() {
        this.bvj = true;
    }

    @Override // def.amm.b
    public void free() {
        this.buR.free();
        if (amw.SA().a(this)) {
            this.bvj = false;
        }
    }

    @Override // def.amm.b
    public void Sg() {
        Sn();
    }

    @Override // def.amm.b
    public void Sh() {
        Sn();
    }

    @Override // def.amm.b
    public Object Si() {
        return this.bvh;
    }

    @Override // def.amm.b
    public boolean Sj() {
        return this.buT != null && this.buT.size() > 0;
    }

    @Override // def.amm.b
    public boolean Se() {
        return this.bvj;
    }

    @Override // def.amq.a
    public void dr(String str) {
        this.buU = str;
    }

    @Override // def.amq.a
    public ArrayList<amm.a> Sr() {
        return this.buT;
    }

    @Override // def.amm.b
    public ann.a Sa() {
        return this.buS;
    }

    @Override // def.amm.b
    public boolean hM(int i) {
        return getId() == i;
    }

    @Override // def.amm.b
    public boolean b(amx amxVar) {
        return RF() == amxVar;
    }

    @Override // def.amm.b
    public boolean Sb() {
        return com.liulishuo.filedownloader.model.b.iG(RN());
    }

    @Override // def.amm.b
    public int Sc() {
        return this.bvf;
    }

    @Override // def.amm.b
    public void hN(int i) {
        this.bvf = i;
    }

    @Override // def.amm.b
    public void Sd() {
        int hashCode;
        if (RF() != null) {
            hashCode = RF().hashCode();
        } else {
            hashCode = hashCode();
        }
        this.bvf = hashCode;
    }

    public String toString() {
        return apf.h("%d@%s", Integer.valueOf(getId()), super.toString());
    }

    /* compiled from: DownloadTask.java */
    private static final class R implements BaseDownloadTask.c {
        private final amp bvk;

        private a(amp ampVar) {
            this.bvk = ampVar;
            this.bvk.bvg = true;
        }

        @Override // def.amm.c
        public int Sk() {
            int id = this.bvk.getId();
            if (apc.bBo) {
                apc.c(this, "add the task[%d] to the queue", Integer.valueOf(id));
            }
            amw.SA().c(this.bvk);
            return id;
        }
    }
}
