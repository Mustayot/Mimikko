/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axv
 * 原始类名 : ServantMuteProxy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.SharedPreferences;
import android.support.annotation.NonNull;
import android.support.v7.widget.AppCompatImageView;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.float_ball.f;
import com.mimikko.mimikkoui.servant_service.IServantService;

/* compiled from: ServantMuteProxy.java */
/* loaded from: classes3.dex */
public class ServantMuteProxy extends BaseFloatBallProxy implements SharedPreferences.OnSharedPreferenceChangeListener {
    private static final String TAG = "ServantMuteProxy";
    IServantService cgI;
    AppCompatImageView cgJ;

    @Override // com.mimikko.mimikkoui.float_ball.e
    public int getType() {
        return 2;
    }

    public axv(@NonNull Context context) {
        super(context);
        this.cgI = (IServantService) ec.k(IServantService.class);
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void onClick() {
        bgl.d(TAG, "onClick ");
        if (this.cgI != null) {
            boolean isMute = this.cgI.isMute();
            this.cgI.setMute(!isMute);
            dq(!isMute);
        }
    }

    public boolean isMute() {
        return this.cgI != null && this.cgI.isMute();
    }

    public void dq(boolean z) {
        if (this.cgJ != null) {
            this.cgJ.setImageResource(z ? f.h.ic_float_ball_mute_38dp : f.h.ic_float_ball_mute_not_38dp);
        }
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    @NonNull
    public View i(@NonNull ViewGroup viewGroup) {
        AppCompatImageView appCompatImageView = new AppCompatImageView(viewGroup.getContext());
        this.cgJ = appCompatImageView;
        dq(isMute());
        return appCompatImageView;
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void agT() {
        if (this.cgI != null) {
            this.cgI.getPrefs(this.mContext).registerOnSharedPreferenceChangeListener(this);
        }
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void agU() {
        if (this.cgI != null) {
            this.cgI.getPrefs(this.mContext).unregisterOnSharedPreferenceChangeListener(this);
        }
        this.cgJ = null;
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        if (TextUtils.equals(str, bep.cNP)) {
            dq(isMute());
        }
    }
}
