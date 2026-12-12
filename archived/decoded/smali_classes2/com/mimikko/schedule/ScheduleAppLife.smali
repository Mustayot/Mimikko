.class public Lcom/mimikko/schedule/ScheduleAppLife;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.source "ScheduleAppLife.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ScheduleAppLife"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;-><init>()V

    return-void
.end method

.method private static synthetic B(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "ScheduleAppLife"

    .line 63
    invoke-static {v0, p0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static synthetic a(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "ScheduleAppLife"

    .line 61
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setupAlarmBySchedule..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 62
    invoke-static {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Z

    return-void
.end method

.method private synthetic agD()V
    .locals 3

    const-string v0, "ScheduleAppLife"

    const-string v1, "onCreate: registerReceiver, AlarmReceiver"

    .line 40
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.mimikko.schedule.action_alarm"

    .line 42
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.mimikko.schedule.action_clear_alarm"

    .line 43
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.mimikko.schedule.action_delay_alarm"

    .line 44
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.mimikko.schedule.action_delay_alarm_clear_notification"

    .line 45
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 46
    iget-object v1, p0, Lcom/mimikko/schedule/ScheduleAppLife;->aX:Landroid/app/Application;

    new-instance v2, Lcom/mimikko/schedule/receivers/AlarmReceiver;

    invoke-direct {v2}, Lcom/mimikko/schedule/receivers/AlarmReceiver;-><init>()V

    invoke-virtual {v1, v2, v0}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private synthetic awD()V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/mimikko/schedule/ScheduleAppLife;->aX:Landroid/app/Application;

    sget v1, Lcom/mimikko/schedule/c$m;->disk_full_tip:I

    invoke-static {v0, v1}, Ldef/bht;->K(Landroid/content/Context;I)V

    return-void
.end method

.method private synthetic gR(Landroid/content/Context;)V
    .locals 4

    .line 54
    iget-object v0, p0, Lcom/mimikko/schedule/ScheduleAppLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    .line 55
    const-class v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const/4 v2, 0x0

    new-array v2, v2, [Lio/requery/meta/n;

    invoke-virtual {v0, v1, v2}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v1

    sget-object v2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE:Lio/requery/meta/n;

    sget-object v3, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->GOODNIGHT:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 56
    invoke-interface {v2, v3}, Lio/requery/meta/n;->bZ(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/query/f;

    invoke-interface {v1, v2}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v1

    sget-object v2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->ENABLED:Lio/requery/meta/n;

    const/4 v3, 0x1

    .line 57
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v2, v3}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/query/f;

    invoke-interface {v1, v2}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    .line 58
    invoke-interface {v1}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/brc;

    .line 59
    invoke-virtual {v1}, Ldef/brc;->aJl()Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$mYlTGwi2-crVXCHDGqWQ-AwOohk;

    invoke-direct {v2, p1, v0}, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$mYlTGwi2-crVXCHDGqWQ-AwOohk;-><init>(Landroid/content/Context;Ldef/bra;)V

    sget-object p1, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$5d3nFAsHZzJgFwETcpQczDhxUFk;->INSTANCE:Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$5d3nFAsHZzJgFwETcpQczDhxUFk;

    .line 60
    invoke-virtual {v1, v2, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    const-string p1, "ScheduleAppLife#setupGoodNightSchedule"

    .line 66
    invoke-static {p1}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 68
    :try_start_0
    iget-object p1, p0, Lcom/mimikko/schedule/ScheduleAppLife;->aX:Landroid/app/Application;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->setupGoodNightSchedule(Landroid/content/Context;)V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "ScheduleAppLife"

    const-string v1, "setupGoodNightSchedule "

    .line 73
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception p1

    const-string v0, "ScheduleAppLife"

    const-string v1, "setupGoodNightSchedule SQLiteFullException"

    .line 70
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 71
    new-instance p1, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$3cChaAuLvuOEe_06DMNbvzYuCYY;

    invoke-direct {p1, p0}, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$3cChaAuLvuOEe_06DMNbvzYuCYY;-><init>(Lcom/mimikko/schedule/ScheduleAppLife;)V

    invoke-static {p1}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    :goto_0
    const-string p1, "ScheduleAppLife#setupGoodNightSchedule"

    .line 75
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$3cChaAuLvuOEe_06DMNbvzYuCYY(Lcom/mimikko/schedule/ScheduleAppLife;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/schedule/ScheduleAppLife;->awD()V

    return-void
.end method

.method public static synthetic lambda$5d3nFAsHZzJgFwETcpQczDhxUFk(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/schedule/ScheduleAppLife;->B(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$OswkacYDkFpscAljdvmNsPqsP7Y(Lcom/mimikko/schedule/ScheduleAppLife;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/schedule/ScheduleAppLife;->agD()V

    return-void
.end method

.method public static synthetic lambda$dZ563YsmcjrrtfP7rqHATwYFYyk(Lcom/mimikko/schedule/ScheduleAppLife;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/ScheduleAppLife;->gR(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$mYlTGwi2-crVXCHDGqWQ-AwOohk(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/schedule/ScheduleAppLife;->a(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 32
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->onCreate()V

    .line 34
    iget-object v0, p0, Lcom/mimikko/schedule/ScheduleAppLife;->aX:Landroid/app/Application;

    const-string v1, ""

    invoke-static {v0, v1}, Ldef/bhh;->aa(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "ScheduleAppLife"

    const-string v1, "init"

    .line 37
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    new-instance v0, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$OswkacYDkFpscAljdvmNsPqsP7Y;

    invoke-direct {v0, p0}, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$OswkacYDkFpscAljdvmNsPqsP7Y;-><init>(Lcom/mimikko/schedule/ScheduleAppLife;)V

    invoke-static {v0}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    const-string v0, "ScheduleAppLife"

    .line 50
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 51
    iget-object v0, p0, Lcom/mimikko/schedule/ScheduleAppLife;->aX:Landroid/app/Application;

    .line 52
    new-instance v1, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$dZ563YsmcjrrtfP7rqHATwYFYyk;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/schedule/-$$Lambda$ScheduleAppLife$dZ563YsmcjrrtfP7rqHATwYFYyk;-><init>(Lcom/mimikko/schedule/ScheduleAppLife;Landroid/content/Context;)V

    const/16 v0, 0x7d0

    invoke-static {v1, v0}, Ldef/bhp;->b(Ljava/lang/Runnable;I)V

    const-string v0, "ScheduleAppLife"

    .line 77
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method
