/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.anp
 * 原始类名 : LostServiceConnectedHandler
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/anp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.liulishuo.filedownloader.event.DownloadServiceConnectChangedEvent;
import def.BaseDownloadTask;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: LostServiceConnectedHandler.java */
/* loaded from: classes3.dex */
public class LostServiceConnectedHandler extends FileDownloadConnectListener implements ILostServiceConnectedHandler {
    private final ArrayList<amm.b> bwD = new ArrayList<>();

    @Override // def.amr
    public void Sv() {
        anm Tn = anh.Tc().Tn();
        if (apc.bBo) {
            apc.c(this, "The downloader service is connected.", new Object[0]);
        }
        synchronized (this.bwD) {
            List<amm.b> list = (List) this.bwD.clone();
            this.bwD.clear();
            ArrayList arrayList = new ArrayList(Tn.Tr());
            for (amm.b bVar : list) {
                int Sc = bVar.Sc();
                if (Tn.ii(Sc)) {
                    bVar.RZ().Rw().Sk();
                    if (!arrayList.contains(Integer.valueOf(Sc))) {
                        arrayList.add(Integer.valueOf(Sc));
                    }
                } else {
                    bVar.Sh();
                }
            }
            Tn.Z(arrayList);
        }
    }

    @Override // def.amr
    public void Sw() {
        if (Sx() == DownloadServiceConnectChangedEvent.ConnectStatus.lost) {
            anm Tn = anh.Tc().Tn();
            if (apc.bBo) {
                apc.c(this, "lost the connection to the file download service, and current active task size is %d", Integer.valueOf(amw.SA().size()));
            }
            if (amw.SA().size() > 0) {
                synchronized (this.bwD) {
                    amw.SA().V(this.bwD);
                    Iterator<amm.b> it = this.bwD.iterator();
                    while (it.hasNext()) {
                        it.next().free();
                    }
                    Tn.Tq();
                }
                try {
                    anh.Tc().Th();
                    return;
                } catch (IllegalStateException unused) {
                    apc.d(this, "restart service failed, you may need to restart downloading manually when the app comes back to foreground", new Object[0]);
                    return;
                }
            }
            return;
        }
        if (amw.SA().size() > 0) {
            apc.d(this, "file download service has be unbound but the size of active tasks are not empty %d ", Integer.valueOf(amw.SA().size()));
        }
    }

    @Override // def.anl
    public boolean d(amm.b bVar) {
        return !this.bwD.isEmpty() && this.bwD.contains(bVar);
    }

    @Override // def.anl
    public void e(amm.b bVar) {
        if (this.bwD.isEmpty()) {
            return;
        }
        synchronized (this.bwD) {
            this.bwD.remove(bVar);
        }
    }

    @Override // def.anl
    public boolean f(amm.b bVar) {
        if (!anh.Tc().Tk()) {
            synchronized (this.bwD) {
                if (!anh.Tc().Tk()) {
                    if (apc.bBo) {
                        apc.c(this, "Waiting for connecting with the downloader service... %d", Integer.valueOf(bVar.RZ().getId()));
                    }
                    and.SQ().bB(apb.getAppContext());
                    if (!this.bwD.contains(bVar)) {
                        bVar.free();
                        this.bwD.add(bVar);
                    }
                    return true;
                }
            }
        }
        e(bVar);
        return false;
    }
}
