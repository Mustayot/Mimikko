/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.atr
 * 原始类名 : MRouter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/atr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Application;
import android.net.Uri;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import android.util.Log;

/* compiled from: MRouter.java */
/* loaded from: classes3.dex */
public class MRouter {
    private static final String TAG = "MRouter";
    atq bKo;

    private atr() {
        try {
            this.bKo = (atq) Class.forName("def.ato").getConstructor(new Class[0]).newInstance(new Object[0]);
        } catch (Exception unused) {
            Log.e(TAG, "MRouter: can not find ");
            this.bKo = new AppLinkAction();
        }
    }

    /* compiled from: MRouter.java */
    private static class R {
        private static atr bKp = new MRouter();

        private a() {
        }
    }

    public static atr XL() {
        return a.bKp;
    }

    public static void b(Application application) {
        XL().bKo.b(application);
    }

    public static void fi() {
        XL().bKo.fi();
    }

    public static void fg() {
        XL().bKo.fg();
    }

    public att eA(@NonNull String str) {
        if (str == null || TextUtils.isEmpty(str.toString())) {
            bjm.e("MRouter build Parameter invalid!", bjm.avp());
            throw new RuntimeException("MRouter Parameter invalid!");
        }
        return new PostIntent(str);
    }

    public att s(Uri uri) {
        if (uri == null || TextUtils.isEmpty(uri.toString())) {
            bjm.e("MRouter build Parameter invalid!", bjm.avp());
            throw new RuntimeException("MRouter Parameter invalid!");
        }
        return new PostIntent(uri.getPath(), uri);
    }

    public void e(@NonNull att attVar) {
        this.bKo.e(attVar);
    }

    public void inject(Object obj) {
        this.bKo.inject(obj);
    }
}
