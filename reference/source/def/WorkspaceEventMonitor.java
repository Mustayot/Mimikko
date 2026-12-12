/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayt
 * 原始类名 : WorkspaceEventMonitor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.Log;
import android.view.MotionEvent;
import com.mimikko.mimikkoui.launcher3.customization.workspace.WorkspaceScrollListenerEntity;
import java.util.Iterator;
import java.util.Vector;

/* compiled from: WorkspaceEventMonitor.java */
/* loaded from: classes3.dex */
public class WorkspaceEventMonitor {
    private static final String TAG = ayt.class.getCanonicalName();
    private static ayt crd = new WorkspaceEventMonitor();
    private Vector<WorkspaceScrollListenerEntity> cre = new Vector<>();

    private ayt() {
    }

    public static ayt alD() {
        return crd;
    }

    public void a(com.mimikko.mimikkoui.launcher3.customization.workspace.b bVar, int i) {
        if (bVar == null) {
            return;
        }
        WorkspaceScrollListenerEntity workspaceScrollListenerEntity = new WorkspaceScrollListenerEntity(bVar, i);
        if (this.cre.contains(workspaceScrollListenerEntity)) {
            Log.i(TAG, "this listener had been added.");
        } else {
            this.cre.add(workspaceScrollListenerEntity);
        }
    }

    public void b(com.mimikko.mimikkoui.launcher3.customization.workspace.b bVar, int i) {
        if (bVar == null) {
            return;
        }
        this.cre.remove(new WorkspaceScrollListenerEntity(bVar, i));
    }

    public void bw(int i, int i2) {
        Iterator<WorkspaceScrollListenerEntity> it = this.cre.iterator();
        while (it.hasNext()) {
            it.next().getWorkspaceScrollListener().bv(i, i2);
        }
    }

    public void alE() {
        Iterator<WorkspaceScrollListenerEntity> it = this.cre.iterator();
        while (it.hasNext()) {
            a(it.next());
        }
    }

    public void alF() {
        Iterator<WorkspaceScrollListenerEntity> it = this.cre.iterator();
        while (it.hasNext()) {
            b(it.next());
        }
    }

    public void b(MotionEvent motionEvent, int i) {
        Iterator<WorkspaceScrollListenerEntity> it = this.cre.iterator();
        while (it.hasNext()) {
            it.next().getWorkspaceScrollListener().B(motionEvent);
        }
    }

    private void a(WorkspaceScrollListenerEntity workspaceScrollListenerEntity) {
        workspaceScrollListenerEntity.getWorkspaceScrollListener().kq();
    }

    private void b(WorkspaceScrollListenerEntity workspaceScrollListenerEntity) {
        workspaceScrollListenerEntity.getWorkspaceScrollListener().kr();
    }
}
