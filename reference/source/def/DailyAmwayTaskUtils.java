/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axz
 * 原始类名 : DailyAmwayTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.view.View;
import com.mimikko.mimikkoui.information_feature.c;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;

/* compiled from: DailyAmwayTaskUtils.java */
/* loaded from: classes3.dex */
public class DailyAmwayTaskUtils {
    private static final int bXT = 2;
    private static final int bXU = 3;
    private static final int bXV = 4;
    private static final int bXW = 5;
    public static final TaskType bXR = TaskType.AMWAY_DAILY;
    private static int bYb = 0;

    private static com.mimikko.mimikkoui.task.b ahP() {
        return com.mimikko.mimikkoui.task.b.asG();
    }

    public static boolean x(@NonNull Activity activity) {
        return ahP().a(bXR, 2);
    }

    public static boolean y(@NonNull Activity activity) {
        boolean a = ahP().a(bXR, 2);
        if (a) {
            TaskEvent c = ahP().c(bXR);
            if (c == null || activity.isDestroyed()) {
                return false;
            }
            bYb = 0;
            i(activity, new com.mimikko.mimikkoui.task.ui.b(activity, c));
        }
        return a;
    }

    private static boolean i(@NonNull final Activity activity, com.mimikko.mimikkoui.task.ui.b bVar) {
        Rect rect = new Rect();
        rect.left = 0;
        rect.right = bhk.gl(activity);
        rect.top = 0;
        rect.bottom = bgt.dip2px(activity, 295.0f);
        Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect, 0);
        if (a == null) {
            bVar.close();
            return false;
        }
        z(activity);
        bVar.nB(2).eC(true).a(a, 5, rect.left, rect.top).s(c.o.guide_tip_amway_02, 144, 0, bgt.dip2px(activity, 20.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$axz$9_tMGJn-jTa7-b92YpjEf70NElw
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                axz.j(activity, bVar2);
            }
        });
        return true;
    }

    private static void z(@NonNull final Activity activity) {
        activity.getWindow().getDecorView().postDelayed(new Runnable() { // from class: def.-$$Lambda$axz$WcMXC6b1dxDo5qoJzZpvDoCWCkE
            @Override // java.lang.Runnable
            public final void run() {
                axz.B(activity);
            }
        }, 100L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void B(Activity activity) {
        com.mimikko.mimikkoui.task.c fK = com.mimikko.mimikkoui.task.b.asG().fK(activity);
        if ((fK instanceof com.mimikko.mimikkoui.task.ui.b) && fK.asL().progress == 2 && !activity.isDestroyed()) {
            bYb++;
            if (bYb > 3) {
                return;
            }
            com.mimikko.mimikkoui.task.ui.b bVar = (com.mimikko.mimikkoui.task.ui.b) fK;
            bVar.eD(false);
            i(activity, bVar);
        }
    }

    public static boolean j(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        Rect rect = new Rect();
        rect.right = bhk.gl(activity) - bgt.dip2px(activity, 59.5f);
        rect.left = rect.right - bgt.dip2px(activity, 53.2f);
        rect.top = bgt.dip2px(activity, 300.0f);
        rect.bottom = rect.top + bgt.dip2px(activity, 25.0f);
        bVar.nB(3).a(com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 5.0f)), 5, rect.left, rect.top).s(c.o.guide_tip_amway_03, avd.bTV, 0, bgt.dip2px(activity, 20.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$axz$0FRHrzC4ERzwzG5Fg0BnHpIdJXk
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                axz.k(activity, bVar2);
            }
        });
        return true;
    }

    public static boolean k(@NonNull final Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        Rect rect = new Rect();
        rect.right = bhk.gl(activity) - bgt.dip2px(activity, 5.0f);
        rect.left = rect.right - bgt.dip2px(activity, 53.2f);
        rect.top = bgt.dip2px(activity, 300.0f);
        rect.bottom = rect.top + bgt.dip2px(activity, 25.0f);
        bVar.nB(4).a(com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 5.0f)), 5, rect.left, rect.top).s(c.o.guide_tip_amway_04, avd.bTV, 0, bgt.dip2px(activity, 20.0f)).a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$axz$mkKOFaaoMnOgOoePLNgk-5RfyDg
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar2, int i) {
                axz.l(activity, bVar2);
            }
        });
        return true;
    }

    public static boolean l(@NonNull Activity activity, @NonNull com.mimikko.mimikkoui.task.ui.b bVar) {
        View findViewById = activity.findViewById(c.i.right_picture);
        if (findViewById == null) {
            return false;
        }
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        rect.inset(bgt.dip2px(activity, 5.0f), bgt.dip2px(activity, 5.0f));
        bVar.nB(5).a(com.mimikko.mimikkoui.task.h.a(activity, rect, bgt.dip2px(activity, 5.0f)), 5, rect.left, rect.top).r(c.h.guide_imge_click, 16512, 0, -bgt.dip2px(activity, 8.0f)).s(c.o.guide_tip_amway_05, avd.bTV, 0, bgt.dip2px(activity, 20.0f)).asW().nE(128).aa(activity);
        return true;
    }

    public static void A(@NonNull Activity activity) {
        com.mimikko.mimikkoui.task.h.a(activity, bXR);
    }
}
