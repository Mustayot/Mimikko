/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkr
 * 原始类名 : Utils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Point;
import android.media.RingtoneManager;
import android.net.Uri;
import android.os.Build;
import android.support.annotation.ColorInt;
import android.support.annotation.DrawableRes;
import android.support.annotation.IdRes;
import android.support.annotation.NonNull;
import android.support.annotation.RequiresApi;
import android.support.v4.content.ContextCompat;
import android.text.TextUtils;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import com.aigestudio.wheelpicker.WheelPicker;
import com.aigestudio.wheelpicker.widgets.WheelDatePicker;
import com.mimikko.mimikkoui.schedule_library.beans.models.ScheduleEntity;
import com.mimikko.mimikkoui.schedule_library.enums.RingType;
import com.mimikko.mimikkoui.schedule_library.strucs.AlarmBundle;
import com.mimikko.mimikkoui.schedule_library.utils.ScheduleUtils;
import com.mimikko.mimikkoui.servant_library.enums.StreamType;
import com.mimikko.mimikkoui.servant_service.MediaInfo;
import com.mimikko.schedule.c;
import def.PromptDialog;
import def.Utils;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/* compiled from: Utils.java */
/* loaded from: classes3.dex */
public class Utils {
    private static final String TAG = "Schedule#Utils";
    private static final int dcd = 7;
    private static final int ddH = 24;
    private static final int ddI = 60;
    public static final List<String> ddF = Arrays.asList("助手语音", "默认铃声", "本地音乐", "仅震动");
    private static final String[] ddG = {"日", "一", "二", "三", "四", "五", "六"};
    private static RingType ddJ = RingType.SERVANT;
    private static Point ddK = new Point();

    /* compiled from: Utils.java */
    public interface R {
        void mediaChanged(int i);
    }

    /* compiled from: Utils.java */
    public interface ArchTaskExecutor {
        void timeChanged(int i, int i2);
    }

    @RequiresApi(api = 23)
    public static void gS(@NonNull final Context context) {
        new PromptDialog.a(context).nM(c.m.schedule_hint).nO(c.m.tip_battery_optimizations).a(c.m.ok, new DialogInterface.OnClickListener() { // from class: def.-$$Lambda$bkr$rMAhOg0f8Hpq1TvOA_rWrZpGOUg
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                bkr.d(context, dialogInterface, i);
            }
        }).b(c.m.cancel, (DialogInterface.OnClickListener) null).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void d(Context context, DialogInterface dialogInterface, int i) {
        Intent intent = new Intent("android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS");
        intent.setData(Uri.parse("package:" + context.getPackageName()));
        com.mimikko.common.utils.b.g(context, intent);
        dialogInterface.dismiss();
    }

