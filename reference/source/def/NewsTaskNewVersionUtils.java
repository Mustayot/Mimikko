/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aya
 * 原始类名 : NewsTaskNewVersionUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aya.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.v4.app.Fragment;
import android.view.View;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.information_feature.c;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;

/* compiled from: NewsTaskNewVersionUtils.java */
/* loaded from: classes3.dex */
public class NewsTaskNewVersionUtils {
    private static final String TAG = "NewsTaskNewVersionUtils";
    private static final TaskType bXR = TaskType.NEWS;
    private static int bYb = 0;
    private static a cjk;

    /* compiled from: NewsTaskNewVersionUtils.java */
    public interface R {
        void ahF();
    }

    public static void a(a aVar) {
        cjk = aVar;
    }

    private static View j(@NonNull ViewGroup viewGroup) {
        try {
            if (viewGroup.getChildCount() > 0) {
                return ((ViewGroup) ((ViewGroup) viewGroup.getChildAt(1)).getChildAt(0)).getChildAt(0);
            }
            return null;
        } catch (Exception e) {
            bgl.e(TAG, e.toString());
            return null;
        }
    }

    private static com.mimikko.mimikkoui.task.b ahP() {
        return com.mimikko.mimikkoui.task.b.asG();
    }

    public static void a(@NonNull final Activity activity, final Fragment fragment) {
        if (ahQ()) {
            TaskEvent c = ahP().c(bXR);
            bgl.d(TAG, "postDelayed...event=" + c);
            if (c == null || !(fragment.getView() instanceof ViewGroup) || activity.isDestroyed()) {
                return;
            }
            ViewGroup viewGroup = (ViewGroup) fragment.getView();
            if (!a(activity, viewGroup, new com.mimikko.mimikkoui.task.ui.b(activity, c))) {
                viewGroup.postDelayed(new Runnable() { // from class: def.-$$Lambda$aya$Po-bSw8AFHQBlWn0hn9EaeFzwGw
                    @Override // java.lang.Runnable
                    public final void run() {
                        aya.a(activity, fragment);
                    }
                }, 100L);
            } else {
                bYb = 0;
            }
        }
    }

    public static boolean ahQ() {
        boolean a2 = ahP().a(bXR, 2);
        bgl.d(TAG, a2 + "   shouldShowTask");
        return a2;
    }

    private static boolean a(@NonNull final Activity activity, @NonNull ViewGroup viewGroup, com.mimikko.mimikkoui.task.ui.b bVar) {
        View j = j(viewGroup);
        bgl.d(TAG, "postDelayed...findTargetView view=" + j);
        if (j == null) {
            return false;
        }
        a(activity, viewGroup);
        Rect rect = new Rect();
        j.getGlobalVisibleRect(rect);
        rect.bottom += bgt.dip2px(activity, 24.0f);
        Drawable a2 = com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 7.0f));
        if (a2 == null) {
            return false;
        }
        bVar.nB(2).a(a2, 5, rect.left, rect.top).s(c.o.guide_tip_news_02, 144, 0, bgt.dip2px(activity, 20.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$aya$fX3q3PSovTrUpjEZNne5vTDp8vc
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                aya.f(activity, bVar2);
            }
        });
        return true;
    }

    private static void a(@NonNull final Activity activity, @NonNull final ViewGroup viewGroup) {
        activity.getWindow().getDecorView().postDelayed(new Runnable() { // from class: def.-$$Lambda$aya$fG9cAQLENS05_4_7OBr8O5mYeIo
            @Override // java.lang.Runnable
            public final void run() {
                aya.b(activity, viewGroup);
            }
        }, 100L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(Activity activity, ViewGroup viewGroup) {
        com.mimikko.mimikkoui.task.c fK = com.mimikko.mimikkoui.task.b.asG().fK(activity);
        if ((fK instanceof com.mimikko.mimikkoui.task.ui.b) && fK.asL().progress == 2 && !activity.isDestroyed()) {
            bYb++;
            if (bYb > 6) {
                return;
            }
            com.mimikko.mimikkoui.task.ui.b bVar = (com.mimikko.mimikkoui.task.ui.b) fK;
            bVar.eD(false);
            a(activity, viewGroup, bVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void f(@NonNull Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        cjk.ahF();
        View findViewById = activity.findViewById(c.i.news_bottom_navigation).findViewById(c.i.navigation_discovery);
        if (findViewById == null) {
            return;
        }
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        Drawable a2 = com.mimikko.mimikkoui.task.h.a(activity, rect);
        if (a2 == null) {
            bVar.close();
        } else {
            bVar.nB(3).a(a2, 9, rect.left, com.mimikko.mimikkoui.task.h.Z(activity) - rect.bottom).r(c.h.guide_task_arrow_to_bottom, 16448, 0, 0).s(c.o.guide_tip_news_03, 16448, 0, 0).a(null);
        }
    }

    public static void b(@NonNull final Activity activity, @NonNull Fragment fragment) {
        TaskEvent c;
        if (ahP().a(bXR, 4) && (c = ahP().c(bXR)) != null && (fragment.getView() instanceof ViewGroup)) {
            View findViewById = fragment.getView().findViewById(c.i.news_common_type_tab_layout);
            Rect rect = new Rect();
            findViewById.getGlobalVisibleRect(rect);
            rect.inset(bgt.dip2px(activity, 6.0f), bgt.dip2px(activity, 4.0f));
            Drawable a2 = com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 4.0f));
            if (a2 == null) {
                return;
            }
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(4).a(a2, 5, rect.left, rect.top).s(c.o.guide_tip_news_04, 144, 0, bgt.dip2px(activity, 20.0f)).asW().a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$aya$rDVudrKHopEi8mW2R0vdhRDeZXM
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                    aya.l(activity, bVar, i);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void l(Activity activity, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        com.mimikko.mimikkoui.task.h.a(activity, bXR);
    }
}
