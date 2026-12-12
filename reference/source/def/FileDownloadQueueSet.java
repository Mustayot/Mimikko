/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.anb
 * 原始类名 : FileDownloadQueueSet
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/anb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.BaseDownloadTask;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: FileDownloadQueueSet.java */
/* loaded from: classes3.dex */
public class FileDownloadQueueSet {
    private amx bwb;
    private boolean bwc;
    private List<amm.a> bwd;
    private Integer bwe;
    private Boolean bwf;
    private Boolean bwg;
    private Boolean bwh;
    private Integer bwi;
    private Integer bwj;
    private String bwk;
    private amm[] bwl;
    private Object tag;

    public anb(amx amxVar) {
        if (amxVar == null) {
            throw new IllegalArgumentException("create FileDownloadQueueSet must with valid target!");
        }
        this.bwb = amxVar;
    }

    public anb a(amm... ammVarArr) {
        this.bwc = false;
        this.bwl = ammVarArr;
        return this;
    }

    public anb W(List<amm> list) {
        this.bwc = false;
        this.bwl = new BaseDownloadTask[list.size()];
        list.toArray(this.bwl);
        return this;
    }

    public anb b(amm... ammVarArr) {
        this.bwc = true;
        this.bwl = ammVarArr;
        return this;
    }

    public anb X(List<amm> list) {
        this.bwc = true;
        this.bwl = new BaseDownloadTask[list.size()];
        list.toArray(this.bwl);
        return this;
    }

    public void SN() {
        for (amm ammVar : this.bwl) {
            ammVar.Rx();
        }
        start();
    }

    public void start() {
        for (amm ammVar : this.bwl) {
            ammVar.a(this.bwb);
            if (this.bwe != null) {
                ammVar.hL(this.bwe.intValue());
            }
            if (this.bwf != null) {
                ammVar.ch(this.bwf.booleanValue());
            }
            if (this.bwg != null) {
                ammVar.cg(this.bwg.booleanValue());
            }
            if (this.bwi != null) {
                ammVar.hJ(this.bwi.intValue());
            }
            if (this.bwj != null) {
                ammVar.hK(this.bwj.intValue());
            }
            if (this.tag != null) {
                ammVar.ag(this.tag);
            }
            if (this.bwd != null) {
                Iterator<amm.a> it = this.bwd.iterator();
                while (it.hasNext()) {
                    ammVar.b(it.next());
                }
            }
            if (this.bwk != null) {
                ammVar.e(this.bwk, true);
            }
            if (this.bwh != null) {
                ammVar.ci(this.bwh.booleanValue());
            }
            ammVar.Rw().Sk();
        }
        anh.Tc().a(this.bwb, this.bwc);
    }

    public anb ds(String str) {
        this.bwk = str;
        return this;
    }

    public anb hW(int i) {
        this.bwe = Integer.valueOf(i);
        return this;
    }

    public anb cj(boolean z) {
        this.bwf = Boolean.valueOf(z);
        return this;
    }

    public anb ck(boolean z) {
        this.bwg = Boolean.valueOf(z);
        return this;
    }

    public anb hX(int i) {
        this.bwi = Integer.valueOf(i);
        return this;
    }

    public anb hY(int i) {
        this.bwj = Integer.valueOf(i);
        return this;
    }

    public anb SO() {
        hX(-1);
        return this;
    }

    public anb SP() {
        return hX(0);
    }

    public anb ah(Object obj) {
        this.tag = obj;
        return this;
    }

    public anb d(amm.a aVar) {
        if (this.bwd == null) {
            this.bwd = new ArrayList();
        }
        this.bwd.add(aVar);
        return this;
    }

    public anb cl(boolean z) {
        this.bwh = Boolean.valueOf(z);
        return this;
    }
}
