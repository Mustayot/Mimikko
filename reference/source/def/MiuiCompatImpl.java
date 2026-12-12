/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.el
 * 原始类名 : MiuiCompatImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/el.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.util.Log;
import com.umeng.socialize.net.dplus.CommonNetImpl;

/* compiled from: MiuiCompatImpl.java */
/* loaded from: classes3.dex */
public class MiuiCompatImpl extends BelowApi23CompatImpl {
    private static final String TAG = "MiuiCompatImpl";
    private int mi;

    public el() {
        this.mi = -1;
        this.mi = eg.eB();
    }

    @Override // def.ee.a
    public boolean ez() {
        return this.mi >= 5;
    }

    @Override // def.ee.a
    public boolean v(Context context) {
        if (this.mi == 5) {
            return B(context);
        }
        if (this.mi == 6) {
            return A(context);
        }
        if (this.mi == 7) {
            return z(context);
        }
        if (this.mi >= 8) {
            return y(context);
        }
        Log.e(TAG, "this is a special MIUI rom version, its version code " + this.mi);
        return false;
    }

    private boolean y(Context context) {
        Intent intent = new Intent("miui.intent.action.APP_PERM_EDITOR");
        intent.setClassName("com.miui.securitycenter", "com.miui.permcenter.permissions.PermissionsEditorActivity");
        intent.putExtra("extra_pkgname", context.getPackageName());
        intent.setFlags(CommonNetImpl.FLAG_AUTH);
        if (eg.b(context, intent)) {
            context.startActivity(intent);
            return true;
        }
        Intent intent2 = new Intent("miui.intent.action.APP_PERM_EDITOR");
        intent2.setPackage("com.miui.securitycenter");
        intent2.putExtra("extra_pkgname", context.getPackageName());
        intent2.setFlags(CommonNetImpl.FLAG_AUTH);
        if (eg.b(context, intent2)) {
            context.startActivity(intent2);
            return true;
        }
        return B(context);
    }

    private boolean z(Context context) {
        Intent intent = new Intent("miui.intent.action.APP_PERM_EDITOR");
        intent.setClassName("com.miui.securitycenter", "com.miui.permcenter.permissions.AppPermissionsEditorActivity");
        intent.putExtra("extra_pkgname", context.getPackageName());
        intent.setFlags(CommonNetImpl.FLAG_AUTH);
        if (eg.b(context, intent)) {
            context.startActivity(intent);
            return true;
        }
        Log.e(TAG, "applyV7 Intent is not available!");
        return false;
    }

    private boolean A(Context context) {
        Intent intent = new Intent("miui.intent.action.APP_PERM_EDITOR");
        intent.setClassName("com.miui.securitycenter", "com.miui.permcenter.permissions.AppPermissionsEditorActivity");
        intent.putExtra("extra_pkgname", context.getPackageName());
        intent.setFlags(CommonNetImpl.FLAG_AUTH);
        if (eg.b(context, intent)) {
            context.startActivity(intent);
            return true;
        }
        Log.e(TAG, "applyV6 Intent is not available!");
        return false;
    }

    private boolean B(Context context) {
        String packageName = context.getPackageName();
        Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
        intent.setData(Uri.fromParts("package", packageName, null));
        intent.setFlags(CommonNetImpl.FLAG_AUTH);
        if (eg.b(context, intent)) {
            context.startActivity(intent);
            return true;
        }
        Log.e(TAG, "applyV5 intent is not available!");
        return false;
    }
}
