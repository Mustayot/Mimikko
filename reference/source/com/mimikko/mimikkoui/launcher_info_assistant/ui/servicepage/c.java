package com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage;

import android.app.Activity;
import android.content.Context;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;
import def.bak;
import def.bgl;
import def.bgo;
import def.bgt;
import def.bgz;
import def.bhv;
import java.util.Iterator;

/* compiled from: ServiceEntryTaskUtils.java */
/* loaded from: classes2.dex */
public class c {
    private static final String TAG = "ServiceEntryTaskUtils";
    public static final TaskType[] cwP = {TaskType.CHECK_IN, TaskType.MY_SERVANT, TaskType.STORE, TaskType.CUSTOM_SKIN};
    public static final TaskType[] cwQ = {TaskType.SCHEDULE, TaskType.BANGUMI, TaskType.WALLPAPER, TaskType.NEWS};
    private static final TaskType cwR = TaskType.AMWAY_DAILY;

    public static void d(@NonNull Context context, @NonNull ViewGroup viewGroup) {
        for (TaskType taskType : cwP) {
            if (a(context, taskType, (View) viewGroup)) {
                return;
            }
        }
        for (TaskType taskType2 : cwQ) {
            if (b(context, taskType2, viewGroup)) {
                return;
            }
        }
        if (!a(context, cwR, viewGroup) && e(context, viewGroup)) {
        }
    }

    private static boolean a(Context context, TaskType taskType, ViewGroup viewGroup) {
        boolean a = com.mimikko.mimikkoui.task.b.asG().a(taskType, 1);
        if (a) {
            TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(taskType);
            if (c == null) {
                return false;
            }
            new com.mimikko.mimikkoui.task.ui.b(context, c).nB(1).q(bak.h.guide_imge_click, 48, 0, 0).s(bak.o.guide_tip_amway_01, 144, 0, bgt.dip2px(context, 20.0f)).aa((Activity) context);
        }
        return a;
    }

    private static boolean b(@NonNull Context context, @NonNull TaskType taskType, @NonNull ViewGroup viewGroup) {
        if (!com.mimikko.mimikkoui.task.b.asG().a(taskType, 1)) {
            return false;
        }
        TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(taskType);
        bgl.d(TAG, "checkQuickEntryGuide " + c);
        if (c == null) {
            return false;
        }
        final int[] a = a(taskType);
        com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar = (com.mimikko.mimikkoui.launcher_info_assistent.providers.b) bgz.a((Iterable) b.eL(context).lY(2).eg(context), new bgz.a() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage.-$$Lambda$c$7wcxYnmJ7tlRGI4Ly3qcoGVzUpc
            @Override // def.bgz.a
            public final boolean filter(Iterator it, Object obj) {
                boolean a2;
                a2 = c.a(a, it, (com.mimikko.mimikkoui.launcher_info_assistent.providers.b) obj);
                return a2;
            }
        });
        if (bVar == null) {
            throw new RuntimeException("checkQuickEntryTaskGuide can not found task'model task=" + taskType);
        }
        View inflate = LayoutInflater.from(context).inflate(bak.l.item_service_card_quick_menu, viewGroup, false);
        TextView textView = (TextView) inflate.findViewById(bak.i.icon_title);
        textView.setText(bVar.title);
        textView.setCompoundDrawablesWithIntrinsicBounds(bgo.getDrawable(context, bVar.iconResId), (Drawable) null, (Drawable) null, (Drawable) null);
        inflate.measure(View.MeasureSpec.makeMeasureSpec((((viewGroup.getWidth() - viewGroup.getPaddingLeft()) - viewGroup.getPaddingRight()) - bgt.dip2px(context, 6.0f)) / 2, 1073741824), View.MeasureSpec.makeMeasureSpec(inflate.getLayoutParams().height, 1073741824));
        inflate.layout(0, 0, inflate.getMeasuredWidth(), inflate.getMeasuredHeight());
        Drawable cb = bhv.cb(inflate);
        int measuredHeight = (inflate.getMeasuredHeight() * 3) / 5;
        new com.mimikko.mimikkoui.task.ui.b(context, c).nB(1).a(cb, 48, 0, 0).r(bak.h.guide_imge_click, 4608, -measuredHeight, measuredHeight).s(a[1], 144, 0, bgt.dip2px(context, 20.0f)).aa((Activity) context);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(int[] iArr, Iterator it, com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar) {
        return bVar.subType == iArr[0];
    }

