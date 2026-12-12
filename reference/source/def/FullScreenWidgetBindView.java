/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aze
 * 原始类名 : FullScreenWidgetBindView
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aze.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.android.launcher3.CellLayout;

/* compiled from: FullScreenWidgetBindView.java */
/* loaded from: classes3.dex */
public class FullScreenWidgetBindView extends BaseFullScreenWidget {
    private static final String TAG = aze.class.getCanonicalName();
    private azg ctr;

    @Override // def.azc
    protected boolean ame() {
        return false;
    }

    @Override // def.azc
    public void onStart() {
    }

    @Override // def.azc
    public void onStop() {
    }

    public aze(CellLayout cellLayout, com.mimikko.mimikkoui.launcher3.customization.a aVar, String str, String str2, long j, int i) {
        super(cellLayout, aVar, str, str2, j, i);
        this.ctr = amj();
    }

    private azg amj() {
        if (azd.ctl.equals(this.ctk)) {
            this.ctr = new ServantViewProxy(this.ckN);
        } else {
            this.ctr = new ServicePageProxy(this.ckN);
        }
        return this.ctr;
    }

    @Override // def.azc
    protected void D(float f, float f2) {
        this.ctr.D(f, f2);
    }

    @Override // def.azc
    public void onResume() {
        if (!this.mV) {
            this.ctr.j(this.ctg);
            this.mV = true;
        } else {
            this.ctr.onResume();
        }
    }

    @Override // def.azc
    public void onPause() {
        this.ctr.onPause();
    }

    @Override // def.azc
    public void onDestroy() {
        this.ctr.onDestroy();
    }

    @Override // def.azc
    public void onAttachedToWindow() {
        this.ctr.onAttachedToWindow();
    }

    @Override // def.azc
    public void onDetachedFromWindow() {
        this.ctr.onDetachedFromWindow();
    }

    @Override // def.azc
    public void setDefault() {
        super.setDefault();
        this.ctr.setDefault();
    }
}
