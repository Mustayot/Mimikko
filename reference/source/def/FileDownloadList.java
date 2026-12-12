/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amw
 * 原始类名 : FileDownloadList
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.liulishuo.filedownloader.message.MessageSnapshot;
import def.BaseDownloadTask;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: FileDownloadList.java */
/* loaded from: classes3.dex */
public class FileDownloadList {
    private final ArrayList<amm.b> bvH;

    /* compiled from: FileDownloadList.java */
    private static final class R {
        private static final amw bvI = new FileDownloadList();

        private a() {
        }
    }

    public static amw SA() {
        return a.bvI;
    }

    private amw() {
        this.bvH = new ArrayList<>();
    }

    boolean isEmpty() {
        return this.bvH.isEmpty();
    }

    int size() {
        return this.bvH.size();
    }

    int hR(int i) {
        int i2;
        synchronized (this.bvH) {
            Iterator<amm.b> it = this.bvH.iterator();
            i2 = 0;
            while (it.hasNext()) {
                if (it.next().hM(i)) {
                    i2++;
                }
            }
        }
        return i2;
    }

    public amm.b hS(int i) {
        synchronized (this.bvH) {
            Iterator<amm.b> it = this.bvH.iterator();
            while (it.hasNext()) {
                amm.b next = it.next();
                if (next.hM(i)) {
                    return next;
                }
            }
            return null;
        }
    }

    List<amm.b> hT(int i) {
        byte RN;
        ArrayList arrayList = new ArrayList();
        synchronized (this.bvH) {
            Iterator<amm.b> it = this.bvH.iterator();
            while (it.hasNext()) {
                amm.b next = it.next();
                if (next.hM(i) && !next.Sb() && (RN = next.RZ().RN()) != 0 && RN != 10) {
                    arrayList.add(next);
                }
            }
        }
        return arrayList;
    }

    List<amm.b> hU(int i) {
        ArrayList arrayList = new ArrayList();
        synchronized (this.bvH) {
            Iterator<amm.b> it = this.bvH.iterator();
            while (it.hasNext()) {
                amm.b next = it.next();
                if (next.hM(i) && !next.Sb()) {
                    arrayList.add(next);
                }
            }
        }
        return arrayList;
    }

    boolean a(amm.b bVar) {
        return this.bvH.isEmpty() || !this.bvH.contains(bVar);
    }

    List<amm.b> d(amx amxVar) {
        ArrayList arrayList = new ArrayList();
        synchronized (this.bvH) {
            Iterator<amm.b> it = this.bvH.iterator();
            while (it.hasNext()) {
                amm.b next = it.next();
                if (next.b(amxVar)) {
                    arrayList.add(next);
                }
            }
        }
        return arrayList;
    }

    List<amm.b> a(int i, amx amxVar) {
        ArrayList arrayList = new ArrayList();
        synchronized (this.bvH) {
            Iterator<amm.b> it = this.bvH.iterator();
            while (it.hasNext()) {
                amm.b next = it.next();
                if (next.RZ().RF() == amxVar && !next.RZ().Rz()) {
                    next.hN(i);
                    arrayList.add(next);
                }
            }
        }
        return arrayList;
    }

    amm.b[] SB() {
        amm.b[] bVarArr;
        synchronized (this.bvH) {
            bVarArr = (amm.b[]) this.bvH.toArray(new BaseDownloadTask.b[this.bvH.size()]);
        }
        return bVarArr;
    }

    void V(List<amm.b> list) {
        synchronized (this.bvH) {
            Iterator<amm.b> it = this.bvH.iterator();
            while (it.hasNext()) {
                amm.b next = it.next();
                if (!list.contains(next)) {
                    list.add(next);
                }
            }
            this.bvH.clear();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public boolean a(amm.b bVar, MessageSnapshot messageSnapshot) {
        boolean remove;
        byte RN = messageSnapshot.RN();
        synchronized (this.bvH) {
            remove = this.bvH.remove(bVar);
            if (remove && this.bvH.size() == 0 && and.SQ().SU()) {
                anh.Tc().stopForeground(true);
            }
        }
        if (apc.bBo && this.bvH.size() == 0) {
            apc.e(this, "remove %s left %d %d", bVar, Byte.valueOf(RN), Integer.valueOf(this.bvH.size()));
        }
        if (remove) {
            anj Ss = bVar.Sa().Ss();
            switch (RN) {
                case -4:
                    Ss.l(messageSnapshot);
                    break;
                case -3:
                    Ss.j(com.liulishuo.filedownloader.message.d.t(messageSnapshot));
                    break;
                case -2:
                    Ss.n(messageSnapshot);
                    break;
                case -1:
                    Ss.m(messageSnapshot);
                    break;
            }
        } else {
            apc.a(this, "remove error, not exist: %s %d", bVar, Byte.valueOf(RN));
        }
        return remove;
    }

    void b(amm.b bVar) {
        if (!bVar.RZ().Rz()) {
            bVar.Sd();
        }
        if (bVar.Sa().Ss().SG()) {
            c(bVar);
        }
    }

    void c(amm.b bVar) {
        if (bVar.Se()) {
            return;
        }
        synchronized (this.bvH) {
            if (this.bvH.contains(bVar)) {
                apc.d(this, "already has %s", bVar);
            } else {
                bVar.Sf();
                this.bvH.add(bVar);
                if (apc.bBo) {
                    apc.e(this, "add list in all %s %d %d", bVar, Byte.valueOf(bVar.RZ().RN()), Integer.valueOf(this.bvH.size()));
                }
            }
        }
    }
}
