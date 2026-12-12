/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azj
 * 原始类名 : ServicePageProxy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import com.android.launcher3.CellLayout;
import com.mimikko.mimikkoui.launcher_info_assistent.providers.IServicePage;

/* compiled from: ServicePageProxy.java */
/* loaded from: classes3.dex */
public class ServicePageProxy extends BaseBindViewProxy {
    private static final String TAG = "AssistantViewProxy";
    private IServicePage ctH;
    private ayq ctI;

    @Override // def.azg
    public void D(float f, float f2) {
    }

    @Override // def.azg
    public void onAttachedToWindow() {
    }

    @Override // def.azg
    public void onDetachedFromWindow() {
    }

    @Override // def.azg
    public void onStart() {
    }

    @Override // def.azg
    public void onStop() {
    }

    public azj(com.mimikko.mimikkoui.launcher3.customization.a aVar) {
        super(aVar);
        this.ctH = (IServicePage) ec.k(IServicePage.class);
        this.ctI = new AssistantShadowManager();
        this.ctI.a((com.mimikko.mimikkoui.launcher3.customization.workspace.a) aVar.jt());
    }

    @Override // def.azg
    public void j(CellLayout cellLayout) {
        if (this.ctH == null) {
            return;
        }
        ViewGroup f = this.ctH.f(this.mContext, cellLayout);
        if (f == null) {
            Log.e(TAG, "can't create assistant widget view by invoke.");
            return;
        }
        cellLayout.setPadding(0, bhm.fn(this.mContext), 0, 0);
        cellLayout.removeAllViews();
        CellLayout.LayoutParams layoutParams = new CellLayout.LayoutParams(0, 0, cellLayout.getCountX(), cellLayout.getCountY());
        layoutParams.tW = false;
        layoutParams.tV = true;
        cellLayout.a((View) f, 0, 0, layoutParams, true);
        cellLayout.requestLayout();
        cellLayout.invalidate();
    }

    @Override // def.azg
    public void onResume() {
        if (this.ctH != null) {
            this.ctH.onResume();
        }
    }

    @Override // def.azg
    public void onPause() {
        if (this.ctH != null) {
            this.ctH.onPause();
        }
    }

    @Override // def.azg
    public void onDestroy() {
        if (this.ctI != null) {
            this.ctI.destroy();
        }
        if (this.ctH != null) {
            this.ctH.onDestroy();
        }
    }
}
