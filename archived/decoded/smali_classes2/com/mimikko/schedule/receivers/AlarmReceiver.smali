.class public Lcom/mimikko/schedule/receivers/AlarmReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AlarmReceiver.java"


# static fields
.field public static final EXTRA_DOC:Ljava/lang/String; = "extra_doc"

.field public static final EXTRA_SCHEDULE_ID:Ljava/lang/String; = "extra_schedule_id"

.field private static final TAG:Ljava/lang/String; = "AlarmReceiver"

.field public static final ddw:I = 0xa


# instance fields
.field private ddx:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 42
    sget-object v0, Lcom/mimikko/schedule/receivers/-$$Lambda$SV9RBKvMWgQVrkI_dBFaEhMRonY;->INSTANCE:Lcom/mimikko/schedule/receivers/-$$Lambda$SV9RBKvMWgQVrkI_dBFaEhMRonY;

    iput-object v0, p0, Lcom/mimikko/schedule/receivers/AlarmReceiver;->ddx:Ljava/lang/Runnable;

    return-void
.end method

.method private b(Landroid/content/Context;JLjava/lang/String;)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 136
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    .line 137
    const-class v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const/4 v2, 0x0

    new-array v3, v2, [Lio/requery/meta/n;

    invoke-virtual {v0, v1, v3}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v1

    sget-object v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ID:Lio/requery/meta/n;

    .line 138
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {v3, p2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/f;

    invoke-interface {v1, p2}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p2

    invoke-interface {p2}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/brc;

    invoke-virtual {p2}, Ldef/brc;->aHI()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const-string p3, "AlarmReceiver"

    .line 139
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkIsNeedCreateNewSchedule scheduleEntity="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_2

    .line 141
    new-instance p3, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-direct {p3, p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;-><init>(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    .line 142
    invoke-virtual {p3, p4}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->setDoc(Ljava/lang/String;)V

    .line 144
    invoke-static {p2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->isRepeat(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 146
    invoke-static {p1, v0, p2, v2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Z

    goto :goto_0

    .line 149
    :cond_0
    invoke-static {p1, v0, p2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->disableAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    :goto_0
    const-string p4, "AlarmReceiver"

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkIsNeedCreateNewSchedule bundle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", scheduleEntity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p4, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isVisible()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 155
    new-instance p2, Landroid/content/Intent;

    const-class p4, Lcom/mimikko/schedule/activity/AlarmScreenActivity;

    invoke-direct {p2, p1, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p4, "extra_alarm_bundle"

    .line 156
    invoke-virtual {p2, p4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/high16 p3, 0x10000000

    .line 157
    invoke-virtual {p2, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 158
    invoke-static {p1, p2}, Lcom/mimikko/common/utils/b;->h(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_1

    .line 160
    :cond_1
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asF()Z

    move-result p2

    invoke-static {p1, p2, p3}, Ldef/bkr;->a(Landroid/content/Context;ZLcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;)V

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    .line 47
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "AlarmReceiver"

    .line 51
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AlarmReceiver onReceive, action="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, -0x1

    .line 52
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v3, -0x78c28ac1

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v2, v3, :cond_4

    const v3, -0x36b3eb63

    if-eq v2, v3, :cond_3

    const v3, 0x20303289

    if-eq v2, v3, :cond_2

    const v3, 0x6f480e7b

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "com.mimikko.schedule.action_alarm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    const-string v2, "com.mimikko.schedule.action_clear_alarm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x2

    goto :goto_0

    :cond_3
    const-string v2, "com.mimikko.schedule.action_delay_alarm_clear_notification"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x3

    goto :goto_0

    :cond_4
    const-string v2, "com.mimikko.schedule.action_delay_alarm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    :cond_5
    :goto_0
    const-wide/16 v2, 0x0

    const-wide/16 v6, -0x1

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    const-string v0, "delay_schedule_id"

    .line 106
    invoke-virtual {p2, v0, v6, v7}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    long-to-int v0, v0

    const-string v1, "delay_schedule_doc"

    .line 107
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "AlarmReceiver"

    .line 108
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ACTION_DELAY_ALARM_NOTIFICATION SCHEDULE_ID is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", doc="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    invoke-static {p1, v0}, Ldef/bkp;->Q(Landroid/content/Context;I)V

    .line 114
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object p2

    .line 115
    const-class v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    new-array v2, v5, [Lio/requery/meta/n;

    invoke-virtual {p2, v1, v2}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v1

    sget-object v2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ID:Lio/requery/meta/n;

    int-to-long v6, v0

    .line 116
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/query/f;

    invoke-interface {v1, v2}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v1

    invoke-interface {v1}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/brc;

    invoke-virtual {v1}, Ldef/brc;->aHI()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const-string v2, "AlarmReceiver"

    .line 117
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ACTION_DELAY_ALARM_NOTIFICATION scheduleEntity="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v1, :cond_b

    .line 119
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 121
    invoke-static {p1, p2, v1, v5}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Z

    goto/16 :goto_1

    :cond_6
    add-int/2addr v0, v4

    .line 124
    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->removeAlarm(Landroid/content/Context;I)Z

    goto/16 :goto_1

    :pswitch_1
    const-string p2, "AlarmReceiver"

    const-string v0, "onReceive ACTION_CLEAR_ALARM..."

    .line 98
    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    new-instance p2, Landroid/content/Intent;

    const-string v0, "com.mimikko.schedule.alarmscreen.close"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 101
    invoke-virtual {p1, p2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 102
    invoke-static {}, Lcom/mimikko/common/utils/i;->XS()V

    goto/16 :goto_1

    :pswitch_2
    const-string v0, "extra_schedule_id"

    .line 69
    invoke-virtual {p2, v0, v6, v7}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 70
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-gez v4, :cond_7

    return-void

    .line 74
    :cond_7
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    if-nez v0, :cond_8

    return-void

    .line 78
    :cond_8
    const-class v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {v0, v1, p2}, Ldef/bra;->j(Ljava/lang/Class;Ljava/lang/Object;)Lio/reactivex/Maybe;

    move-result-object p2

    invoke-virtual {p2}, Lio/reactivex/Maybe;->blockingGet()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    if-nez p2, :cond_9

    return-void

    :cond_9
    const-string v0, "AlarmReceiver"

    .line 82
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceive ACTION_DELAY_ALARM scheduleEntity1="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mimikko.schedule.alarmscreen.close"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 85
    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 86
    invoke-static {}, Lcom/mimikko/common/utils/i;->XS()V

    const/16 v0, 0xa

    .line 88
    invoke-static {p1, p2, v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarmByScheduleDelay(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;I)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 89
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    const/16 v2, 0xc

    .line 90
    invoke-virtual {v1, v2, v0}, Ljava/util/Calendar;->add(II)V

    .line 92
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 93
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getDoc()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    move-object v2, p1

    .line 92
    invoke-static/range {v2 .. v7}, Ldef/bkp;->a(Landroid/content/Context;JLjava/lang/String;J)V

    goto :goto_1

    :pswitch_3
    const-string v0, "extra_schedule_id"

    .line 54
    invoke-virtual {p2, v0, v6, v7}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    const-string v4, "extra_doc"

    .line 55
    invoke-virtual {p2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v4, "AlarmReceiver"

    .line 56
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "receiver alarm broadcast. long="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ", doc="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    cmp-long v4, v0, v2

    if-gez v4, :cond_a

    return-void

    :cond_a
    long-to-int v2, v0

    .line 61
    invoke-static {p1, v2}, Ldef/bkp;->Q(Landroid/content/Context;I)V

    .line 62
    iget-object v2, p0, Lcom/mimikko/schedule/receivers/AlarmReceiver;->ddx:Ljava/lang/Runnable;

    invoke-static {v2}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 63
    invoke-static {p1}, Ldef/bks;->gT(Landroid/content/Context;)V

    .line 64
    invoke-direct {p0, p1, v0, v1, p2}, Lcom/mimikko/schedule/receivers/AlarmReceiver;->b(Landroid/content/Context;JLjava/lang/String;)V

    .line 65
    iget-object p1, p0, Lcom/mimikko/schedule/receivers/AlarmReceiver;->ddx:Ljava/lang/Runnable;

    const-wide/32 v0, 0x15f90

    invoke-static {p1, v0, v1}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    :cond_b
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
