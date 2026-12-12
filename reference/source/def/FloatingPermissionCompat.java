/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ee
 * 原始类名 : FloatingPermissionCompat
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ee.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.TargetApi;
import android.app.AppOpsManager;
import android.content.Context;
import android.os.Binder;
import android.os.Build;
import android.util.Log;

/* compiled from: FloatingPermissionCompat.java */
/* loaded from: classes3.dex */
public class FloatingPermissionCompat {
    public static final String TAG = "FloatPermissionCompat";
    private static ee mf;
    private a mg;

    /* compiled from: FloatingPermissionCompat.java */
    public interface R {
        boolean check(Context context);

        boolean ez();

        boolean v(Context context);
    }

    private ee() {
        if (Build.VERSION.SDK_INT < 23) {
            if (eg.eD()) {
                this.mg = new MiuiCompatImpl();
                return;
            }
            if (eg.eE()) {
                this.mg = new MeizuCompatImpl();
                return;
            }
            if (eg.eC()) {
                this.mg = new HuaweiCompatImpl();
                return;
            }
            if (eg.eF()) {
                this.mg = new QihooCompatImpl();
                return;
            }
            if (eg.eG()) {
                this.mg = new OppoCompatImpl();
                return;
            } else if (eg.eH()) {
                this.mg = new VivoCompatImpl();
                return;
            } else {
                this.mg = new BelowApi23CompatImpl() { // from class: def.ee.1
                    @Override // def.ee.a
                    public boolean ez() {
                        return false;
                    }

                    @Override // def.ee.a
                    public boolean v(Context context) {
                        return false;
                    }
                };
                return;
            }
        }
        if (eg.eE()) {
            this.mg = new MeizuCompatImpl();
        } else if (eg.eH()) {
            this.mg = new VivoCompatImpl();
        } else {
            this.mg = new Api23CompatImpl();
        }
    }

    public static ee ey() {
        if (mf == null) {
            mf = new FloatingPermissionCompat();
        }
        return mf;
    }

    public boolean check(Context context) {
        return this.mg.check(context);
    }

    public boolean ez() {
        return this.mg.ez();
    }

    public boolean v(Context context) {
        if (ez()) {
            return this.mg.v(context);
        }
        return false;
    }

    @TargetApi(19)
    public static boolean d(Context context, int i) {
        if (Build.VERSION.SDK_INT >= 19) {
            try {
                return ((Integer) AppOpsManager.class.getDeclaredMethod("checkOp", Integer.TYPE, Integer.TYPE, String.class).invoke((AppOpsManager) context.getSystemService("appops"), Integer.valueOf(i), Integer.valueOf(Binder.getCallingUid()), context.getPackageName())).intValue() == 0;
            } catch (Exception e) {
                Log.e(TAG, Log.getStackTraceString(e));
            }
        } else {
            Log.e(TAG, "Below API 19 cannot invoke!");
        }
        return false;
    }
}