    public static View a(Context context, RingType ringType, final a aVar) {
        ddJ = ringType;
        View inflate = LayoutInflater.from(context).inflate(c.l.view_single_wheel_picker, (ViewGroup) null);
        WheelPicker wheelPicker = (WheelPicker) inflate.findViewById(c.i.schedule_single_picker);
        wheelPicker.setData(ddF);
        wheelPicker.setSelectedItemPosition(ringType.getType());
        wheelPicker.setOnItemSelectedListener(new WheelPicker.a() { // from class: def.-$$Lambda$bkr$Ajdh4IZN8vdZ3429SIZMXjbNn0c
            @Override // com.aigestudio.wheelpicker.WheelPicker.a
            public final void onItemSelected(WheelPicker wheelPicker2, Object obj, int i) {
                bkr.a(bkr.a.this, wheelPicker2, obj, i);
            }
        });
        return inflate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(a aVar, WheelPicker wheelPicker, Object obj, int i) {
        aVar.mediaChanged(i);
        ddJ = RingType.values()[i];
    }

    public static RingType axf() {
        return ddJ;
    }

    public static View a(Context context, int i, int i2, final b bVar) {
        ddK.x = i;
        ddK.y = i2;
        View inflate = LayoutInflater.from(context).inflate(c.l.view_double_wheel_pickers, (ViewGroup) null);
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (int i3 = 0; i3 < 24; i3++) {
            arrayList.add(oB(i3));
        }
        for (int i4 = 0; i4 < 60; i4++) {
            arrayList2.add(oB(i4));
        }
        final WheelPicker wheelPicker = (WheelPicker) inflate.findViewById(c.i.schedule_left_picker);
        final WheelPicker wheelPicker2 = (WheelPicker) inflate.findViewById(c.i.schedule_right_picker);
        wheelPicker.setData(arrayList);
        wheelPicker.setSelectedItemPosition(i);
        wheelPicker2.setData(arrayList2);
        wheelPicker2.setSelectedItemPosition(i2);
        wheelPicker.setOnItemSelectedListener(new WheelPicker.a() { // from class: def.-$$Lambda$bkr$bm5pTzHZT1sJcEIJ8mBUQMUaBxM
            @Override // com.aigestudio.wheelpicker.WheelPicker.a
            public final void onItemSelected(WheelPicker wheelPicker3, Object obj, int i5) {
                bkr.b(bkr.b.this, wheelPicker, wheelPicker2, wheelPicker3, obj, i5);
            }
        });
        wheelPicker2.setOnItemSelectedListener(new WheelPicker.a() { // from class: def.-$$Lambda$bkr$flzNQA1u6ptHNoh81Sw8xCHlxHg
            @Override // com.aigestudio.wheelpicker.WheelPicker.a
            public final void onItemSelected(WheelPicker wheelPicker3, Object obj, int i5) {
                bkr.a(bkr.b.this, wheelPicker, wheelPicker2, wheelPicker3, obj, i5);
            }
        });
        return inflate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(b bVar, WheelPicker wheelPicker, WheelPicker wheelPicker2, WheelPicker wheelPicker3, Object obj, int i) {
        bVar.timeChanged(wheelPicker.getCurrentItemPosition(), wheelPicker2.getCurrentItemPosition());
        ddK.x = wheelPicker.getCurrentItemPosition();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(b bVar, WheelPicker wheelPicker, WheelPicker wheelPicker2, WheelPicker wheelPicker3, Object obj, int i) {
        bVar.timeChanged(wheelPicker.getCurrentItemPosition(), wheelPicker2.getCurrentItemPosition());
        ddK.y = wheelPicker2.getCurrentItemPosition();
    }

    public static Point axg() {
        return ddK;
    }

    public static WheelDatePicker a(Context context, long j, int i, int i2) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        WheelDatePicker wheelDatePicker = (WheelDatePicker) View.inflate(context, c.l.view_date_wheel, null);
        wheelDatePicker.setCurved(true);
        wheelDatePicker.setItemTextSize((int) ((context.getResources().getDisplayMetrics().density * 16.0f) + 0.5f));
        if (i <= 0) {
            i = 1900;
        }
        if (i2 <= 0) {
            i2 = Calendar.getInstance(Locale.getDefault()).get(1) + 20;
        }
        wheelDatePicker.setYearFrame(i, i2);
        wheelDatePicker.setItemTextColor(ContextCompat.getColor(context, c.f.colorDisable));
        wheelDatePicker.setSelectedYear(calendar.get(1));
        wheelDatePicker.setSelectedMonth(calendar.get(2) + 1);
        wheelDatePicker.setSelectedDay(calendar.get(5));
        wheelDatePicker.setSelectedItemTextColor(ContextCompat.getColor(context, c.f.colorPrimary));
        return wheelDatePicker;
    }

    public static String b(ScheduleEntity scheduleEntity) {
        int repeatWeek = scheduleEntity.getRepeatWeek();
        if (repeatWeek == 0) {
            return "单次";
        }
        if (repeatWeek == ScheduleUtils.WEEKDAY_EVERY_DAY) {
            return "每天";
        }
        if (repeatWeek == ScheduleUtils.WEEKDAY_WORK_DAY) {
            return "工作日";
        }
        StringBuilder sb = new StringBuilder();
        ScheduleUtils.WeekDay[] values = ScheduleUtils.WeekDay.values();
        for (int i = 0; i < values.length; i++) {
            if ((values[i].getMask() & repeatWeek) != 0) {
                sb.append(ddG[i]);
                sb.append(" ");
            }
        }
        return sb.toString();
    }

    public static String oB(int i) {
        return (i < 0 || i > 9) ? String.valueOf(i) : String.format("0%d", Integer.valueOf(i));
    }

    public static SparseArray<Calendar> j(Calendar calendar) {
        SparseArray<Calendar> sparseArray = new SparseArray<>(7);
        int i = calendar.get(7) - 1;
        for (int i2 = 0; i2 < 7; i2++) {
            if (i == i2) {
                sparseArray.put(i2, calendar);
            } else if (i > i2) {
                Calendar calendar2 = Calendar.getInstance(Locale.getDefault());
                calendar2.setTime(calendar.getTime());
                calendar2.set(6, calendar.get(6) - (i - i2));
                sparseArray.put(i2, calendar2);
            } else {
                Calendar calendar3 = Calendar.getInstance(Locale.getDefault());
                calendar3.setTime(calendar.getTime());
                calendar3.set(6, calendar.get(6) + (i2 - i));
                sparseArray.put(i2, calendar3);
            }
        }
        sparseArray.setValueAt(0, k(sparseArray.get(0)));
        sparseArray.setValueAt(6, l(sparseArray.get(6)));
        return sparseArray;
    }

    public static List<Calendar> a(Calendar calendar, int i) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(j(calendar).get(0));
        for (int i2 = 1; i2 < i; i2++) {
            Calendar calendar2 = Calendar.getInstance();
            calendar2.setTime(((Calendar) arrayList.get(i2 - 1)).getTime());
            calendar2.add(6, 1);
            arrayList.add(calendar2);
        }
        return arrayList;
    }

    public static List<ScheduleEntity> a(Calendar calendar, List<ScheduleEntity> list) {
        ArrayList arrayList = new ArrayList();
        for (ScheduleEntity scheduleEntity : list) {
            if (scheduleEntity.getType().isVisible()) {
                if (a(scheduleEntity.getTimeLong(), calendar.getTime())) {
                    arrayList.add(scheduleEntity);
                } else if (scheduleEntity.getType().isRepeat()) {
                    int i = calendar.get(7) - 1;
                    ScheduleUtils.WeekDay[] values = ScheduleUtils.WeekDay.values();
                    if (scheduleEntity.getType().isVisible() && (values[i].getMask() & scheduleEntity.getRepeatWeek()) > 0) {
                        arrayList.add(scheduleEntity);
                    }
                }
            }
        }
        return arrayList;
    }

    public static Calendar k(Calendar calendar) {
        Calendar calendar2 = Calendar.getInstance(Locale.getDefault());
        calendar2.setTime(calendar.getTime());
        calendar2.set(11, 0);
        calendar2.set(12, 0);
        calendar2.set(13, 0);
        calendar2.set(14, 0);
        return calendar2;
    }

    public static Calendar l(Calendar calendar) {
        Calendar calendar2 = Calendar.getInstance(Locale.getDefault());
        calendar2.setTime(calendar.getTime());
        calendar2.set(11, 23);
        calendar2.set(12, 59);
        calendar2.set(13, 59);
        calendar2.set(14, gs.Rz);
        return calendar2;
    }

    public static boolean a(long j, Date date) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        Calendar calendar2 = Calendar.getInstance();
        calendar2.setTime(date);
        return f(calendar, calendar2);
    }

