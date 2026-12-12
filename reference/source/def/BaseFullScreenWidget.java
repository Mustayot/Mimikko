/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azc
 * 原始类名 : BaseFullScreenWidget
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.util.Log;
import android.view.MotionEvent;
import com.android.launcher3.CellLayout;

/* compiled from: BaseFullScreenWidget.java */
/* loaded from: classes3.dex */
public abstract class BaseFullScreenWidget implements com.mimikko.mimikkoui.launcher3.customization.workspace.b {
    private static final String TAG = azc.class.getCanonicalName();
    protected com.mimikko.mimikkoui.launcher3.customization.a ckN;
    protected int clB;
    protected Context context;
    protected CellLayout ctg;
    protected String ctk;
    protected String packageName;
    protected int screenIndex;
    protected long tG;
    protected boolean mV = false;
    protected final float cth = 1.5f;
    protected final float cti = 0.2f;
    protected boolean ctj = false;

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.b
    public void B(MotionEvent motionEvent) {
    }

    protected abstract void D(float f, float f2);

    protected abstract boolean ame();

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.b
    public void kq() {
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.b
    public void kr() {
    }

    public abstract void onAttachedToWindow();

    public abstract void onDestroy();

    public abstract void onDetachedFromWindow();

    public abstract void onPause();

    public abstract void onResume();

    public abstract void onStart();

    public abstract void onStop();

    public void setDefault() {
    }

    public azc(CellLayout cellLayout, com.mimikko.mimikkoui.launcher3.customization.a aVar, String str, String str2, long j, int i) {
        this.context = cellLayout.getContext();
        this.ctg = cellLayout;
        this.ckN = aVar;
        this.packageName = str;
        this.ctk = str2;
        this.clB = bhk.gl(this.context);
        this.screenIndex = i;
        this.tG = j;
        this.ctg.setBindFullScreenWidgetAction(str2);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.workspace.b
    public void bv(int i, int i2) {
        if (ame()) {
            return;
        }
        float P = i - this.ctg.P(this.clB);
        if (P < (-this.clB) * 1.5f || P > this.clB * 1.5f) {
            return;
        }
        bd(P);
        D(P, 0.0f);
    }

    protected void bd(float f) {
        if (f <= (-this.clB) * 0.2f || f >= this.clB * 0.2f || this.ctj) {
            if (f <= (-this.clB) * 0.2f || f >= this.clB * 0.2f) {
                this.ctj = false;
                return;
            }
            return;
        }
        Log.d(TAG, "in serviceAction:" + this.ctk);
        this.ctj = true;
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIh, this.ctk);
    }

    public void clear() {
        this.ckN = null;
        this.ctg = null;
        this.context = null;
    }

    public String amf() {
        return this.ctk;
    }

    public int getScreenIndex() {
        return this.screenIndex;
    }

    public com.mimikko.mimikkoui.launcher3.customization.a amg() {
        return this.ckN;
    }

    public String getPackageName() {
        return this.packageName;
    }

    public long amh() {
        return this.tG;
    }

    public CellLayout ami() {
        return this.ctg;
    }
}
