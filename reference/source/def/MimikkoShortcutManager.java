/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayr
 * 原始类名 : MimikkoShortcutManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import com.android.launcher3.CellLayout;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.ba;
import com.android.launcher3.folder.FolderIcon;
import java.util.Iterator;
import java.util.List;

/* compiled from: MimikkoShortcutManager.java */
/* loaded from: classes3.dex */
public class MimikkoShortcutManager {
    private static final String TAG = ayr.class.getCanonicalName();
    private static ayr cqL = new MimikkoShortcutManager();
    private com.mimikko.mimikkoui.launcher3.customization.workspace.a cqM;

    private ayr() {
    }

    public static ayr alr() {
        return cqL;
    }

    public void a(com.mimikko.mimikkoui.launcher3.customization.workspace.a aVar) {
        this.cqM = aVar;
    }

    public void aE(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list) {
        if (list == null || list.size() == 0) {
            throw new IllegalArgumentException("appInfoList is null or size is zero.");
        }
        aF(bag.aP(list));
    }

    public void h(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list, String str) {
        if (list == null || list.size() == 0) {
            throw new IllegalArgumentException("appInfoList is null or size is zero.");
        }
        i(bag.aP(list), str);
    }

    public void aF(List<com.android.launcher3.e> list) {
        if (list == null || list.size() == 0) {
            throw new IllegalArgumentException("appInfoList is null or size is zero.");
        }
        CellLayout lQ = this.cqM.lQ(this.cqM.getCurrentPage());
        if (lQ == null || !lQ.hx()) {
            throw new IllegalStateException("current page is null or is not workspace");
        }
        Iterator<com.android.launcher3.e> it = list.iterator();
        while (it.hasNext()) {
            a(it.next(), lQ);
        }
    }

    public void i(List<com.android.launcher3.e> list, String str) {
        if (list == null || list.size() == 0) {
            throw new IllegalArgumentException("appInfoList is null or size is zero.");
        }
        CellLayout lQ = this.cqM.lQ(this.cqM.getCurrentPage());
        if (lQ == null || !lQ.hx()) {
            throw new IllegalStateException("current page is null or is not workspace");
        }
        if (!lQ.a((int[]) null, 1, 1)) {
            Log.i(TAG, "there is no free space to add.");
        } else {
            a(j(list, str), lQ);
        }
    }

    public int als() {
        return bu(1, 1);
    }

    public int alt() {
        return bu(1, 1);
    }

    public int bu(int i, int i2) {
        if (i <= 0 || i2 <= 0) {
            throw new IllegalArgumentException("spanX and spanY must be more than zero.");
        }
        CellLayout lQ = this.cqM.lQ(this.cqM.getNextPage());
        if (lQ == null || !lQ.hx()) {
            throw new IllegalStateException("current page is null or is not workspace currentLayout=" + lQ + ", getNextPage=" + this.cqM.getNextPage());
        }
        return lQ.k(i, i2);
    }

    public void aG(List<com.android.launcher3.e> list) {
        if (list == null || list.size() == 0) {
            throw new IllegalArgumentException("appInfoList is null or size is zero.");
        }
        Iterator<com.android.launcher3.e> it = list.iterator();
        while (it.hasNext()) {
            d(it.next());
        }
    }

    public void aH(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list) {
        aG(bag.aP(list));
    }

