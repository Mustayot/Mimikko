/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.atl
 * 原始类名 : LoginIntercetor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/atl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;

/* compiled from: LoginIntercetor.java */
@fd(eU = 9, name = "登陆拦截器")
/* loaded from: classes3.dex */
public class LoginIntercetor implements IInterceptor {
    private static final String TAG = "LoginIntercetor";

    @Override // def.fv
    public void init(Context context) {
    }

    @Override // def.fr
    public void b(fb fbVar, fg fgVar) {
        String path = fbVar.getPath();
        int fa = fbVar.fa();
        bgl.d(TAG, "path = " + path + " extra = " + fa);
        if (fa == 1 && !com.mimikko.common.b.Xq()) {
            fgVar.j(null);
            atr.XL().eA("/user/saveLoginInfo").XN();
        } else {
            fgVar.a(fbVar);
        }
    }
}
