/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkq
 * 原始类名 : ScheduleTaskUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.v4.content.ContextCompat;
import android.view.View;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;
import com.mimikko.mimikkoui.task.ui.a;
import com.mimikko.schedule.c;
import java.util.ArrayList;

/* compiled from: ScheduleTaskUtils.java */
/* loaded from: classes3.dex */
public class ScheduleTaskUtils {
    private static final TaskType bXR = TaskType.SCHEDULE;

    public static boolean ak(@NonNull final Activity activity) {
        boolean a = com.mimikko.mimikkoui.task.b.asG().a(bXR, 2);
        if (a) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            Drawable drawable = activity.getResources().getDrawable(c.h.guide_task_image_favorite);
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(2).a(drawable, 20, 0, bhk.go(activity) - drawable.getIntrinsicHeight()).s(c.m.guide_tip_schedule_02, 144, 0, bgt.dip2px(activity, 20.0f)).asW().a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bkq$NKlmiIu1uxdrOVrnhsyuY7ZWyMw
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                    bkq.f(activity, i);
                }
            });
        }
        return a;
    }

    public static boolean f(@NonNull final Activity activity, @NonNull int i) {
        TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
        if (c == null) {
            return false;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(ContextCompat.getDrawable(activity, c.h.task_schedule_step_001));
        arrayList.add(ContextCompat.getDrawable(activity, c.h.task_schedule_step_002));
        arrayList.add(ContextCompat.getDrawable(activity, c.h.task_schedule_step_003));
        new R.C0076a(activity, c).bh(arrayList).nA(i).asV().a(activity, new R.b() { // from class: def.-$$Lambda$bkq$UVBuU0gHrdTnjf1D2tnO4ww3ZuA
            @Override // com.mimikko.mimikkoui.task.ui.a.b
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.a aVar, int i2) {
                bkq.a(activity, aVar, i2);
            }
        });
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(Activity activity, com.mimikko.mimikkoui.task.ui.a aVar, int i) {
        aVar.close();
        g(activity, i);
    }

    public static boolean g(@NonNull Activity activity, @NonNull int i) {
        TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
        if (c == null) {
            return false;
        }
        int[] iArr = new int[2];
        View findViewById = activity.findViewById(c.i.fab_new_schedule_task);
        findViewById.getLocationOnScreen(iArr);
        Drawable cb = bhv.cb(findViewById);
        if (cb == null) {
            return false;
        }
        new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(i).a(cb, 9, iArr[0], (com.mimikko.mimikkoui.task.h.Z(activity) - findViewById.getHeight()) - iArr[1]).s(c.m.guide_tip_schedule_06, 66, 0, bgt.dip2px(activity, 20.0f)).aa(activity);
        return true;
    }

    public static boolean b(@NonNull final Activity activity, @NonNull View view) {
        boolean a = com.mimikko.mimikkoui.task.b.asG().a(bXR, 7);
        if (a) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(bXR);
            if (c == null) {
                return false;
            }
            Rect rect = new Rect();
            view.getGlobalVisibleRect(rect);
            Drawable a2 = com.mimikko.mimikkoui.task.h.a(activity, rect);
            if (a2 == null) {
                return false;
            }
            new com.mimikko.mimikkoui.task.ui.b(activity, c).nB(7).a(a2, 5, rect.left, rect.top).s(c.m.guide_tip_schedule_07, 20, 0, bhm.fn(activity)).asW().a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bkq$qXu6HUD5LBgtkVLTm9wr3rFNIb8
                @Override // com.mimikko.mimikkoui.task.ui.d
                public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                    bkq.q(activity, bVar, i);
                }
            });
        }
        return a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void q(Activity activity, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        com.mimikko.mimikkoui.task.h.a(activity, bXR);
    }

    public static boolean al(@NonNull final Activity activity) {
        boolean a = com.mimikko.mimikkoui.task.b.asG().a(TaskType.GUIDE_SCHEDULE_BIRTHDAY, 1);
        if (a) {
            final TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(TaskType.GUIDE_SCHEDULE_BIRTHDAY);
            if (c == null) {
                return false;
            }
            activity.getWindow().getDecorView().post(new Runnable() { // from class: def.-$$Lambda$bkq$LAGA49WN-ERGek2XeNm8EteYB7s
                @Override // java.lang.Runnable
                public final void run() {
                    bkq.a(activity, c);
                }
            });
        }
        return a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void a(@NonNull final Activity activity, TaskEvent taskEvent) {
        Rect rect = new Rect();
        activity.findViewById(c.i.schedule_content_panel).getGlobalVisibleRect(rect);
        rect.bottom = rect.top;
        rect.left = 0;
        rect.top = 0;
        Drawable a = com.mimikko.mimikkoui.task.h.a(activity, rect, 0);
        if (a == null) {
            return;
        }
        new com.mimikko.mimikkoui.task.ui.b(activity, taskEvent).nB(1).eB(false).a(a, 5, rect.left, rect.top).s(c.m.guide_tip_guide_schedule_birthday, 144, 0, 0).asW().a(activity, new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bkq$YqoIvNZDwlQ-JUl-HJHuoyqHUL0
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                bkq.p(activity, bVar, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void p(Activity activity, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        com.mimikko.mimikkoui.task.b.asG().a(TaskType.GUIDE_SCHEDULE_BIRTHDAY, activity);
    }
}