    private void a(com.android.launcher3.aa aaVar, CellLayout cellLayout) {
        if (cellLayout == null || !cellLayout.hx() || aaVar == null) {
            throw new IllegalStateException("current page is null or is not workspace or appInfo is null.");
        }
        int[] iArr = new int[2];
        if (cellLayout.a(iArr, aaVar.spanX, aaVar.spanY)) {
            a(aaVar, cellLayout, iArr);
        } else {
            Log.i(TAG, "there is no free space to add.");
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(12:0|1|(7:3|8|(1:10)|11|12|13|14)|18|(1:22)|23|8|(0)|11|12|13|14) */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x0093, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x0094, code lost:
    
        r0.printStackTrace();
        def.bht.ad(r17.cqM.getLauncher().getApplication(), r17.cqM.getLauncher().getResources().getString(com.android.launcher3.ba.q.batch_create_shortcut_empty_screen_id));
     */
    /* JADX WARN: Removed duplicated region for block: B:10:0x0079  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(com.android.launcher3.aa aaVar, CellLayout cellLayout, int[] iArr) {
        View a;
        com.android.launcher3.aa aaVar2 = aaVar;
        long c = this.cqM.c(cellLayout);
        int i = aaVar2.ze;
        if (i != 6) {
            switch (i) {
                case 0:
                case 1:
                    break;
                case 2:
                    a = FolderIcon.a(ba.m.folder_icon, this.cqM.getLauncher(), cellLayout, (com.android.launcher3.q) aaVar2);
                    break;
                default:
                    throw new IllegalStateException("Unknown item type: " + aaVar2.ze);
            }
            this.cqM.getLauncher().jz().b(aaVar2, -100L, c, iArr[0], iArr[1]);
            if (2 == aaVar2.ze) {
                a((com.android.launcher3.q) aaVar2, c);
            }
            this.cqM.a(a, -100L, c, iArr[0], iArr[1], aaVar2.spanX, aaVar2.spanY);
            cellLayout.getShortcutsAndWidgets().A(a);
        }
        if (aaVar2.tH == -1 && (aaVar2 instanceof com.android.launcher3.e)) {
            aaVar2 = ((com.android.launcher3.e) aaVar2).gI();
        }
        a = this.cqM.getLauncher().a(cellLayout, (com.android.launcher3.bb) aaVar2);
        this.cqM.getLauncher().jz().b(aaVar2, -100L, c, iArr[0], iArr[1]);
        if (2 == aaVar2.ze) {
        }
        this.cqM.a(a, -100L, c, iArr[0], iArr[1], aaVar2.spanX, aaVar2.spanY);
        cellLayout.getShortcutsAndWidgets().A(a);
    }

    private void a(com.android.launcher3.q qVar, long j) {
        if (qVar == null || qVar.wW == null || qVar.wW.size() == 0 || qVar.id == -1) {
            Log.e(TAG, "folderInfo == null || folderInfo.contents == null || folderInfo.contents.size() == 0 || folderInfo.id == FolderInfo.NO_ID");
            return;
        }
        Iterator<com.android.launcher3.bb> it = qVar.wW.iterator();
        int i = 0;
        while (it.hasNext()) {
            this.cqM.getLauncher().jz().b(it.next(), qVar.id, j, i, 0);
            i++;
        }
    }

    private com.android.launcher3.q j(List<com.android.launcher3.e> list, String str) {
        com.android.launcher3.q qVar = new com.android.launcher3.q();
        if (TextUtils.isEmpty(str)) {
            str = "";
        }
        qVar.setTitle(str);
        qVar.a(2, true, (com.android.launcher3.model.j) null);
        if (list == null) {
            return qVar;
        }
        Iterator<com.android.launcher3.e> it = list.iterator();
        while (it.hasNext()) {
            qVar.b(new com.android.launcher3.bb(it.next()), false);
        }
        return qVar;
    }

    private void d(com.android.launcher3.e eVar) {
        if (eVar == null) {
            throw new IllegalArgumentException("appInfo is null.");
        }
        d(com.android.launcher3.util.k.a(e(eVar), (Boolean) false));
    }

    private com.android.launcher3.util.n<Boolean> e(com.android.launcher3.e eVar) {
        if (eVar == null) {
            throw new IllegalArgumentException("appInfo is null.");
        }
        com.android.launcher3.util.n<Boolean> nVar = new com.android.launcher3.util.n<>();
        Iterator<com.android.launcher3.aa> it = LauncherModel.CO.acS.iterator();
        while (it.hasNext()) {
            com.android.launcher3.aa next = it.next();
            if ((next instanceof com.android.launcher3.bb) && next.iQ().getPackageName().equals(eVar.getComponentName().getPackageName())) {
                nVar.put(next.id, true);
            }
        }
        return nVar;
    }

    private void d(final com.android.launcher3.util.k kVar) {
        this.cqM.getLauncher().jz().e(kVar);
        bhp.F(new Runnable() { // from class: def.-$$Lambda$ayr$RMGFoHlc1iQB_MW3kVoBe0DR2oE
            @Override // java.lang.Runnable
            public final void run() {
                ayr.this.h(kVar);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void h(com.android.launcher3.util.k kVar) {
        LauncherModel.b le = this.cqM.getLauncher().jy().le();
        if (le != null) {
            le.a(kVar);
        }
    }
}
