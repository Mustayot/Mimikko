/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ej
 * 原始类名 : HuaweiCompatImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ej.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import com.umeng.socialize.net.dplus.CommonNetImpl;

/* compiled from: HuaweiCompatImpl.java */
/* loaded from: classes3.dex */
public class HuaweiCompatImpl extends BelowApi23CompatImpl {
    private static final String TAG = "HuaweiCompatImpl";

    @Override // def.ee.a
    public boolean ez() {
        return true;
    }

    @Override // def.ee.a
    public boolean v(Context context) {
        try {
            Intent intent = new Intent();
            intent.setFlags(CommonNetImpl.FLAG_AUTH);
            intent.setComponent(new ComponentName("com.huawei.systemmanager", "com.huawei.systemmanager.addviewmonitor.AddViewMonitorActivity"));
            if (eg.eA() == 3.1d) {
                context.startActivity(intent);
                return true;
            }
            intent.setComponent(new ComponentName("com.huawei.systemmanager", "com.huawei.notificationmanager.ui.NotificationManagmentActivity"));
            context.startActivity(intent);
            return true;
        } catch (ActivityNotFoundException unused) {
            return x(context);
        } catch (SecurityException unused2) {
            return w(context);
        } catch (Exception e) {
            Log.e(TAG, "apply", e);
            return false;
        }
    }

    private boolean w(Context context) {
        try {
            Intent intent = new Intent();
            intent.setFlags(CommonNetImpl.FLAG_AUTH);
            intent.setComponent(new ComponentName("com.huawei.systemmanager", "com.huawei.permissionmanager.ui.MainActivity"));
            context.startActivity(intent);
            return true;
        } catch (Exception e) {
            Log.e(TAG, "apply1", e);
            return false;
        }
    }

    private boolean x(Context context) {
        try {
            Intent intent = new Intent();
            intent.setFlags(CommonNetImpl.FLAG_AUTH);
            intent.setComponent(new ComponentName("com.Android.settings", "com.android.settings.permission.TabItem"));
            context.startActivity(intent);
            return true;
        } catch (Exception e) {
            Log.e(TAG, "apply2", e);
            return false;
        }
    }
}
