/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azg
 * 原始类名 : BaseBindViewProxy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/azg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import com.android.launcher3.CellLayout;

/* compiled from: BaseBindViewProxy.java */
/* loaded from: classes.dex */
public abstract class BaseBindViewProxy {
    protected com.mimikko.mimikkoui.launcher3.customization.a ckN;
    protected Context mContext;

    public abstract void D(float f, float f2);

    public abstract void j(CellLayout cellLayout);

    public abstract void onAttachedToWindow();

    public abstract void onDestroy();

    public abstract void onDetachedFromWindow();

    public abstract void onPause();

    public abstract void onResume();

    public abstract void onStart();

    public abstract void onStop();

    public void setDefault() {
    }

    public azg(com.mimikko.mimikkoui.launcher3.customization.a aVar) {
        this.mContext = aVar.getActivity();
        this.ckN = aVar;
    }
}
