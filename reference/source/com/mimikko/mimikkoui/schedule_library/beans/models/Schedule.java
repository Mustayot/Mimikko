package com.mimikko.mimikkoui.schedule_library.beans.models;

import android.os.Parcelable;
import com.mimikko.mimikkoui.schedule_library.enums.RingType;
import com.mimikko.mimikkoui.schedule_library.enums.ScheduleType;
import com.mimikko.mimikkoui.schedule_library.processor.converters.ScheduleTypeConverter;
import io.requery.Entity;
import io.requery.aj;
import io.requery.b;
import io.requery.c;
import io.requery.j;
import io.requery.m;
import io.requery.v;

@Entity
@aj(name = "Schedule")
/* loaded from: classes.dex */
public interface Schedule extends Parcelable, v {
    String getCustomAudio();

    String getDoc();

    @j
    @m
    Long getId();

    int getRepeatWeek();

    @b("SERVANT")
    RingType getRingType();

    long getTimeLong();

    @c(ScheduleTypeConverter.class)
    ScheduleType getType();

    String getTypeExtra();

    boolean isEnabled();

    boolean isVibrate();
}
