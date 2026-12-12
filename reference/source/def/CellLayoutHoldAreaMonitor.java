/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ays
 * 原始类名 : CellLayoutHoldAreaMonitor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ays.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.MotionEvent;
import com.android.launcher3.CellLayout;
import java.util.ArrayList;
import java.util.List;

/* compiled from: CellLayoutHoldAreaMonitor.java */
/* loaded from: classes3.dex */
public class CellLayoutHoldAreaMonitor {
    private int clB;
    private com.mimikko.mimikkoui.launcher3.customization.workspace.a cqM;
    private a cqZ;
    private ArrayList<CellLayout> cra = new ArrayList<>(4);
    private com.mimikko.mimikkoui.launcher3.customization.workspace.b workspaceScrollListener = new com.mimikko.mimikkoui.launcher3.customization.workspace.b() { // from class: def.ays.1
        @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.b
        public void B(MotionEvent motionEvent) {
        }

        @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.b
        public void kq() {
        }

        @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.b
        public void kr() {
        }

        @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.b
        public void bv(int i, int i2) {
            ays.this.lH(i);
        }
    };

    /* compiled from: CellLayoutHoldAreaMonitor.java */
    public interface R {
        void bb(float f);

        boolean h(CellLayout cellLayout);
    }

    public void a(com.mimikko.mimikkoui.launcher3.customization.workspace.a aVar, a aVar2) {
        this.cqM = aVar;
        this.cqZ = aVar2;
        this.clB = bhk.gl(aVar.getLauncher());
        ayt.alD().a(this.workspaceScrollListener, 0);
    }

    public void alC() {
        ayt.alD().b(this.workspaceScrollListener, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void lH(int i) {
        List<CellLayout> e = this.cqM.getWorkspacePresenter().e(i, this.cra);
        if (e == null || e.size() == 0) {
            return;
        }
        if (e.size() == 1) {
            aK(e);
        } else if (e.size() == 2) {
            h(e, i);
        } else if (e.size() == 3) {
            i(e, i);
        }
        this.cra.clear();
    }

    private void aK(List<CellLayout> list) {
        if (list == null || list.size() != 1) {
            return;
        }
        if (this.cqZ.h(list.get(0))) {
            this.cqZ.bb(1.0f);
        } else {
            this.cqZ.bb(0.0f);
        }
    }

    private void h(List<CellLayout> list, int i) {
        if (list == null || list.size() != 2) {
            return;
        }
        CellLayout cellLayout = list.get(0);
        CellLayout cellLayout2 = list.get(1);
        float P = (cellLayout.P(this.clB) + this.clB) - i;
        float P2 = (i + this.clB) - cellLayout2.P(this.clB);
        if (!this.cqZ.h(cellLayout)) {
            P = 0.0f;
        }
        float f = P + 0.0f;
        if (!this.cqZ.h(cellLayout2)) {
            P2 = 0.0f;
        }
        this.cqZ.bb(com.android.launcher3.bf.b((f + P2) / this.clB, 0.0f, 1.0f));
    }

    private void i(List<CellLayout> list, int i) {
        if (list == null || list.size() != 3) {
            return;
        }
        CellLayout cellLayout = list.get(0);
        CellLayout cellLayout2 = list.get(1);
        CellLayout cellLayout3 = list.get(2);
        float P = (cellLayout.P(this.clB) + this.clB) - i;
        float width = cellLayout2.getWidth();
        float P2 = (i + this.clB) - cellLayout3.P(this.clB);
        if (!this.cqZ.h(cellLayout)) {
            P = 0.0f;
        }
        float f = P + 0.0f;
        if (!this.cqZ.h(cellLayout2)) {
            width = 0.0f;
        }
        float f2 = f + width;
        if (!this.cqZ.h(cellLayout3)) {
            P2 = 0.0f;
        }
        this.cqZ.bb(com.android.launcher3.bf.b((f2 + P2) / this.clB, 0.0f, 1.0f));
    }
}
