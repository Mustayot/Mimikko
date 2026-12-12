/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bjl
 * 原始类名 : ActivityStackManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bjl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.app.Application;
import android.os.Build;
import android.os.Bundle;
import com.mimikko.common.network.ErrorCode;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;

/* compiled from: ActivityStackManager.java */
/* loaded from: classes.dex */
public class ActivityStackManager implements Application.ActivityLifecycleCallbacks, ErrorCode.a {
    private static bjl cXV = new ActivityStackManager();
    private ArrayList<Activity> cXT = new ArrayList<>();
    private WeakReference<Activity> cXU = null;

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStarted(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStopped(Activity activity) {
    }

    private bjl() {
    }

    public static bjl avl() {
        return cXV;
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
        this.cXT.add(activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityResumed(Activity activity) {
        this.cXU = new WeakReference<>(activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPaused(Activity activity) {
        if (this.cXU == null || activity != this.cXU.get()) {
            return;
        }
        this.cXU = null;
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityDestroyed(Activity activity) {
        this.cXT.remove(activity);
    }

    @Override // com.mimikko.common.network.ErrorCode.a
    public Activity XK() {
        if (this.cXU == null) {
            return null;
        }
        return this.cXU.get();
    }

    public void avm() {
        Iterator<Activity> it = this.cXT.iterator();
        while (it.hasNext()) {
            ai(it.next());
        }
        clearAll();
    }

    public void clearAll() {
        this.cXT.clear();
    }

    public void ai(Activity activity) {
        if (Build.VERSION.SDK_INT >= 21) {
            activity.finishAndRemoveTask();
        } else {
            activity.finish();
        }
    }

    public void ae(Class cls) {
        Iterator<Activity> it = this.cXT.iterator();
        while (it.hasNext()) {
            Activity next = it.next();
            if (next.getClass() == cls) {
                ai(next);
            }
        }
    }
}
