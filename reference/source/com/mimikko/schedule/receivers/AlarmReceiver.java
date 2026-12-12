package com.mimikko.schedule.receivers;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.support.annotation.NonNull;
import com.mimikko.common.utils.b;
import com.mimikko.common.utils.i;
import com.mimikko.mimikkoui.schedule_library.beans.models.ScheduleEntity;
import com.mimikko.mimikkoui.schedule_library.strucs.AlarmBundle;
import com.mimikko.mimikkoui.schedule_library.utils.AlarmReceiverContract;
import com.mimikko.mimikkoui.schedule_library.utils.ScheduleUtils;
import com.mimikko.mimikkoui.servant_library.utils.d;
import com.mimikko.schedule.activity.AlarmScreenActivity;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.bgl;
import def.bhp;
import def.bjm;
import def.bkp;
import def.bkr;
import def.bks;
import def.bra;
import def.brc;
import io.requery.meta.n;
import io.requery.v;
import java.util.Calendar;

/* loaded from: classes2.dex */
public class AlarmReceiver extends BroadcastReceiver {
    public static final String EXTRA_DOC = "extra_doc";
    public static final String EXTRA_SCHEDULE_ID = "extra_schedule_id";
    private static final String TAG = "AlarmReceiver";
    public static final int ddw = 10;
    private Runnable ddx = new Runnable() { // from class: com.mimikko.schedule.receivers.-$$Lambda$SV9RBKvMWgQVrkI_dBFaEhMRonY
        @Override // java.lang.Runnable
        public final void run() {
            bks.axi();
        }
    };

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        bra<v> scheduleDataStore;
        ScheduleEntity scheduleEntity;
        String action = intent.getAction();
        if (action == null) {
        }
        bgl.d(TAG, "AlarmReceiver onReceive, action=" + action);
        char c = 65535;
        int hashCode = action.hashCode();
        if (hashCode != -2026015425) {
            if (hashCode != -917760867) {
                if (hashCode != 540029577) {
                    if (hashCode == 1866993275 && action.equals(AlarmReceiverContract.ACTION_ALARM)) {
                        c = 0;
                    }
                } else if (action.equals(AlarmReceiverContract.ACTION_CLEAR_ALARM)) {
                    c = 2;
                }
            } else if (action.equals(AlarmReceiverContract.ACTION_DELAY_ALARM_CLEAR_NOTIFICATION)) {
                c = 3;
            }
        } else if (action.equals(AlarmReceiverContract.ACTION_DELAY_ALARM)) {
            c = 1;
        }
        switch (c) {
            case 0:
                long longExtra = intent.getLongExtra("extra_schedule_id", -1L);
                String stringExtra = intent.getStringExtra("extra_doc");
                bjm.i(TAG, "receiver alarm broadcast. long=" + longExtra + ", doc=" + stringExtra);
                if (longExtra >= 0) {
                    bkp.Q(context, (int) longExtra);
                    bhp.G(this.ddx);
                    bks.gT(context);
                    b(context, longExtra, stringExtra);
                    bhp.d(this.ddx, 90000L);
                    break;
                }
                break;
            case 1:
                Long valueOf = Long.valueOf(intent.getLongExtra("extra_schedule_id", -1L));
                if (valueOf.longValue() >= 0 && (scheduleDataStore = ScheduleUtils.getScheduleDataStore(context)) != null && (scheduleEntity = (ScheduleEntity) scheduleDataStore.j(ScheduleEntity.class, (Class) valueOf).blockingGet()) != null) {
                    bjm.d(TAG, "onReceive ACTION_DELAY_ALARM scheduleEntity1=" + scheduleEntity);
                    context.sendBroadcast(new Intent(AlarmScreenActivity.dbS));
                    i.XS();
                    if (ScheduleUtils.setupAlarmByScheduleDelay(context, scheduleEntity, 10)) {
                        Calendar calendar = Calendar.getInstance();
                        calendar.add(12, 10);
                        bkp.a(context, scheduleEntity.getId().longValue(), scheduleEntity.getDoc(), calendar.getTimeInMillis());
                        break;
                    }
                }
                break;
            case 2:
                bgl.d(TAG, "onReceive ACTION_CLEAR_ALARM...");
                context.sendBroadcast(new Intent(AlarmScreenActivity.dbS));
                i.XS();
                break;
            case 3:
                int longExtra2 = (int) intent.getLongExtra(bkp.ddA, -1L);
                bgl.d(TAG, "ACTION_DELAY_ALARM_NOTIFICATION SCHEDULE_ID is " + longExtra2 + ", doc=" + intent.getStringExtra(bkp.ddC));
                bkp.Q(context, longExtra2);
                bra<v> scheduleDataStore2 = ScheduleUtils.getScheduleDataStore(context);
                ScheduleEntity scheduleEntity2 = (ScheduleEntity) ((brc) scheduleDataStore2.a(ScheduleEntity.class, new n[0]).g(ScheduleEntity.ID.bY(Long.valueOf((long) longExtra2))).get()).aHI();
                bgl.d(TAG, "ACTION_DELAY_ALARM_NOTIFICATION scheduleEntity=" + scheduleEntity2);
                if (scheduleEntity2 != null) {
                    if (scheduleEntity2.isEnabled()) {
                        ScheduleUtils.setupAlarmBySchedule(context, scheduleDataStore2, scheduleEntity2, false);
                        break;
                    } else {
                        ScheduleUtils.removeAlarm(context, longExtra2 + 1);
                        break;
                    }
                }
                break;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void b(@NonNull Context context, long j, String str) {
        bra<v> scheduleDataStore = ScheduleUtils.getScheduleDataStore(context);
        ScheduleEntity scheduleEntity = (ScheduleEntity) ((brc) scheduleDataStore.a(ScheduleEntity.class, new n[0]).g(ScheduleEntity.ID.bY(Long.valueOf(j))).get()).aHI();
        bgl.i(TAG, "checkIsNeedCreateNewSchedule scheduleEntity=" + scheduleEntity);
        if (scheduleEntity != null) {
            AlarmBundle alarmBundle = new AlarmBundle(scheduleEntity);
            alarmBundle.setDoc(str);
            if (ScheduleUtils.isRepeat(scheduleEntity)) {
                ScheduleUtils.setupAlarmBySchedule(context, scheduleDataStore, scheduleEntity, false);
            } else {
                ScheduleUtils.disableAlarmBySchedule(context, scheduleDataStore, scheduleEntity);
            }
            bgl.d(TAG, "checkIsNeedCreateNewSchedule bundle=" + alarmBundle + ", scheduleEntity=" + scheduleEntity);
            if (scheduleEntity.getType().isVisible()) {
                Intent intent = new Intent(context, (Class<?>) AlarmScreenActivity.class);
                intent.putExtra(AlarmScreenActivity.dbT, alarmBundle);
                intent.addFlags(CommonNetImpl.FLAG_AUTH);
                b.h(context, intent);
                return;
            }
            bkr.a(context, d.asF(), alarmBundle);
        }
    }
}
