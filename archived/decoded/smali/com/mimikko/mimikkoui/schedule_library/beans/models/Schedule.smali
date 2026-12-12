.class public interface abstract Lcom/mimikko/mimikkoui/schedule_library/beans/models/Schedule;
.super Ljava/lang/Object;
.source "Schedule.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Lio/requery/v;


# annotations
.annotation runtime Lio/requery/Entity;
.end annotation

.annotation runtime Lio/requery/aj;
    name = "Schedule"
.end annotation


# virtual methods
.method public abstract getCustomAudio()Ljava/lang/String;
.end method

.method public abstract getDoc()Ljava/lang/String;
.end method

.method public abstract getId()Ljava/lang/Long;
    .annotation runtime Lio/requery/j;
    .end annotation

    .annotation runtime Lio/requery/m;
    .end annotation
.end method

.method public abstract getRepeatWeek()I
.end method

.method public abstract getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;
    .annotation runtime Lio/requery/b;
        value = "SERVANT"
    .end annotation
.end method

.method public abstract getTimeLong()J
.end method

.method public abstract getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;
    .annotation runtime Lio/requery/c;
        value = Lcom/mimikko/mimikkoui/schedule_library/processor/converters/ScheduleTypeConverter;
    .end annotation
.end method

.method public abstract getTypeExtra()Ljava/lang/String;
.end method

.method public abstract isEnabled()Z
.end method

.method public abstract isVibrate()Z
.end method
