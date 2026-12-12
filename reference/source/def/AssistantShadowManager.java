/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayq
 * 原始类名 : AssistantShadowManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.android.launcher3.CellLayout;
import def.CellLayoutHoldAreaMonitor;

/* compiled from: AssistantShadowManager.java */
/* loaded from: classes3.dex */
public class AssistantShadowManager {
    private ays.a cqH = new CellLayoutHoldAreaMonitor.a() { // from class: def.ayq.1
        @Override // def.ays.a
        public boolean h(CellLayout cellLayout) {
            return ayq.this.i(cellLayout);
        }

        @Override // def.ays.a
        public void bb(float f) {
            com.mimikko.mimikkoui.launcher3.customization.shadowlayer.b.alT().bc(f);
        }
    };
    private ays cqJ;

    public void a(com.mimikko.mimikkoui.launcher3.customization.workspace.a aVar) {
        com.mimikko.mimikkoui.launcher3.customization.shadowlayer.b.alT().bc(0.0f);
        this.cqJ = new CellLayoutHoldAreaMonitor();
        this.cqJ.a(aVar, this.cqH);
    }

    public void destroy() {
        if (this.cqJ != null) {
            this.cqJ.alC();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean i(CellLayout cellLayout) {
        return cellLayout != null && "com.mimikko.mimikkoui.servicepage_service.ServicePageService".equals(cellLayout.getBindFullScreenWidgetAction());
    }
}
