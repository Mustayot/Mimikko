/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awd
 * 原始类名 : CheckInTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.app.Dialog;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.design.widget.AppBarLayout;
import android.support.v4.view.GravityCompat;
import android.util.Pair;
import android.view.View;
import com.dd.processbutton.iml.ActionProcessButton;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;
import def.R;

/* compiled from: CheckInTaskUtils.java */
/* loaded from: classes3.dex */
public class CheckInTaskUtils {
    private static final String TAG = "CheckInTaskUtils";
    private static final int bXS = 1;
    private static final int bXT = 2;
    private static final int bXU = 3;
    private static final int bXV = 4;
    private static final int bXW = 5;
    private static final int bXX = 6;
    private static final int bXY = 7;
    private static final int bXZ = 8;
    private static final int bYa = 9;
    private static final TaskType bXR = TaskType.CHECK_IN;
    private static int bYb = 0;

    private static int kd(int i) {
        switch (i) {
            case 1:
                return auu.m.guide_tip_check_in_01;
            case 2:
                return auu.m.guide_tip_check_in_02;
            case 3:
                return auu.m.guide_tip_check_in_03;
            case 4:
                return auu.m.guide_tip_check_in_04;
            case 5:
                return auu.m.guide_tip_check_in_05;
            case 6:
                return auu.m.guide_tip_check_in_06;
            case 7:
                return auu.m.guide_tip_check_in_07;
            case 8:
                return auu.m.guide_tip_check_in_08;
            case 9:
                return auu.m.guide_tip_check_in_09;
            default:
                throw new IllegalStateException("CheckInTaskUtils getTipTextResId illegal step=" + i);
        }
    }

