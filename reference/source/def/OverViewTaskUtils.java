/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azo
 * 原始类名 : OverViewTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.graphics.Point;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import com.android.launcher3.ba;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;

/* compiled from: OverViewTaskUtils.java */
/* loaded from: classes3.dex */
public class OverViewTaskUtils {
    private static final TaskType bXR = TaskType.OVERVIEW;
    private static final int bXS = 1;
    private static final int bXT = 2;
    private static final int bXU = 3;
    private static final int bXV = 4;
    private static final int bXW = 5;
    private static final int bXX = 6;
    private static final int bXY = 7;

    public static boolean H(Activity activity) {
        if (!com.mimikko.mimikkoui.task.b.asG().a(bXR, 1)) {
            return false;
        }
        TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
        Drawable drawable = activity.getResources().getDrawable(ba.h.guide_imge_click_large);
        new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(1).a(drawable, 20, 0, a(activity, drawable)).s(ba.q.guide_tip_overview_01, 144, 0, bgt.dip2px(activity, 32.0f)).aa(activity);
        return true;
    }

    public static void I(Activity activity) {
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 2)) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            Drawable drawable = activity.getResources().getDrawable(ba.h.guide_task_quick_menu_swipe_left);
            int gl = bhk.gl(activity);
            int a = a(activity, drawable);
            int i = gl / 2;
            if (drawable.getIntrinsicWidth() + i > gl) {
                i = gl - drawable.getIntrinsicWidth();
            }
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(2).a(drawable, 5, i, a).s(ba.q.guide_tip_overview_02, 144, 0, bgt.dip2px(activity, 32.0f)).aa(activity);
        }
    }

    public static void a(Activity activity, Point point, boolean z, float f) {
        Drawable drawable;
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 3)) {
            TextView textView = new TextView(activity);
            textView.setText(ba.q.workspace_add_new_page_tip);
            textView.setTextSize(14.0f * f);
            textView.setTextColor(-1);
            if (z) {
                drawable = bgo.getDrawable(activity, ba.h.workspace_add_new_page_01_40dp);
            } else {
                drawable = bgo.getDrawable(activity, ba.h.workspace_add_new_page_02_40dp);
            }
            drawable.setBounds(0, 0, (int) (drawable.getIntrinsicWidth() * f), (int) (drawable.getIntrinsicHeight() * f));
            textView.setCompoundDrawables(null, drawable, null, null);
            textView.measure(0, 0);
            textView.layout(0, 0, textView.getMeasuredWidth(), textView.getMeasuredHeight());
            new com.mimikko.mimikkoui.task.ui.b(activity, com.mimikko.mimikkoui.task.b.asG().c(bXR)).nB(3).a(bhv.cb(textView), 5, point.x, point.y).r(ba.h.guide_imge_click, 516, 0, point.y).s(ba.q.guide_tip_overview_03, avd.bTV, 0, bgt.dip2px(activity, 30.0f)).eC(true).aa(activity);
        }
    }

    public static void J(Activity activity) {
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 4)) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            Drawable drawable = activity.getResources().getDrawable(ba.h.guide_task_swipe_click_left);
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(4).a(drawable, 5, bhk.gn(activity) - bgt.dip2px(activity, 30.0f), a(activity, drawable)).s(ba.q.guide_tip_overview_04, 144, 0, bgt.dip2px(activity, 32.0f)).aa(activity);
        }
    }

    public static void a(Activity activity, ImageView imageView) {
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 5)) {
            int[] iArr = new int[2];
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            imageView.getLocationOnScreen(iArr);
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(5).a(bhs.c(bhv.cb(imageView), bja.auY().getSkinThemeColor()), 5, iArr[0], iArr[1]).b(activity.getResources().getDrawable(ba.h.guide_task_swipe_click_top), 20, 0, (int) (bhk.go(activity) - (r3.getMinimumHeight() * 0.9f))).s(ba.q.guide_tip_overview_05, 48, 0, 0).aa(activity);
        }
    }

    public static void a(Activity activity, View view) {
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 6)) {
            int[] iArr = new int[2];
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            Drawable drawable = activity.getResources().getDrawable(ba.h.guide_imge_click);
            Drawable cb = bhv.cb(view);
            view.getLocationOnScreen(iArr);
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(6).a(cb, 5, iArr[0], iArr[1]).b(drawable, 20, 0, iArr[1] + view.getHeight()).s(ba.q.guide_tip_overview_06, 144, 0, bgt.dip2px(activity, 20.0f)).aa(activity);
        }
    }

    public static void K(Activity activity) {
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 7)) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            Drawable drawable = activity.getResources().getDrawable(ba.h.guide_imge_click_large);
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(7).a(drawable, 20, 0, a(activity, drawable)).s(ba.q.guide_tip_overview_07, 144, 0, bgt.dip2px(activity, 32.0f)).aa(activity);
        }
    }

    public static void L(Activity activity) {
        com.mimikko.mimikkoui.task.b.asG().b(TaskType.OVERVIEW, activity);
    }

    private static int a(Activity activity, Drawable drawable) {
        int dip2px = bgt.dip2px(activity, 32.0f);
        return bhk.go(activity) - (((drawable.getIntrinsicHeight() + dip2px) + bgt.dip2px(activity, 32.0f)) / 2);
    }
}
