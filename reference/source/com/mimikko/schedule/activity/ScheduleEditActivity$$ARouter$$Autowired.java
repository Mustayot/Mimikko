package com.mimikko.schedule.activity;

import com.mimikko.mimikkoui.schedule_library.beans.models.ScheduleEntity;
import def.fq;
import def.fz;
import def.ga;

/* loaded from: classes2.dex */
public class ScheduleEditActivity$$ARouter$$Autowired implements fz {
    private fq serializationService;

    @Override // def.fz
    public void inject(Object obj) {
        this.serializationService = (fq) ga.ff().n(fq.class);
        ScheduleEditActivity scheduleEditActivity = (ScheduleEditActivity) obj;
        scheduleEditActivity.dcB = (ScheduleEntity) scheduleEditActivity.getIntent().getParcelableExtra("schedule");
        scheduleEditActivity.dcC = scheduleEditActivity.getIntent().getBooleanExtra("initSchedule", scheduleEditActivity.dcC);
    }
}
