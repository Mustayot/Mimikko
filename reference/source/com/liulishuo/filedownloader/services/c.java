package com.liulishuo.filedownloader.services;

import com.liulishuo.filedownloader.services.i;
import def.anu;
import def.anw;
import def.any;
import def.aoa;
import def.aox;
import def.apb;
import def.apc;
import def.apd;
import def.apf;

/* compiled from: DownloadMgrInitialParams.java */
/* loaded from: classes.dex */
public class c {
    private final a bAF;

    public c() {
        this.bAF = null;
    }

    public c(a aVar) {
        this.bAF = aVar;
    }

    public int TS() {
        if (this.bAF == null) {
            return Vg();
        }
        Integer num = this.bAF.bAH;
        if (num != null) {
            if (apc.bBo) {
                apc.c(this, "initial FileDownloader manager with the customize maxNetworkThreadCount: %d", num);
            }
            return apd.iT(num.intValue());
        }
        return Vg();
    }

    public any UY() {
        if (this.bAF == null || this.bAF.bAG == null) {
            return Vh();
        }
        any TF = this.bAF.bAG.TF();
        if (TF != null) {
            if (apc.bBo) {
                apc.c(this, "initial FileDownloader manager with the customize database: %s", TF);
            }
            return TF;
        }
        return Vh();
    }

    public apb.e UZ() {
        if (this.bAF == null) {
            return Vi();
        }
        apb.e eVar = this.bAF.bAI;
        if (eVar != null) {
            if (apc.bBo) {
                apc.c(this, "initial FileDownloader manager with the customize output stream: %s", eVar);
            }
            return eVar;
        }
        return Vi();
    }

    public apb.b Va() {
        if (this.bAF == null) {
            return Vj();
        }
        apb.b bVar = this.bAF.bAJ;
        if (bVar != null) {
            if (apc.bBo) {
                apc.c(this, "initial FileDownloader manager with the customize connection creator: %s", bVar);
            }
            return bVar;
        }
        return Vj();
    }

    public apb.a Vb() {
        if (this.bAF == null) {
            return Vk();
        }
        apb.a aVar = this.bAF.bAK;
        if (aVar != null) {
            if (apc.bBo) {
                apc.c(this, "initial FileDownloader manager with the customize connection count adapter: %s", aVar);
            }
            return aVar;
        }
        return Vk();
    }

    public apb.d Vc() {
        if (this.bAF == null) {
            return Vf();
        }
        apb.d dVar = this.bAF.bAL;
        if (dVar != null) {
            if (apc.bBo) {
                apc.c(this, "initial FileDownloader manager with the customize id generator: %s", dVar);
            }
            return dVar;
        }
        return Vf();
    }

    public i Vd() {
        if (this.bAF == null) {
            return Ve();
        }
        i iVar = this.bAF.bAM;
        if (iVar != null) {
            if (apc.bBo) {
                apc.c(this, "initial FileDownloader manager with the customize foreground service config: %s", iVar);
            }
            return iVar;
        }
        return Ve();
    }

    private i Ve() {
        return new i.a().cr(true).Vs();
    }

    private apb.d Vf() {
        return new b();
    }

    private int Vg() {
        return apd.Vw().bBB;
    }

    private any Vh() {
        return new aoa();
    }

    private apb.e Vi() {
        return new aox.a();
    }

    private apb.b Vj() {
        return new anw.b();
    }

    private apb.a Vk() {
        return new anu();
    }

    /* compiled from: DownloadMgrInitialParams.java */
    public static class a {
        apb.c bAG;
        Integer bAH;
        apb.e bAI;
        apb.b bAJ;
        apb.a bAK;
        apb.d bAL;
        i bAM;

        public void commit() {
        }

        public a a(apb.d dVar) {
            this.bAL = dVar;
            return this;
        }

        public a a(apb.a aVar) {
            this.bAK = aVar;
            return this;
        }

        public a a(apb.c cVar) {
            this.bAG = cVar;
            return this;
        }

        public a iO(int i) {
            if (i > 0) {
                this.bAH = Integer.valueOf(i);
            }
            return this;
        }

        public a a(apb.e eVar) {
            this.bAI = eVar;
            if (this.bAI == null || this.bAI.Vu() || apd.Vw().bBC) {
                return this;
            }
            throw new IllegalArgumentException("Since the provided FileDownloadOutputStream does not support the seek function, if FileDownloader pre-allocates file size at the beginning of the download, it will can not be resumed from the breakpoint. If you need to ensure that the resumption is available, please add and set the value of 'file.non-pre-allocation' field to 'true' in the 'filedownloader.properties' file which is in your application assets folder manually for resolving this problem.");
        }

        public a a(apb.b bVar) {
            this.bAJ = bVar;
            return this;
        }

        public a a(i iVar) {
            this.bAM = iVar;
            return this;
        }

        public String toString() {
            return apf.h("component: database[%s], maxNetworkCount[%s], outputStream[%s], connection[%s], connectionCountAdapter[%s]", this.bAG, this.bAH, this.bAI, this.bAJ, this.bAK);
        }
    }
}
