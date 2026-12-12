.class public Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;
.super Ljava/lang/Object;
.source "ScheduleUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;
    }
.end annotation


# static fields
.field public static final DB_NAME:Ljava/lang/String; = "schedule"

.field public static final DB_VERSION:I = 0x4

.field private static final TAG:Ljava/lang/String; = "ScheduleUtils"

.field public static final WEEKDAY_EVERY_DAY:I

.field public static final WEEKDAY_NONE_REPEAT:I = 0x0

.field public static final WEEKDAY_WORK_DAY:I

.field public static final WINDOW:J = 0x7530L

.field private static volatile sDataSource:Ldef/bra;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 46
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->values()[Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v4, v0, v2

    .line 47
    invoke-static {v4}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->access$000(Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;)I

    move-result v4

    or-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 49
    :cond_0
    sput v3, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_EVERY_DAY:I

    .line 50
    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->SUN:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->access$000(Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;)I

    move-result v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->SAT:Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->access$000(Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;)I

    move-result v1

    or-int/2addr v0, v1

    xor-int/lit8 v0, v0, -0x1

    and-int/2addr v0, v3

    .line 51
    sput v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->WEEKDAY_WORK_DAY:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static changeStatus(ILcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;Z)I
    .locals 0

    .line 372
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->getMask()I

    move-result p1

    if-eqz p2, :cond_0

    or-int/2addr p0, p1

    return p0

    :cond_0
    xor-int/lit8 p1, p1, -0x1

    and-int/2addr p0, p1

    return p0
.end method

.method public static disableAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ")Z"
        }
    .end annotation

    .line 259
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 262
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 263
    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->removeAlarm(Landroid/content/Context;I)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 265
    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setEnabled(Z)V

    .line 267
    :try_start_0
    invoke-virtual {p1, p2}, Ldef/bra;->ct(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "ScheduleUtils"

    .line 269
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disableAlarmBySchedule upsert(schedule) "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return p0
.end method

.method private static getAlarmIntent()Landroid/content/Intent;
    .locals 2

    .line 341
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mimikko.schedule.action_alarm"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getAlarmManager(Landroid/content/Context;)Landroid/app/AlarmManager;
    .locals 1

    const-string v0, "alarm"

    .line 95
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AlarmManager;

    return-object p0
.end method

.method public static getBanScheduleEntity(Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;
    .locals 3

    .line 408
    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->sDataSource:Ldef/bra;

    const-class v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const/4 v2, 0x0

    new-array v2, v2, [Lio/requery/meta/n;

    invoke-virtual {v0, v1, v2}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE:Lio/requery/meta/n;

    sget-object v2, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BAN:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 409
    invoke-interface {v1, v2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {v0, v1}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE_EXTRA:Lio/requery/meta/n;

    .line 410
    invoke-interface {v1, p0}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/query/f;

    invoke-interface {v0, p0}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/query/ay;

    .line 411
    invoke-interface {p0}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/brc;

    invoke-virtual {p0}, Ldef/brc;->aHI()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    return-object p0
.end method

.method public static getNextTime(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/util/Calendar;
    .locals 7

    .line 276
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 277
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v1

    .line 278
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v2, 0x0

    const/16 v3, 0xd

    .line 279
    invoke-virtual {v0, v3, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v3, 0xe

    .line 280
    invoke-virtual {v0, v3, v2}, Ljava/util/Calendar;->set(II)V

    const-string v3, "ScheduleUtils"

    .line 281
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getNextTime scheduleEntity "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", calendar "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    invoke-static {p0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->isRepeat(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_1

    .line 284
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 286
    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-virtual {v0, v4, p0}, Ljava/util/Calendar;->set(II)V

    .line 287
    invoke-virtual {v0, v4, v4}, Ljava/util/Calendar;->add(II)V

    :cond_0
    return-object v0

    .line 292
    :cond_1
    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v0, v4, v3}, Ljava/util/Calendar;->set(II)V

    const/4 v3, 0x6

    .line 293
    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v0, v3, v5}, Ljava/util/Calendar;->set(II)V

    .line 294
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result v5

    if-nez v5, :cond_2

    .line 295
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setEnabled(Z)V

    return-object v0

    :cond_2
    const/4 v2, 0x7

    .line 298
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v5

    sub-int/2addr v5, v4

    invoke-static {v5}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getWeekDay(I)Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object v5

    .line 299
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result v6

    invoke-static {v6, v5}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getStatus(ILcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_1

    :cond_3
    return-object v0

    .line 300
    :cond_4
    :goto_1
    invoke-virtual {v0, v3, v4}, Ljava/util/Calendar;->add(II)V

    .line 301
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v5

    sub-int/2addr v5, v4

    invoke-static {v5}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getWeekDay(I)Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object v5

    goto :goto_0
.end method

.method public static getNextTimeSkip(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/util/Calendar;
    .locals 7

    .line 308
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 309
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v1

    .line 310
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getTimeLong()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v2, 0x0

    const/16 v3, 0xd

    .line 311
    invoke-virtual {v0, v3, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v3, 0xe

    .line 312
    invoke-virtual {v0, v3, v2}, Ljava/util/Calendar;->set(II)V

    const-string v2, "ScheduleUtils"

    .line 313
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getNextTimeSkip scheduleEntity "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", time "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x6

    const/4 v3, 0x1

    .line 315
    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->add(II)V

    const/4 v4, 0x7

    .line 316
    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    sub-int/2addr v5, v3

    invoke-static {v5}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getWeekDay(I)Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object v5

    .line 317
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result v6

    invoke-static {v6, v5}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getStatus(ILcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    :cond_0
    const-string p0, "ScheduleUtils"

    .line 321
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " getNextTimeSkip time long = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 318
    :cond_1
    :goto_1
    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->add(II)V

    .line 319
    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    sub-int/2addr v5, v3

    invoke-static {v5}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getWeekDay(I)Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object v5

    goto :goto_0
.end method

.method public static getScheduleByBanId(Ldef/bra;Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;"
        }
    .end annotation

    .line 388
    const-class v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const/4 v1, 0x0

    new-array v1, v1, [Lio/requery/meta/n;

    invoke-virtual {p0, v0, v1}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p0

    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE:Lio/requery/meta/n;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BAN:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 389
    invoke-interface {v0, v1}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/f;

    invoke-interface {p0, v0}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p0

    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE_EXTRA:Lio/requery/meta/n;

    .line 390
    invoke-interface {v0, p1}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/f;

    invoke-interface {p0, p1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/query/ay;

    .line 391
    invoke-interface {p0}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/brc;

    invoke-virtual {p0}, Ldef/brc;->aHI()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    return-object p0
.end method

.method public static getScheduleDataStore(Landroid/content/Context;)Ldef/bra;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation

    .line 81
    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->sDataSource:Ldef/bra;

    if-nez v0, :cond_1

    .line 82
    const-class v0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;

    monitor-enter v0

    .line 83
    :try_start_0
    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->sDataSource:Ldef/bra;

    if-nez v1, :cond_0

    .line 84
    new-instance v1, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/Models;->DEFAULT:Lio/requery/meta/f;

    const-string v3, "schedule"

    const/4 v4, 0x4

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V

    .line 86
    invoke-virtual {v1}, Ldef/bpi;->getConfiguration()Lio/requery/sql/m;

    move-result-object p0

    .line 87
    new-instance v1, Lio/requery/sql/t;

    invoke-direct {v1, p0}, Lio/requery/sql/t;-><init>(Lio/requery/sql/m;)V

    invoke-static {v1}, Ldef/bre;->a(Lio/requery/a;)Ldef/bra;

    move-result-object p0

    sput-object p0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->sDataSource:Ldef/bra;

    .line 89
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 91
    :cond_1
    :goto_0
    sget-object p0, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->sDataSource:Ldef/bra;

    return-object p0
.end method

.method public static getStatus(ILcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;)Z
    .locals 0

    .line 367
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->getMask()I

    move-result p1

    and-int/2addr p0, p1

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static getWeekDay(I)Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;
    .locals 1

    .line 381
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->values()[Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object v0

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static isRepeat(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z
    .locals 1

    .line 327
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isMultiType()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 328
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRepeatWeek()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0

    .line 330
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isRepeat()Z

    move-result p0

    return p0
.end method

.method public static produceSchedule(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;
    .locals 3

    .line 345
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;-><init>()V

    .line 346
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getDocResId()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setDoc(Ljava/lang/String;)V

    .line 347
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setType(Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)V

    .line 349
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getDefaultHour()I

    move-result p0

    .line 351
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getDefaultMinute()I

    move-result v1

    .line 353
    invoke-static {p0, v1}, Lcom/mimikko/mimikkoui/schedule_library/utils/DateUtils;->getFromHourMinute(II)Ljava/util/Calendar;

    move-result-object p0

    .line 354
    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setTimeLong(J)V

    const/4 p0, 0x1

    .line 355
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setVibrate(Z)V

    .line 356
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setEnabled(Z)V

    .line 357
    sget-object p0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->SERVANT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setRingType(Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)V

    const-string p0, ""

    .line 358
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setCustomAudio(Ljava/lang/String;)V

    .line 359
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isRepeat()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isMultiType()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 361
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getRepeatTime()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setRepeatWeek(I)V

    :cond_1
    return-object v0
.end method

.method public static removeAlarm(Landroid/content/Context;I)Z
    .locals 6

    .line 144
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getAlarmIntent()Landroid/content/Intent;

    move-result-object v0

    .line 145
    invoke-static {p0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getAlarmManager(Landroid/content/Context;)Landroid/app/AlarmManager;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    :cond_0
    const-string v3, "ScheduleUtils"

    .line 149
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "removeAlarm remove id="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    invoke-static {p0, p1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    .line 151
    invoke-virtual {v1, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static removeAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ")Z"
        }
    .end annotation

    .line 242
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 245
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 246
    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->removeAlarm(Landroid/content/Context;I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 249
    :try_start_0
    invoke-virtual {p1, p2}, Ldef/bra;->cw(Ljava/lang/Object;)Lio/reactivex/Completable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Completable;->blockingAwait()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "ScheduleUtils"

    const-string p2, "removeAlarmBySchedule delete "

    .line 251
    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    :cond_1
    :goto_0
    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->removeAlarm(Landroid/content/Context;I)Z

    move-result p0

    return p0
.end method

.method public static setRepeat(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)V
    .locals 1

    .line 335
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isMultiType()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string p1, "single"

    .line 336
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setTypeExtra(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static setupAlarm(Landroid/content/Context;IJLcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;)Z
    .locals 6

    .line 109
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 110
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v1

    .line 111
    invoke-virtual {v0, p2, p3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 112
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string p0, "ScheduleUtils"

    const-string p1, "enter calendar.before(now)"

    .line 113
    invoke-static {p0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 117
    :cond_0
    invoke-static {p0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getAlarmManager(Landroid/content/Context;)Landroid/app/AlarmManager;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p0, "ScheduleUtils"

    const-string p1, "enter alarmManager == null"

    .line 119
    invoke-static {p0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 123
    :cond_1
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getAlarmIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "extra_schedule_id"

    .line 124
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getScheduleId()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v3, "extra_doc"

    .line 125
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getDoc()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v2, v3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p4, 0x10000000

    .line 126
    invoke-static {p0, p1, v2, p4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    .line 128
    :try_start_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x17

    if-lt p1, p4, :cond_2

    .line 129
    invoke-virtual {v0, v1, p2, p3, p0}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_0

    .line 130
    :cond_2
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x13

    if-lt p1, p4, :cond_3

    .line 131
    invoke-virtual {v0, v1, p2, p3, p0}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    goto :goto_0

    .line 133
    :cond_3
    invoke-virtual {v0, v1, p2, p3, p0}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const-string p0, "ScheduleUtils"

    const-string p1, "return true"

    .line 139
    invoke-static {p0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    const-string p1, "ScheduleUtils"

    const-string p2, "setupAlarm"

    .line 136
    invoke-static {p1, p2, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1
.end method

.method public static setupAlarm(Landroid/content/Context;ILjava/util/Calendar;Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;)Z
    .locals 2

    .line 105
    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1, p3}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarm(Landroid/content/Context;IJLcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;)Z

    move-result p0

    return p0
.end method

.method public static setupAlarm(Landroid/content/Context;ILjava/util/Date;Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;)Z
    .locals 1

    .line 99
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 100
    invoke-virtual {v0, p2}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 101
    invoke-static {p0, p1, v0, p3}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarm(Landroid/content/Context;ILjava/util/Calendar;Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;)Z

    move-result p0

    return p0
.end method

.method public static setupAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x1

    .line 157
    invoke-static {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Z

    move-result p0

    return p0
.end method

.method public static setupAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Z)Z"
        }
    .end annotation

    .line 162
    invoke-static {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarmByScheduleAndReturnCalendar(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Ljava/util/Calendar;

    move-result-object p0

    .line 163
    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    const-wide/16 p2, 0x0

    cmp-long v0, p0, p2

    if-lez v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static setupAlarmByScheduleAndReturnCalendar(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Ljava/util/Calendar;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            "Z)",
            "Ljava/util/Calendar;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 168
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_0

    .line 170
    :try_start_0
    invoke-virtual {p1, p2}, Ldef/bra;->ct(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "ScheduleUtils"

    .line 172
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setupAlarmBySchedule upsert(schedule) "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    :cond_0
    :goto_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 176
    invoke-static {p2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getNextTime(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/util/Calendar;

    move-result-object v2

    .line 177
    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-direct {v3, p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;-><init>(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    const-string v4, "ScheduleUtils"

    .line 178
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setupAlarmBySchedule id is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " , schedule "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    invoke-static {p0, v0, v2, v3}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarm(Landroid/content/Context;ILjava/util/Calendar;Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 181
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    invoke-virtual {p2, v3, v4}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setTimeLong(J)V

    .line 182
    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setEnabled(Z)V

    .line 184
    :try_start_1
    invoke-virtual {p1, p2}, Ldef/bra;->ct(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    const-string v0, "ScheduleUtils"

    .line 186
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setupAlarmBySchedule upsert(schedule) "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    if-eqz p3, :cond_2

    .line 188
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isVisible()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 189
    sget p1, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_save_success:I

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_2

    :cond_1
    const-wide/16 p0, -0x1

    .line 192
    invoke-virtual {v2, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    :cond_2
    :goto_2
    return-object v2
.end method

.method public static setupAlarmByScheduleDelay(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;I)Z
    .locals 4

    if-eqz p1, :cond_1

    .line 199
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const-string v1, "ScheduleUtils"

    .line 203
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setupAlarmByScheduleDelay id "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v1

    const/16 v2, 0xc

    .line 205
    invoke-virtual {v1, v2, p2}, Ljava/util/Calendar;->add(II)V

    .line 206
    new-instance p2, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;-><init>(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    .line 207
    invoke-static {p0, v0, v1, p2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarm(Landroid/content/Context;ILjava/util/Calendar;Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;)Z

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static setupAlarmByScheduleSkip(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/util/Calendar;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ")",
            "Ljava/util/Calendar;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 212
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_0

    .line 214
    :try_start_0
    invoke-virtual {p1, p2}, Ldef/bra;->ct(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "ScheduleUtils"

    .line 216
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setupAlarmByScheduleSkip upsert(schedule) "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    :cond_0
    :goto_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 220
    invoke-static {p2}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getNextTimeSkip(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/util/Calendar;

    move-result-object v2

    .line 221
    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-direct {v3, p2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;-><init>(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    .line 222
    invoke-static {p0, v0, v2, v3}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarm(Landroid/content/Context;ILjava/util/Calendar;Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 224
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    invoke-virtual {p2, v3, v4}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setTimeLong(J)V

    .line 225
    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setEnabled(Z)V

    .line 227
    :try_start_1
    invoke-virtual {p1, p2}, Ldef/bra;->ct(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    const-string v0, "ScheduleUtils"

    .line 229
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setupAlarmByScheduleSkip upsert(schedule) "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    :goto_1
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isVisible()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 232
    sget p1, Lcom/mimikko/mimikkoui/schedule_library/R$string;->schedule_save_success:I

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_2

    :cond_1
    const-wide/16 p0, -0x1

    .line 235
    invoke-virtual {v2, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    :cond_2
    :goto_2
    return-object v2
.end method

.method public static setupGoodNightSchedule(Landroid/content/Context;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/database/sqlite/SQLiteFullException;
        }
    .end annotation

    .line 395
    invoke-static {p0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    .line 396
    const-class v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const/4 v2, 0x0

    new-array v3, v2, [Lio/requery/meta/n;

    invoke-virtual {v0, v1, v3}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v1

    sget-object v3, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE:Lio/requery/meta/n;

    sget-object v4, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->GOODNIGHT:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 397
    invoke-interface {v3, v4}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/query/f;

    invoke-interface {v1, v3}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v1

    .line 398
    invoke-interface {v1}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/brc;

    invoke-virtual {v1}, Ldef/brc;->aHI()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    if-nez v1, :cond_0

    .line 400
    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->GOODNIGHT:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    invoke-static {p0, v1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->produceSchedule(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    move-result-object v1

    .line 401
    invoke-static {v1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getNextTime(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/util/Calendar;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setTimeLong(J)V

    .line 402
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setVibrate(Z)V

    .line 404
    :cond_0
    invoke-static {p0, v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    return-void
.end method
