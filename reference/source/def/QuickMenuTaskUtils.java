/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azp
 * 原始类名 : QuickMenuTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azp.smali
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
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.android.launcher3.ba;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;

/* compiled from: QuickMenuTaskUtils.java */
/* loaded from: classes3.dex */
public class QuickMenuTaskUtils {
    private static final String TAG = "QuickMenuTaskUtils";
    public static final TaskType bXR = TaskType.QUICK_MENU;
    public static final int bXS = 1;
    public static final int bXT = 2;
    public static final int bXU = 3;
    public static final int bXV = 4;
    public static final int bXW = 5;
    public static final int bXX = 6;

    private static com.mimikko.mimikkoui.task.b amx() {
        return com.mimikko.mimikkoui.task.b.asG();
    }

    public static boolean M(@NonNull Activity activity) {
        if (amx().a(bXR, 1)) {
            TaskEvent c = amx().c(bXR);
            bgl.d(TAG, "checkAndTipStep1 " + c);
            if (c == null) {
                return false;
            }
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(1).q(ba.h.guide_task_quick_menu_swipe_down, 16, 0, 0).s(com.mimikko.common.utils.h.d(activity, com.mimikko.common.settings.b.bLe, 1) == 1 ? ba.q.guide_tip_quick_menu_00 : ba.q.guide_tip_quick_menu_01, 144, 0, bgt.dip2px(activity, 30.0f)).aa(activity);
        }
        return false;
    }

    public static void a(@NonNull Activity activity, RecyclerView recyclerView) {
        if (recyclerView == null || !amx().a(bXR, 2)) {
            return;
        }
        TaskEvent c = amx().c(bXR);
        bgl.d(TAG, "checkAndTipStep2 " + c);
        if (c == null) {
            return;
        }
        int childCount = recyclerView.getChildCount();
        if (childCount != 6) {
            bgl.e(TAG, "checkAndTipStep2: something error, childCount = " + childCount);
            return;
        }
        View childAt = recyclerView.getChildAt(4);
        Rect rect = new Rect();
        childAt.getGlobalVisibleRect(rect);
        int i = rect.top;
        bgl.d(TAG, "checkAndTipStep2 child=" + childAt + ", rect=" + rect);
        recyclerView.getChildAt(5).getGlobalVisibleRect(rect);
        new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(2).q(ba.h.guide_task_quick_menu_swipe_left, 2, 0, i).s(ba.q.guide_tip_quick_menu_02, 20, 0, rect.bottom + bgt.dip2px(activity, 10.0f)).aa(activity);
    }

    public static void a(@NonNull Activity activity, RecyclerView recyclerView, @NonNull View view) {
        if (recyclerView == null || !amx().a(bXR, 3)) {
            return;
        }
        TaskEvent c = amx().c(bXR);
        bgl.d(TAG, "tryShowGuideStep3 " + c);
        if (c == null) {
            return;
        }
        int childCount = recyclerView.getChildCount();
        if (childCount != 6) {
            bgl.e(TAG, "checkAndTipStep2: something error, childCount = " + childCount);
            return;
        }
        if (recyclerView.indexOfChild(view) < 0) {
            bgl.e(TAG, "onItemOpen: can not find view in RecyclerView itemView=" + view);
        }
        View findViewById = view.findViewById(ba.j.exchange);
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        Drawable cb = bhv.cb(findViewById);
        if (cb == null) {
            return;
        }
        int height = rect.top + (findViewById.getHeight() / 3);
        int width = rect.right - (findViewById.getWidth() / 2);
        Rect rect2 = new Rect();
        recyclerView.getChildAt(5).getGlobalVisibleRect(rect2);
        new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(3).eC(true).a(cb, 5, rect.left, rect.top).r(ba.h.guide_imge_click_large, 5, width, height).s(ba.q.guide_tip_quick_menu_03, 20, 0, rect2.bottom + bgt.dip2px(activity, 10.0f)).aa(activity);
    }

    public static void a(@NonNull final Activity activity, RecyclerView recyclerView, final RecyclerView recyclerView2) {
        if (recyclerView == null || !amx().a(bXR, 4)) {
            return;
        }
        TaskEvent c = amx().c(bXR);
        bgl.d(TAG, "tryShowGuideStep4 " + c);
        if (c == null) {
            return;
        }
        int a = a((Context) activity, recyclerView2);
        Rect rect = new Rect();
        recyclerView.getGlobalVisibleRect(rect);
        Drawable drawable = ContextCompat.getDrawable(activity, ba.h.guide_task_quick_menu_swipe_up);
        new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(4).a(drawable, 33, rect.left + ((recyclerView.getWidth() - drawable.getIntrinsicWidth()) / 2), 0).s(ba.q.guide_tip_quick_menu_04, 20, 0, a).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$azp$whYdZOwgl3KiYLeBrux8GUU5LZ8
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                azp.a(activity, recyclerView2, bVar);
            }
        });
    }

    private static int a(Context context, RecyclerView recyclerView) {
        int childCount = recyclerView.getChildCount();
        if (childCount != 6) {
            bgl.e(TAG, "hotTextTop: something error, childCount = " + childCount);
            return 0;
        }
        Rect rect = new Rect();
        recyclerView.getChildAt(5).getGlobalVisibleRect(rect);
        return rect.bottom + bgt.dip2px(context, 10.0f);
    }

    public static void a(@NonNull Activity activity, RecyclerView recyclerView, com.mimikko.mimikkoui.task.ui.b bVar) {
        bVar.nB(5).q(ba.h.guide_imge_click_large, 33, bgt.dip2px(activity, 25.0f), 0).s(ba.q.guide_tip_quick_menu_05, 20, 0, a((Context) activity, recyclerView)).a(null);
    }

    public static void b(@NonNull Activity activity, RecyclerView recyclerView) {
        if (recyclerView == null || !amx().a(bXR, 6)) {
            return;
        }
        TaskEvent c = amx().c(bXR);
        bgl.d(TAG, "checkAndTipStep6 " + c);
        if (c == null) {
            return;
        }
        new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(6).q(ba.h.guide_task_quick_menu_swipe_up, 34, bgt.dip2px(activity, 25.0f), 0).s(ba.q.guide_tip_quick_menu_06, 20, 0, a((Context) activity, recyclerView)).aa(activity);
    }

    public static void eD(Context context) {
        com.mimikko.mimikkoui.task.b.asG().b(bXR, context);
    }
}