    public static void a(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        final ActionProcessButton actionProcessButton = (ActionProcessButton) activity.findViewById(auu.i.button_sign);
        Drawable cb = bhv.cb(actionProcessButton);
        if (cb == null) {
            bgl.e(TAG, "tipCheckInStep1 targetDrawable is null");
            return;
        }
        bgl.d(TAG, "updateCheckInStep2: ");
        Rect rect = new Rect();
        actionProcessButton.getGlobalVisibleRect(rect);
        bVar.nB(2).a(cb, 5, rect.left, rect.top).r(auu.h.guide_imge_click, 4608, -bgt.dip2px(activity, 10.0f), -bgt.dip2px(activity, 5.0f)).s(kd(2), avd.bTV, 0, bgt.dip2px(activity, 20.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$awd$eyCqMiL-aZnZtNxkX_qGpkCacvY
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                awd.a(ActionProcessButton.this, activity, bVar2, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(ActionProcessButton actionProcessButton, Activity activity, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        if (!actionProcessButton.isEnabled() && actionProcessButton.getProgress() == 0) {
            a(activity, bVar, false);
        } else {
            bVar.close();
        }
    }

    public static void p(@NonNull Activity activity) {
        TaskEvent c;
        if (!com.mimikko.mimikkoui.task.b.asG().a(bXR, 2) || (c = com.mimikko.mimikkoui.task.b.asG().c(bXR)) == null) {
            return;
        }
        a(activity, new com.mimikko.mimikkoui.task.ui.b(activity, c));
    }

    public static void q(@NonNull Activity activity) {
        com.mimikko.mimikkoui.task.c fK = com.mimikko.mimikkoui.task.b.asG().fK(activity);
        if ((fK instanceof com.mimikko.mimikkoui.task.ui.b) && fK.asL().taskId == bXR.taskId && fK.asL().progress == 2) {
            a(activity, (com.mimikko.mimikkoui.task.ui.b) fK);
        }
    }

    public static boolean a(@NonNull final Activity activity, @Nullable final com.mimikko.mimikkoui.task.ui.b bVar, boolean z) {
        TaskEvent c;
        if ((bVar == null && !com.mimikko.mimikkoui.task.b.asG().a(bXR, 3)) || (c = com.mimikko.mimikkoui.task.b.asG().c(bXR)) == null) {
            return false;
        }
        if (z) {
            AppBarLayout appBarLayout = (AppBarLayout) activity.findViewById(auu.i.appbar);
            appBarLayout.setExpanded(true, false);
            appBarLayout.post(new Runnable() { // from class: def.-$$Lambda$awd$zWv2rBeMXQcE98vTdk_y0yIHuWM
                @Override // java.lang.Runnable
                public final void run() {
                    awd.a(activity, bVar, false);
                }
            });
            return true;
        }
        View findViewById = activity.findViewById(auu.i.item_checkin_card);
        if (bVar == null) {
            bVar = new com.mimikko.mimikkoui.task.ui.b(activity, c);
        }
        bgl.d(TAG, "checkAndTipCheckInStep3: ");
        a(activity, bVar, findViewById, 3, null);
        return true;
    }

    private static void a(@NonNull Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar, @NonNull View view, int i, @Nullable com.mimikko.mimikkoui.task.ui.d dVar) {
        Rect rect = new Rect();
        view.getGlobalVisibleRect(rect);
        rect.top -= bgt.dip2px(activity, 13.0f);
        rect.bottom += bgt.dip2px(activity, 10.0f);
        rect.left += bgt.dip2px(activity, 5.0f);
        rect.right -= bgt.dip2px(activity, 5.0f);
        Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect);
        if (a == null) {
            bVar.close();
            return;
        }
        bVar.nB(i).eC(true).a(a, 5, rect.left, rect.top).s(kd(i), 16512, 0, bgt.dip2px(activity, 20.0f));
        if (i == 5 || i == 6) {
            bVar.a(activity, dVar);
        } else {
            bVar.r(auu.h.guide_imge_click, 16512, 0, -bgt.dip2px(activity, 10.0f)).a(activity, dVar);
        }
    }

    public static void a(@NonNull Activity activity, @NonNull Dialog dialog) {
        TaskEvent c;
        if (!com.mimikko.mimikkoui.task.b.asG().a(bXR, 4) || (c = com.mimikko.mimikkoui.task.b.asG().c(bXR)) == null) {
            return;
        }
        bgl.d(TAG, "checkAndTipCheckInStep4: dialog.type=" + dialog.getWindow().getAttributes().type);
        bYb = 1;
        a(activity, dialog, new com.mimikko.mimikkoui.task.ui.b(activity, c));
    }

    private static void a(@NonNull Activity activity, @NonNull Dialog dialog, com.mimikko.mimikkoui.task.ui.b bVar) {
        if (bYb < 5) {
            b(activity, dialog, bVar);
        }
        Pair<Drawable, Rect> a = com.mimikko.mimikkoui.task.h.a(dialog);
        Rect rect = (Rect) a.second;
        Drawable drawable = (Drawable) a.first;
        bVar.nB(4).c(dialog.getWindow()).a(drawable, 5, rect.left, rect.top).r(auu.h.guide_imge_click, 6, (bhk.gl(activity) - rect.right) - bgt.dip2px(activity, 5.0f), rect.bottom - bgt.dip2px(activity, 40.0f)).s(kd(4), avd.bTV, 0, bgt.dip2px(activity, 20.0f)).aa(activity);
    }

    public static void b(@NonNull final Activity activity, @NonNull final Dialog dialog, final com.mimikko.mimikkoui.task.ui.b bVar) {
        activity.getWindow().getDecorView().postDelayed(new Runnable() { // from class: def.-$$Lambda$awd$ZGTM3Nf7WD242msICixG5ZoUV9s
            @Override // java.lang.Runnable
            public final void run() {
                awd.c(activity, dialog, bVar);
            }
        }, 150L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void c(Activity activity, Dialog dialog, com.mimikko.mimikkoui.task.ui.b bVar) {
        if (activity.isDestroyed() || !dialog.isShowing()) {
            return;
        }
        bYb++;
        a(activity, dialog, bVar);
    }

    public static void c(@NonNull final Activity activity, boolean z) {
        TaskEvent c;
        if (!com.mimikko.mimikkoui.task.b.asG().a(bXR, 5) || (c = com.mimikko.mimikkoui.task.b.asG().c(bXR)) == null) {
            return;
        }
        if (z) {
            AppBarLayout appBarLayout = (AppBarLayout) activity.findViewById(auu.i.appbar);
            appBarLayout.setExpanded(true, false);
            appBarLayout.post(new Runnable() { // from class: def.-$$Lambda$awd$stmeT0h0yOG8EGN-WVZnrlICIaI
                @Override // java.lang.Runnable
                public final void run() {
                    awd.c(activity, false);
                }
            });
        } else {
            bgl.d(TAG, "checkAndTipCheckInStep5: ");
            a(activity, new com.mimikko.mimikkoui.task.ui.b(activity, c), activity.findViewById(auu.i.item_today_bangumi), 5, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$awd$hivK8_c-vQzOQd5rWVsuWNma1EI
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                    awd.b(activity, bVar);
                }
            });
        }
    }

    public static void b(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        bgl.d(TAG, "tipCheckInStep6: ");
        a(activity, bVar, activity.findViewById(auu.i.item_today_game), 6, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$awd$GREH3WnrNNhDHid33nxyT_hPwD4
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                awd.c(activity, bVar2);
            }
        });
    }

    public static void c(@NonNull Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        bgl.d(TAG, "checkAndTipCheckInStep7: ");
        a(activity, bVar, activity.findViewById(auu.i.item_today_retroactive), 7, null);
    }

    public static void d(@NonNull final Activity activity, boolean z) {
        TaskEvent c;
        if (!com.mimikko.mimikkoui.task.b.asG().a(bXR, 8) || (c = com.mimikko.mimikkoui.task.b.asG().c(bXR)) == null) {
            return;
        }
        bgl.d(TAG, "checkAndTipCheckInStep8: ");
        if (z) {
            AppBarLayout appBarLayout = (AppBarLayout) activity.findViewById(auu.i.appbar);
            appBarLayout.setExpanded(true, false);
            appBarLayout.post(new Runnable() { // from class: def.-$$Lambda$awd$JR041QPUJjAtq9Xei-x9jrtJQw8
                @Override // java.lang.Runnable
                public final void run() {
                    awd.d(activity, false);
                }
            });
            return;
        }
        View findViewById = activity.findViewById(auu.i.layout_date_container);
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 4.0f));
        if (a == null) {
            return;
        }
        new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(8).eC(true).a(a, 5, rect.left, rect.top).s(kd(8), 144, 0, bgt.dip2px(activity, 23.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$awd$vFzGZp6TGaqIpW5ez6yJbZrWL6k
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                awd.d(activity, bVar);
            }
        });
    }

    public static void d(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        int i;
        int Z;
        int i2;
        bgl.d(TAG, "tipCheckInStep9: ");
        View findViewById = activity.findViewById(auu.i.introduce_header_container);
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        View findViewById2 = activity.findViewById(auu.i.replenish_sign_rule_container);
        Rect rect2 = new Rect();
        findViewById2.getGlobalVisibleRect(rect2);
        rect.right = rect2.right;
        rect.bottom = rect2.bottom;
        Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 4.0f));
        if (a == null) {
            bVar.close();
            return;
        }
        int gm = bhk.gm(activity);
        int dip2px = bgt.dip2px(activity, 13.0f);
        if (rect.bottom + bgt.dip2px(activity, 70.0f) < gm) {
            i = GravityCompat.RELATIVE_HORIZONTAL_GRAVITY_MASK;
            Z = rect.top;
            i2 = 144;
        } else {
            i = 8388619;
            Z = com.mimikko.mimikkoui.task.h.Z(activity) - rect.bottom;
            i2 = 80;
        }
        bVar.nB(9).a(a, i, rect.left, Z).s(kd(9), i2, 0, dip2px).asW().a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$awd$IbsZixs6pkH7m9IRhWFbYJE6yn8
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i3) {
                awd.a(activity, bVar2, i3);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(Activity activity, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        com.mimikko.mimikkoui.task.h.a(activity, bXR);
    }

    public static void r(@NonNull Activity activity) {
        com.mimikko.mimikkoui.task.h.a(activity, bXR);
    }
}