    private static int[] a(@NonNull TaskType taskType) {
        if (taskType == TaskType.SCHEDULE) {
            return new int[]{3, bak.o.guide_tip_schedule_01};
        }
        if (taskType == TaskType.BANGUMI) {
            return new int[]{2, bak.o.guide_tip_bangumi_01};
        }
        if (taskType == TaskType.WALLPAPER) {
            return new int[]{1, bak.o.guide_tip_wallpaper_01};
        }
        if (taskType == TaskType.NEWS) {
            return new int[]{0, bak.o.guide_tip_news_01};
        }
        throw new IllegalStateException("getQuickEntryResIds, task=" + taskType);
    }

    private static boolean a(@NonNull Context context, @NonNull TaskType taskType, @NonNull View view) {
        if (!com.mimikko.mimikkoui.task.b.asG().a(taskType, 1)) {
            return false;
        }
        TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(taskType);
        bgl.d(TAG, "checkMainCardEntry " + c);
        if (c == null) {
            return false;
        }
        int[] b = b(taskType);
        TextView textView = (TextView) view.findViewById(b[0]);
        Drawable cb = bhv.cb(textView);
        if (cb == null) {
            return false;
        }
        Rect rect = new Rect();
        textView.getGlobalVisibleRect(rect);
        new com.mimikko.mimikkoui.task.ui.b(context, c).nB(1).a(cb, 5, rect.left, rect.top).r(bak.h.guide_imge_click, 16512, 0, -bgt.dip2px(context, 4.0f)).s(b[1], 16512, 0, bgt.dip2px(context, 20.0f)).aa((Activity) context);
        return true;
    }

    private static int[] b(@NonNull TaskType taskType) {
        if (taskType == TaskType.CHECK_IN) {
            return new int[]{bak.i.notice_sign, bak.o.guide_tip_check_in_01};
        }
        if (taskType == TaskType.MY_SERVANT) {
            return new int[]{bak.i.my_assistant, bak.o.guide_tip_my_servant_01};
        }
        if (taskType == TaskType.STORE) {
            return new int[]{bak.i.shop, bak.o.guide_tip_store_01};
        }
        if (taskType == TaskType.CUSTOM_SKIN) {
            return new int[]{bak.i.custom_skin, bak.o.guide_tip_custom_skin_01};
        }
        throw new IllegalStateException("getMainCardTargetResId, task=" + taskType);
    }

    private static boolean e(@NonNull Context context, @NonNull ViewGroup viewGroup) {
        View findViewById;
        Drawable cb;
        if (!com.mimikko.mimikkoui.task.b.asG().a(TaskType.USER_CENTER, 1)) {
            return false;
        }
        TaskEvent c = com.mimikko.mimikkoui.task.b.asG().c(TaskType.USER_CENTER);
        bgl.d(TAG, "checkAndTipUserCenterTask " + c);
        if (c == null || (cb = bhv.cb((findViewById = viewGroup.findViewById(bak.i.avatar)))) == null) {
            return false;
        }
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        new com.mimikko.mimikkoui.task.ui.b(context, c).nB(1).a(cb, 5, rect.left, rect.top).r(bak.h.guide_imge_click, 16512, 0, -bgt.dip2px(context, 4.0f)).s(bak.o.guide_tip_user_center_01, 16512, 0, bgt.dip2px(context, 20.0f)).aa((Activity) context);
        return true;
    }
}
