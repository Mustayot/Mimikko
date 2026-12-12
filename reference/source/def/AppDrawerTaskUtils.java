/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azk
 * 原始类名 : AppDrawerTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.content.Context;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.view.View;
import com.android.launcher3.ba;
import com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher;
import com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView;
import com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoSearchBar;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;

/* compiled from: AppDrawerTaskUtils.java */
/* loaded from: classes3.dex */
public class AppDrawerTaskUtils {
    private static final String TAG = "AppDrawerTaskUtils";
    private static final TaskType bXR = TaskType.APP_DRAWER;
    private static final int bXS = 1;
    private static final int bXT = 2;
    private static final int bXU = 3;
    private static final int bXV = 4;
    private static final int bXW = 5;
    private static final int bXX = 6;

    public static boolean h(@NonNull MimikkoLauncher mimikkoLauncher) {
        boolean a = com.mimikko.mimikkoui.task.b.asG().a(bXR, 1);
        if (a) {
            View jB = mimikkoLauncher.jB();
            int[] iArr = new int[2];
            jB.getLocationOnScreen(iArr);
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            Drawable drawable = mimikkoLauncher.getResources().getDrawable(ba.h.guide_task_arrow_to_bottom);
            Drawable cb = bhv.cb(jB);
            int Z = (com.mimikko.mimikkoui.task.h.Z(mimikkoLauncher) - iArr[1]) - jB.getHeight();
            if (c == null || cb == null) {
                return false;
            }
            new com.mimikko.mimikkoui.task.ui.b(mimikkoLauncher, c).nB(1).a(cb, 9, iArr[0], Z).b(drawable, 80, 0, 0).s(ba.q.guide_tip_app_drawer_01, 80, 0, 0).aa(mimikkoLauncher);
        }
        return a;
    }

    public static boolean C(@NonNull Activity activity) {
        boolean a = com.mimikko.mimikkoui.task.b.asG().a(bXR, 2);
        if (a) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            if (c == null) {
                return false;
            }
            Drawable drawable = activity.getResources().getDrawable(ba.h.guide_task_quick_menu_swipe_up);
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(2).a(drawable, 48, 0, 0).s(ba.q.guide_tip_app_drawer_02, 20, 0, bhk.go(activity) + (drawable.getIntrinsicHeight() / 4)).aa(activity);
        }
        return a;
    }

    public static boolean a(@NonNull Context context, View view) {
        boolean a = com.mimikko.mimikkoui.task.b.asG().a(bXR, 3);
        if (a) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            int[] iArr = new int[2];
            view.getLocationOnScreen(iArr);
            Drawable cb = bhv.cb(view);
            int gl = (bhk.gl(context) - iArr[0]) - view.getWidth();
            if (cb == null || c == null) {
                return false;
            }
            Drawable drawable = context.getResources().getDrawable(ba.h.guide_task_arrow_to_right);
            new com.mimikko.mimikkoui.task.ui.b(context, c).nB(3).a(cb, 6, gl, iArr[1]).b(drawable, 260, 0, (iArr[1] + (view.getMeasuredHeight() / 2)) - (drawable.getIntrinsicHeight() / 2)).s(ba.q.guide_tip_app_drawer_03, 2176, 0, bgt.dip2px(context, 15.0f)).aa((Activity) context);
        }
        return a;
    }

    public static boolean b(@NonNull Context context, @NonNull View view) {
        boolean a = com.mimikko.mimikkoui.task.b.asG().a(bXR, 4);
        if (a) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            Rect rect = new Rect();
            view.getGlobalVisibleRect(rect);
            Activity activity = (Activity) context;
            Drawable a2 = com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(context, 5.0f));
            if (a2 == null || c == null) {
                return false;
            }
            new com.mimikko.mimikkoui.task.ui.b(context, c).nB(4).a(a2, 6, bhk.gl(context) - rect.right, rect.top).r(ba.h.guide_imge_click, 2176, 0, 0).s(ba.q.guide_tip_app_drawer_04, 2176, 0, 0).nE(8).aa(activity);
        }
        return a;
    }

    public static boolean i(@NonNull MimikkoLauncher mimikkoLauncher) {
        boolean a = com.mimikko.mimikkoui.task.b.asG().a(bXR, 5);
        if (a) {
            View jB = mimikkoLauncher.jB();
            int[] iArr = new int[2];
            jB.getLocationOnScreen(iArr);
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            Drawable drawable = mimikkoLauncher.getResources().getDrawable(ba.h.guide_task_arrow_to_bottom);
            Drawable cb = bhv.cb(jB);
            int Z = (com.mimikko.mimikkoui.task.h.Z(mimikkoLauncher) - iArr[1]) - jB.getHeight();
            if (c == null || cb == null) {
                return false;
            }
            new com.mimikko.mimikkoui.task.ui.b(mimikkoLauncher, c).nB(5).a(cb, 9, iArr[0], Z).b(drawable, 80, 0, 0).s(ba.q.guide_tip_app_drawer_05, 80, 0, 0).aa(mimikkoLauncher);
        }
        return a;
    }

    public static boolean j(@NonNull MimikkoLauncher mimikkoLauncher) {
        boolean a = com.mimikko.mimikkoui.task.b.asG().a(bXR, 6);
        if (!a) {
            return a;
        }
        TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
        MimikkoSearchBar mimikkoSearchBar = (MimikkoSearchBar) ((MimikkoAllAppsContainerView) mimikkoLauncher.jr()).getSearchBar();
        if (!mimikkoSearchBar.ajw()) {
            return false;
        }
        View findViewById = mimikkoSearchBar.findViewById(ba.j.right_icon);
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        Drawable drawable = mimikkoLauncher.getResources().getDrawable(ba.h.guide_imge_click);
        Drawable a2 = com.mimikko.mimikkoui.task.h.a(mimikkoLauncher, rect, bgt.dip2px(mimikkoLauncher, 5.0f));
        int gl = (bhk.gl(mimikkoLauncher) - rect.left) - findViewById.getMeasuredWidth();
        if (c == null || a2 == null) {
            return false;
        }
        new com.mimikko.mimikkoui.task.ui.b(mimikkoLauncher, c).nB(6).a(a2, 6, gl, rect.top).b(drawable, 2176, 0, 0).s(ba.q.guide_tip_app_drawer_06, 2176, 0, 0).nE(8).aa(mimikkoLauncher);
        return a;
    }

    public static boolean D(Activity activity) {
        return com.mimikko.mimikkoui.task.h.a(activity, bXR);
    }
}
