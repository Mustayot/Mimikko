/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bam
 * 原始类名 : BangumiTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bam.smali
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
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;
import def.R;

/* compiled from: BangumiTaskUtils.java */
/* loaded from: classes3.dex */
public class BangumiTaskUtils {
    private static final String TAG = "BangumiTaskUtils";
    public static final int bXS = 1;
    public static final int bXT = 2;
    public static final int bXU = 3;
    public static final int bXV = 4;
    public static final int bXW = 5;
    public static final int bXX = 6;
    public static final int bXY = 7;
    public static final TaskType bXR = TaskType.BANGUMI;
    private static int bYb = 0;

    private static int kd(int i) {
        switch (i) {
            case 1:
                return bak.o.guide_tip_bangumi_01;
            case 2:
                return bak.o.guide_tip_bangumi_02;
            case 3:
                return bak.o.guide_tip_bangumi_03;
            case 4:
                return bak.o.guide_tip_bangumi_04;
            case 5:
                return bak.o.guide_tip_bangumi_05;
            case 6:
                return bak.o.guide_tip_bangumi_06;
            case 7:
                return bak.o.guide_tip_bangumi_07;
            default:
                throw new IllegalStateException("BangumiTaskUtils getTipTextResId illegal step=" + i);
        }
    }

    public static void a(@NonNull Activity activity, @NonNull com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.a aVar) {
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 2)) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            if (aVar.getView() == null || c == null) {
                return;
            }
            RecyclerView recyclerView = (RecyclerView) aVar.getView().findViewById(bak.i.recycler_view);
            if (recyclerView.getChildCount() < 0) {
                return;
            }
            bYb = 0;
            View childAt = recyclerView.getChildAt(0);
            if (childAt == null) {
                return;
            }
            a(activity, childAt.findViewById(bak.i.bangumi_container), aVar, new com.mimikko.mimikkoui.task.ui.b(activity, c));
        }
    }

    private static void a(@NonNull final Activity activity, @NonNull View view, @NonNull final com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.a aVar, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        a(activity, view, aVar);
        Rect rect = new Rect();
        view.getGlobalVisibleRect(rect);
        Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 6.0f));
        if (a == null) {
            return;
        }
        bVar.nB(2).a(a, 5, rect.left, rect.top).s(kd(2), avd.bTV, bgt.dip2px(activity, 8.0f), bgt.dip2px(activity, 12.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bam$NjRqNoLteW4KbZLkuoBMhQDmzrU
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                bam.a(activity, aVar, bVar2);
            }
        });
    }

    private static void a(@NonNull final Activity activity, @NonNull final View view, @NonNull final com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.a aVar) {
        view.postDelayed(new Runnable() { // from class: def.-$$Lambda$bam$wXj8hqXPWxAzEOTUVLARcahp9W0
            @Override // java.lang.Runnable
            public final void run() {
                bam.b(activity, view, aVar);
            }
        }, 100L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(Activity activity, View view, com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.a aVar) {
        com.mimikko.mimikkoui.task.c fK = com.mimikko.mimikkoui.task.b.asG().fK(activity);
        if ((fK instanceof com.mimikko.mimikkoui.task.ui.b) && fK.asL().progress == 2 && !activity.isDestroyed()) {
            bYb++;
            if (bYb > 6) {
                return;
            }
            com.mimikko.mimikkoui.task.ui.b bVar = (com.mimikko.mimikkoui.task.ui.b) fK;
            bVar.eD(false);
            a(activity, view, aVar, bVar);
        }
    }

    public static void a(@NonNull final Activity activity, @NonNull final com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.a aVar, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        Fragment parentFragment = aVar.getParentFragment();
        if (parentFragment == null || parentFragment.getView() == null) {
            bVar.close();
            return;
        }
        View findViewById = parentFragment.getView().findViewById(bak.i.tab_layout);
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        rect.inset(bgt.dip2px(activity, 6.0f), bgt.dip2px(activity, 4.0f));
        Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 4.0f));
        if (a == null) {
            bVar.close();
        } else {
            bVar.nB(3).a(a, 5, rect.left, rect.top).s(kd(3), 144, 0, bgt.dip2px(activity, 20.0f)).a(new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bam$NanjwWv_hIvJ50l9-k2n_wBdEgc
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                    bam.b(activity, aVar, bVar2);
                }
            });
        }
    }

    public static void b(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.a aVar, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        if (aVar.getView() == null) {
            bVar.close();
            return;
        }
        RecyclerView recyclerView = (RecyclerView) aVar.getView().findViewById(bak.i.recycler_view);
        Rect rect = new Rect();
        recyclerView.getGlobalVisibleRect(rect);
        rect.left += bgt.dip2px(activity, 8.0f);
        rect.right = rect.left + bgt.dip2px(activity, 68.0f);
        rect.top += bgt.dip2px(activity, 4.0f);
        rect.bottom -= bgt.dip2px(activity, 4.0f);
        Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 4.0f));
        if (a == null) {
            bVar.close();
        } else {
            bVar.nB(4).a(a, 5, rect.left, rect.top).s(kd(4), 33280, bgt.dip2px(activity, 20.0f), 0).a(new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bam$QBwK7OX0KatyWkjbdTvlsKI1IuQ
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                    bam.m(activity, bVar2);
                }
            });
        }
    }

    public static void m(@NonNull Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        View findViewById = activity.findViewById(bak.i.navigation).findViewById(bak.i.navigation_bangumi_follow);
        Drawable cb = bhv.cb(findViewById);
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        if (cb == null) {
            bVar.close();
        } else {
            bVar.nB(5).a(cb, 9, rect.left, com.mimikko.mimikkoui.task.h.Z(activity) - rect.bottom).r(bak.h.guide_task_arrow_to_bottom, 16448, 0, 0).s(kd(5), 16448, 0, 0).a(null);
        }
    }

    public static void d(@NonNull final Activity activity, @NonNull final Fragment fragment) {
        if (com.mimikko.mimikkoui.task.b.asG().a(bXR, 6)) {
            bgl.d(TAG, "checkAndTipTaskStep6: ");
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            if (fragment.getView() == null || c == null) {
                return;
            }
            View findViewById = fragment.getView().findViewById(bak.i.tab_layout);
            Rect rect = new Rect();
            findViewById.getGlobalVisibleRect(rect);
            rect.top += bgt.dip2px(activity, 4.0f);
            rect.bottom -= bgt.dip2px(activity, 4.0f);
            Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect, 0);
            if (a == null) {
                return;
            }
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(6).a(a, 5, rect.left, rect.top).s(kd(6), 132, 0, bgt.dip2px(activity, 20.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bam$hMz7OlIWxavTvq1Z9la7t4v2atY
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                    bam.a(activity, fragment, bVar);
                }
            });
        }
    }

    public static void a(@NonNull final Activity activity, @NonNull Fragment fragment, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        if (fragment.getView() == null) {
            return;
        }
        bgl.d(TAG, "checkAndTipTaskStep7: ");
        View findViewById = fragment.getView().findViewById(bak.i.home);
        if (findViewById == null) {
            return;
        }
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        rect.inset(bgt.dip2px(activity, 6.0f), bgt.dip2px(activity, 6.0f));
        Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 8.0f));
        if (a == null) {
            return;
        }
        bVar.nB(7).nE(8).a(a, 5, rect.left, rect.top).s(kd(7), 1152, 0, bgt.dip2px(activity, 15.0f)).asW().a(new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bam$BtOFMT_NhGNfEVABTTzgJJz7IXY
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                bam.n(activity, bVar2, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void n(Activity activity, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        com.mimikko.mimikkoui.task.h.a(activity, bXR);
    }
}
