/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.auc
 * 原始类名 : Live2dHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/auc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.io.InputStream;

/* compiled from: Live2dHelper.java */
/* loaded from: classes3.dex */
public class Live2dHelper implements ILive2dHelper {
    private static final String TAG = "Live2dHelper";
    private static auc bPo = new Live2dHelper();
    private aua bPp;

    public static auc Yt() {
        return bPo;
    }

    public void a(@NonNull aua auaVar) {
        this.bPp = auaVar;
    }

    @Override // def.aua
    public Context getAppContext() {
        if (this.bPp != null) {
            return this.bPp.getAppContext();
        }
        return null;
    }

    @Override // def.aua
    public InputStream D(InputStream inputStream) {
        return this.bPp != null ? this.bPp.D(inputStream) : inputStream;
    }

    @Override // def.aua
    public void c(@NonNull Context context, String str, boolean z) {
        if (this.bPp != null) {
            this.bPp.c(context, str, z);
        } else {
            bgl.d(TAG, "doOrder: nothing done");
        }
    }

    @Override // def.aua
    public void d(@NonNull Context context, long j) {
        if (this.bPp != null) {
            this.bPp.d(context, j);
        }
    }

    @Override // def.aua
    public String eQ(String str) {
        if (this.bPp != null) {
            return this.bPp.eQ(str);
        }
        return null;
    }

    @Override // def.aua
    public String eR(@Nullable String str) {
        String eR = this.bPp != null ? this.bPp.eR(str) : null;
        return (eR != null || str == null) ? eR : str.replaceAll("sounds", aub.bOO).replaceAll(aub.bON, aub.bOQ);
    }
}