    public static boolean f(Calendar calendar, Calendar calendar2) {
        return calendar.get(0) == calendar2.get(0) && calendar.get(1) == calendar2.get(1) && calendar.get(6) == calendar2.get(6);
    }

    public static String m(Calendar calendar) {
        return (String) Arrays.asList("周日", "周一", "周二", "周三", "周四", "周五", "周六").get(calendar.get(7) - 1);
    }

    /* JADX WARN: Code restructure failed: missing block: B:20:0x0064, code lost:
    
        if (r6.getType().isVisible() != false) goto L19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0066, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void a(Context context, boolean z, AlarmBundle alarmBundle) {
        Uri defaultUri;
        try {
            if (alarmBundle.getRingType() == RingType.VIBRATE) {
                return;
            }
            if (alarmBundle.getRingType() != RingType.CUSTOM && alarmBundle.getRingType() != RingType.DEFAULT && !z) {
                if (alarmBundle.getType().getAction().equals(beo.cMt)) {
                    com.mimikko.mimikkoui.servant_library.utils.b.doOrder(context, alarmBundle.getType().getAction(), StreamType.STREAM_MUSIC.getType(), com.mimikko.mimikkoui.servant_library.utils.b.asB());
                    return;
                } else {
                    com.mimikko.mimikkoui.servant_library.utils.b.doOrder(context, alarmBundle.getType().getAction(), StreamType.STREAM_ALARM.getType(), com.mimikko.mimikkoui.servant_library.utils.b.asB());
                    return;
                }
            }
            String str = null;
            if (alarmBundle.getRingType() == RingType.CUSTOM && bgw.ih(alarmBundle.getCustomAudio())) {
                String customAudio = alarmBundle.getCustomAudio();
                if (bgw.ih(customAudio)) {
                    str = customAudio;
                } else {
                    bgl.e("Schedule", "handlerSchedule audioSource is not exist audioSource=" + customAudio);
                }
            }
            if (!bgw.ih(str) && (defaultUri = RingtoneManager.getDefaultUri(4)) != null) {
                str = defaultUri.toString();
            }
            if (!TextUtils.isEmpty(str)) {
                com.mimikko.mimikkoui.servant_library.utils.b.playSound(context, new MediaInfo(str, StreamType.STREAM_ALARM.getType(), true, false));
                return;
            }
            bgl.e(TAG, "handlerSchedule audioSource is not exist AlarmBundle=" + alarmBundle);
        } catch (Exception e) {
            bgl.e(TAG, "handlerSchedule", e);
        }
    }

    public static Comparator<ScheduleEntity> axh() {
        return new Comparator() { // from class: def.-$$Lambda$bkr$R0-Lsa8KMWmmp9uBJAXG2TBMVxo
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int a2;
                a2 = bkr.a((ScheduleEntity) obj, (ScheduleEntity) obj2);
                return a2;
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ int a(ScheduleEntity scheduleEntity, ScheduleEntity scheduleEntity2) {
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar.setTimeInMillis(scheduleEntity.getTimeLong());
        calendar2.setTimeInMillis(scheduleEntity2.getTimeLong());
        int i = (calendar.get(11) * 100) + calendar.get(12);
        int i2 = (calendar2.get(11) * 100) + calendar2.get(12);
        boolean isEnabled = scheduleEntity.isEnabled();
        boolean isEnabled2 = scheduleEntity2.isEnabled();
        int i3 = (!isEnabled || isEnabled2) ? (isEnabled || !isEnabled2) ? 0 : 1 : -1;
        return i3 == 0 ? i > i2 ? 1 : -1 : i3;
    }

    public static void b(Activity activity, @ColorInt int i, @ColorInt int i2) {
        boolean avd = bja.auY().avd();
        if (Build.VERSION.SDK_INT >= 21) {
            Window window = activity.getWindow();
            window.clearFlags(67108864);
            window.addFlags(Integer.MIN_VALUE);
            if (!avd) {
                i = i2;
            }
            window.setStatusBarColor(i);
        }
    }

    public static void a(final Activity activity, String str, @IdRes int i, @DrawableRes int i2, final int i3) {
        SharedPreferences gI = bjo.gI(activity);
        if (gI.getBoolean(str, false)) {
            return;
        }
        b(activity, ContextCompat.getColor(activity, c.f.hot_area_main_color_theme), ContextCompat.getColor(activity, c.f.hot_area_main_color));
        final FrameLayout frameLayout = (FrameLayout) activity.findViewById(i);
        final View inflate = View.inflate(activity, c.l.view_schedule_hot_area, null);
        inflate.setBackground(ContextCompat.getDrawable(activity, i2));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.setMargins(layoutParams.leftMargin, bhm.fn(activity), layoutParams.rightMargin, layoutParams.bottomMargin);
        inflate.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$bkr$T11rJmcszUSucEiXnV03oRLwazI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                bkr.a(activity, i3, frameLayout, inflate, view);
            }
        });
        frameLayout.addView(inflate, layoutParams);
        gI.edit().putBoolean(str, true).apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(Activity activity, int i, FrameLayout frameLayout, View view, View view2) {
        b(activity, ContextCompat.getColor(activity, i), ContextCompat.getColor(activity, c.f.colorPrimary));
        frameLayout.removeView(view);
    }
}
