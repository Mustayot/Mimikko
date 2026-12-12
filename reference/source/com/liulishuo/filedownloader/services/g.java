package com.liulishuo.filedownloader.services;

import android.text.TextUtils;
import com.liulishuo.filedownloader.model.FileDownloadHeader;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.ano;
import def.anr;
import def.any;
import def.aof;
import def.aog;
import def.apb;
import def.apc;
import def.apf;
import java.util.Iterator;
import java.util.List;

/* compiled from: FileDownloadManager.java */
/* loaded from: classes.dex */
class g implements ano {
    private final any bAS;
    private final h bAT;

    g() {
        aof TO = aof.TO();
        this.bAS = TO.TQ();
        this.bAT = new h(TO.TS());
    }

    public synchronized void b(String str, String str2, boolean z, int i, int i2, int i3, boolean z2, FileDownloadHeader fileDownloadHeader, boolean z3) {
        FileDownloadModel fileDownloadModel;
        List<com.liulishuo.filedownloader.model.a> list;
        String a;
        String dQ;
        boolean z4 = true;
        if (apc.bBo) {
            apc.c(this, "request start the task with url(%s) path(%s) isDirectory(%B)", str, str2, Boolean.valueOf(z));
        }
        anr.Tu();
        int b = apf.b(str, str2, z);
        FileDownloadModel ip = this.bAS.ip(b);
        if (z || ip != null) {
            fileDownloadModel = ip;
            list = null;
        } else {
            int b2 = apf.b(str, apf.dW(str2), true);
            FileDownloadModel ip2 = this.bAS.ip(b2);
            if (ip2 == null || !str2.equals(ip2.getTargetFilePath())) {
                list = null;
            } else {
                if (apc.bBo) {
                    apc.c(this, "task[%d] find model by dirCaseId[%d]", Integer.valueOf(b), Integer.valueOf(b2));
                }
                list = this.bAS.iq(b2);
            }
            fileDownloadModel = ip2;
        }
        if (apb.a(b, fileDownloadModel, (ano) this, true)) {
            if (apc.bBo) {
                apc.c(this, "has already started download %d", Integer.valueOf(b));
            }
            return;
        }
        if (fileDownloadModel != null) {
            a = fileDownloadModel.getTargetFilePath();
        } else {
            a = apf.a(str2, z, (String) null);
        }
        String str3 = a;
        if (apb.a(b, str3, z2, true)) {
            if (apc.bBo) {
                apc.c(this, "has already completed downloading %d", Integer.valueOf(b));
            }
            return;
        }
        long UK = fileDownloadModel != null ? fileDownloadModel.UK() : 0L;
        if (fileDownloadModel != null) {
            dQ = fileDownloadModel.Ug();
        } else {
            dQ = apf.dQ(str3);
        }
        if (apb.a(b, UK, dQ, str3, this)) {
            if (apc.bBo) {
                apc.c(this, "there is an another task with the same target-file-path %d %s", Integer.valueOf(b), str3);
            }
            if (fileDownloadModel != null) {
                this.bAS.remove(b);
                this.bAS.ir(b);
            }
            return;
        }
        if (fileDownloadModel != null && (fileDownloadModel.RN() == -2 || fileDownloadModel.RN() == -1 || fileDownloadModel.RN() == 1 || fileDownloadModel.RN() == 6 || fileDownloadModel.RN() == 2)) {
            if (fileDownloadModel.getId() != b) {
                this.bAS.remove(fileDownloadModel.getId());
                this.bAS.ir(fileDownloadModel.getId());
                fileDownloadModel.setId(b);
                fileDownloadModel.f(str2, z);
                if (list != null) {
                    for (com.liulishuo.filedownloader.model.a aVar : list) {
                        aVar.setId(b);
                        this.bAS.a(aVar);
                    }
                }
            } else if (TextUtils.equals(str, fileDownloadModel.getUrl())) {
                z4 = false;
            } else {
                fileDownloadModel.setUrl(str);
            }
        } else {
            if (fileDownloadModel == null) {
                fileDownloadModel = new FileDownloadModel();
            }
            fileDownloadModel.setUrl(str);
            fileDownloadModel.f(str2, z);
            fileDownloadModel.setId(b);
            fileDownloadModel.bP(0L);
            fileDownloadModel.bR(0L);
            fileDownloadModel.n((byte) 1);
            fileDownloadModel.iE(1);
        }
        if (z4) {
            this.bAS.c(fileDownloadModel);
        }
        this.bAT.a(new aog.a().f(fileDownloadModel).b(fileDownloadHeader).a(this).h(Integer.valueOf(i2)).i(Integer.valueOf(i)).d(Boolean.valueOf(z2)).e(Boolean.valueOf(z3)).j(Integer.valueOf(i3)).Uh());
    }

