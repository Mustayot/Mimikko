/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hb
 * 原始类名 : DumpTargetWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Process;
import android.text.TextUtils;
import def.LauncherDumpProto;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: DumpTargetWrapper.java */
/* loaded from: classes3.dex */
public class DumpTargetWrapper {
    hf.b acg;
    ArrayList<hb> ach;

    public hb() {
        this.ach = new ArrayList<>();
    }

    public hb(int i, int i2) {
        this();
        this.acg = O(i, i2);
    }

    public hb(com.android.launcher3.aa aaVar) {
        this();
        this.acg = i(aaVar);
    }

    public hf.b ra() {
        return this.acg;
    }

    public void a(hb hbVar) {
        this.ach.add(hbVar);
    }

    public List<hf.b> rb() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(this.acg);
        if (!this.ach.isEmpty()) {
            Iterator<hb> it = this.ach.iterator();
            while (it.hasNext()) {
                arrayList.addAll(it.next().rb());
            }
            arrayList.add(this.acg);
        }
        return arrayList;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public hf.b i(com.android.launcher3.aa aaVar) {
        hf.b bVar = new LauncherDumpProto.b();
        bVar.type = 1;
        int i = aaVar.ze;
        if (i == 4) {
            bVar.ze = 2;
        } else if (i != 6) {
            switch (i) {
                case 0:
                    bVar.ze = 1;
                    break;
                case 1:
                    bVar.ze = 0;
                    break;
            }
        } else {
            bVar.ze = 3;
        }
        return bVar;
    }

    public hf.b O(int i, int i2) {
        hf.b bVar = new LauncherDumpProto.b();
        bVar.type = 2;
        bVar.containerType = i;
        bVar.afl = i2;
        return bVar;
    }

    public static String a(hf.b bVar) {
        if (bVar == null) {
            return "";
        }
        switch (bVar.type) {
            case 1:
                return b(bVar);
            case 2:
                String a = hd.a(bVar.containerType, hf.a.class);
                if (bVar.containerType == 1) {
                    return a + " id=" + bVar.afl;
                }
                if (bVar.containerType != 3) {
                    return a;
                }
                return a + " grid(" + bVar.afm + "," + bVar.afn + ")";
            default:
                return "UNKNOWN TARGET TYPE";
        }
    }

    private static String b(hf.b bVar) {
        String a = hd.a(bVar.ze, hf.c.class);
        if (!TextUtils.isEmpty(bVar.packageName)) {
            a = a + ", package=" + bVar.packageName;
        }
        if (!TextUtils.isEmpty(bVar.afo)) {
            a = a + ", component=" + bVar.afo;
        }
        return a + ", grid(" + bVar.afm + "," + bVar.afn + "), span(" + bVar.spanX + "," + bVar.spanY + "), pageIdx=" + bVar.afl + " user=" + bVar.afq;
    }

    public hf.b j(com.android.launcher3.aa aaVar) {
        this.acg.afo = aaVar.iQ() == null ? "" : aaVar.iQ().flattenToString();
        this.acg.packageName = aaVar.iQ() == null ? "" : aaVar.iQ().getPackageName();
        if (aaVar instanceof com.android.launcher3.af) {
            com.android.launcher3.af afVar = (com.android.launcher3.af) aaVar;
            this.acg.afo = afVar.Cm.flattenToString();
            this.acg.packageName = afVar.Cm.getPackageName();
        }
        this.acg.afm = aaVar.tN;
        this.acg.afn = aaVar.tO;
        this.acg.spanX = aaVar.spanX;
        this.acg.spanY = aaVar.spanY;
        this.acg.afq = !aaVar.yl.equals(Process.myUserHandle()) ? 1 : 0;
        return this.acg;
    }
}
