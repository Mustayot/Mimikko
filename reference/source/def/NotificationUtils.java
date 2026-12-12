/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkp
 * 原始类名 : NotificationUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.support.annotation.NonNull;
import android.support.v4.app.NotificationCompat;
import android.support.v4.internal.view.SupportMenu;
import com.mimikko.mimikkoui.schedule_library.utils.AlarmReceiverContract;
import com.mimikko.schedule.c;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

/* compiled from: NotificationUtils.java */
/* loaded from: classes3.dex */
public class NotificationUtils {
    private static final String TAG = "NotificationUtils";
    public static final String ddA = "delay_schedule_id";
    public static final int ddB = 300000;
    public static final String ddC = "delay_schedule_doc";
    public static final Set<Integer> ddD = new HashSet();
    private static boolean ddE = false;
    public static final String ddy = "NOTICE_ID";
    private static final String ddz = "notification_channel";

    private static String cJ(long j) {
        return new SimpleDateFormat("HH:mm", Locale.getDefault()).format(new Date(j));
    }

    public static void Q(@NonNull Context context, int i) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager != null) {
            notificationManager.cancel(300000 + i);
            ddD.remove(Integer.valueOf(i));
        } else {
            bjm.e(TAG, "clearDelayNotification... NotificationManager is null");
        }
    }

    public static void a(Context context, long j, String str, long j2) {
        bjm.d(TAG, "delayAlarmNotification SCHEDULE_ID is " + j + ", doc=" + str + ", time=" + bgs.cA(j2));
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (Build.VERSION.SDK_INT >= 26 && !ddE) {
            ddE = true;
            NotificationChannel notificationChannel = new NotificationChannel(ddz, context.getString(c.m.channel_name), 4);
            notificationChannel.setDescription(context.getString(c.m.channel_description));
            notificationChannel.setLightColor(SupportMenu.CATEGORY_MASK);
            notificationManager.createNotificationChannel(notificationChannel);
        }
        int i = (int) (300000 + j);
        Intent intent = new Intent();
        intent.setPackage(context.getPackageName());
        intent.setAction(AlarmReceiverContract.ACTION_DELAY_ALARM_CLEAR_NOTIFICATION);
        intent.putExtra(ddA, j);
        intent.putExtra(ddC, str);
        notificationManager.notify(i, new NotificationCompat.Builder(context, ddz).setContentTitle(context.getString(c.m.schedule_clock)).setSmallIcon(Build.VERSION.SDK_INT >= 21 ? c.h.ic_new_chick_20 : c.h.i_mimikkoui_push).setContentText(String.format(context.getString(c.m.schedule_clock_delay), cJ(j2)) + ", " + context.getString(c.m.schedule_clock_close_this_schedule)).setContentIntent(PendingIntent.getBroadcast(context, 1, intent, 134217728)).setPriority(2).setOngoing(true).setAutoCancel(false).build());
        ddD.add(Integer.valueOf((int) j));
    }

    public static boolean oA(int i) {
        return ddD.contains(Integer.valueOf(i));
    }
}