    public boolean I(String str, String str2) {
        return iP(apf.M(str, str2));
    }

    public boolean iP(int i) {
        return a(this.bAS.ip(i));
    }

    public boolean hZ(int i) {
        if (apc.bBo) {
            apc.c(this, "request pause the task %d", Integer.valueOf(i));
        }
        FileDownloadModel ip = this.bAS.ip(i);
        if (ip == null) {
            return false;
        }
        ip.n((byte) -2);
        this.bAT.cancel(i);
        return true;
    }

    public void Tg() {
        List<Integer> Vn = this.bAT.Vn();
        if (apc.bBo) {
            apc.c(this, "pause all tasks %d", Integer.valueOf(Vn.size()));
        }
        Iterator<Integer> it = Vn.iterator();
        while (it.hasNext()) {
            hZ(it.next().intValue());
        }
    }

    public long hP(int i) {
        FileDownloadModel ip = this.bAS.ip(i);
        if (ip == null) {
            return 0L;
        }
        int UM = ip.UM();
        if (UM <= 1) {
            return ip.UK();
        }
        List<com.liulishuo.filedownloader.model.a> iq = this.bAS.iq(i);
        if (iq == null || iq.size() != UM) {
            return 0L;
        }
        return com.liulishuo.filedownloader.model.a.ac(iq);
    }

    public long hQ(int i) {
        FileDownloadModel ip = this.bAS.ip(i);
        if (ip == null) {
            return 0L;
        }
        return ip.getTotal();
    }

    public byte ib(int i) {
        FileDownloadModel ip = this.bAS.ip(i);
        if (ip == null) {
            return (byte) 0;
        }
        return ip.RN();
    }

    public boolean isIdle() {
        return this.bAT.Vm() <= 0;
    }

    public synchronized boolean ic(int i) {
        return this.bAT.ic(i);
    }

    @Override // def.ano
    public boolean a(FileDownloadModel fileDownloadModel) {
        if (fileDownloadModel == null) {
            return false;
        }
        boolean iQ = this.bAT.iQ(fileDownloadModel.getId());
        if (com.liulishuo.filedownloader.model.b.iG(fileDownloadModel.RN())) {
            if (!iQ) {
                return false;
            }
        } else if (!iQ) {
            apc.a(this, "%d status is[%s](not finish) & but not in the pool", Integer.valueOf(fileDownloadModel.getId()), Byte.valueOf(fileDownloadModel.RN()));
            return false;
        }
        return true;
    }

    @Override // def.ano
    public int n(String str, int i) {
        return this.bAT.n(str, i);
    }

    public boolean id(int i) {
        if (i == 0) {
            apc.d(this, "The task[%d] id is invalid, can't clear it.", Integer.valueOf(i));
            return false;
        }
        if (iP(i)) {
            apc.d(this, "The task[%d] is downloading, can't clear it.", Integer.valueOf(i));
            return false;
        }
        this.bAS.remove(i);
        this.bAS.ir(i);
        return true;
    }

    public void ST() {
        this.bAS.clear();
    }
}
