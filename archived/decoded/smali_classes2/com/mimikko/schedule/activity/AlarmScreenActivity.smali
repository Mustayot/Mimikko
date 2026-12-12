.class public Lcom/mimikko/schedule/activity/AlarmScreenActivity;
.super Landroid/app/Activity;
.source "AlarmScreenActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AlarmScreenActivity"

.field public static final dbS:Ljava/lang/String; = "com.mimikko.schedule.alarmscreen.close"

.field public static final dbT:Ljava/lang/String; = "extra_alarm_bundle"

.field public static final dbU:J = 0x1d4c0L


# instance fields
.field private dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

.field private dbW:Lcom/mimikko/schedule/view/ClockView;

.field private dbX:Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;

.field private dbY:Z

.field dbZ:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbY:Z

    .line 49
    new-instance v0, Lcom/mimikko/schedule/activity/AlarmScreenActivity$1;

    invoke-direct {v0, p0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity$1;-><init>(Lcom/mimikko/schedule/activity/AlarmScreenActivity;)V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbZ:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/schedule/activity/AlarmScreenActivity;)Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    return-object p0
.end method

.method private awE()V
    .locals 5

    .line 126
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mimikko.schedule.action_clear_alarm"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "AlarmScreenActivity"

    .line 127
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NOTICE_ID_KEY is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getScheduleId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 130
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/bjl;->ai(Landroid/app/Activity;)V

    return-void
.end method

.method private awF()V
    .locals 4

    .line 134
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mimikko.schedule.action_delay_alarm"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "extra_schedule_id"

    .line 135
    iget-object v2, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getScheduleId()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 136
    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 138
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/bjl;->ai(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/schedule/activity/AlarmScreenActivity;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->awF()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 118
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/mimikko/schedule/c$i;->clear_alarm:I

    if-ne v0, v1, :cond_0

    .line 119
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->awE()V

    goto :goto_0

    .line 120
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sget v0, Lcom/mimikko/schedule/c$i;->delay_alarm:I

    if-ne p1, v0, :cond_1

    .line 121
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->awF()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 59
    invoke-static {p0}, Ldef/bhu;->af(Landroid/app/Activity;)V

    .line 60
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "AlarmScreenActivity"

    const-string v0, "onCreate..."

    .line 61
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, 0x280000

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 65
    sget p1, Lcom/mimikko/schedule/c$l;->activity_alarm_screen:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->setContentView(I)V

    .line 66
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 68
    sget p1, Lcom/mimikko/schedule/c$i;->clear_alarm:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 69
    sget v0, Lcom/mimikko/schedule/c$i;->doc:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 70
    sget v1, Lcom/mimikko/schedule/c$i;->label:I

    invoke-virtual {p0, v1}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 71
    sget v2, Lcom/mimikko/schedule/c$i;->count_down:I

    invoke-virtual {p0, v2}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/mimikko/schedule/view/ClockView;

    iput-object v2, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbW:Lcom/mimikko/schedule/view/ClockView;

    .line 72
    sget v2, Lcom/mimikko/schedule/c$i;->delay_alarm:I

    invoke-virtual {p0, v2}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 74
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    invoke-virtual {v2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v3, "extra_alarm_bundle"

    .line 78
    invoke-virtual {p1, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    .line 79
    iget-object p1, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    if-nez p1, :cond_0

    .line 80
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/bjl;->ai(Landroid/app/Activity;)V

    return-void

    :cond_0
    const-string p1, "AlarmScreenActivity"

    .line 83
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onCreate mBundle="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asF()Z

    move-result p1

    .line 87
    iget-object v3, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v3

    sget-object v4, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->SERVANT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    if-ne v3, v4, :cond_1

    if-nez p1, :cond_1

    const/4 v3, 0x1

    .line 88
    iput-boolean v3, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbY:Z

    .line 91
    :cond_1
    iget-object v3, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->getLabelResId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    iget-object v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->getDoc()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    new-instance v0, Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;-><init>(Lcom/mimikko/schedule/activity/AlarmScreenActivity;Lcom/mimikko/schedule/activity/AlarmScreenActivity$1;)V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbX:Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;

    .line 95
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.mimikko.schedule.alarmscreen.close"

    .line 96
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    .line 97
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    .line 98
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 99
    iget-object v1, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbX:Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;

    invoke-virtual {p0, v1, v0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 101
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    invoke-static {v2, v0}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 102
    iget-object v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->isVibrate()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 103
    invoke-static {p0}, Lcom/mimikko/common/utils/i;->cw(Landroid/content/Context;)V

    .line 105
    :cond_2
    iget-object v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbV:Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    invoke-static {p0, p1, v0}, Ldef/bkr;->a(Landroid/content/Context;ZLcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;)V

    .line 106
    iget-object p1, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbZ:Ljava/lang/Runnable;

    const-wide/32 v0, 0x1d4c0

    invoke-static {p1, v0, v1}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    const-string v0, "AlarmScreenActivity"

    const-string v1, "onDestroy..."

    .line 143
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-static {}, Lcom/mimikko/common/utils/i;->XS()V

    .line 146
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbX:Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 148
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-string v1, "AlarmScreenActivity"

    const-string v2, "onDestroy"

    .line 149
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 152
    :goto_0
    iget-boolean v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbY:Z

    if-nez v0, :cond_0

    .line 153
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->stopPlaySound(Landroid/content/Context;)V

    .line 155
    :cond_0
    iget-object v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbW:Lcom/mimikko/schedule/view/ClockView;

    invoke-virtual {v0}, Lcom/mimikko/schedule/view/ClockView;->bh()V

    .line 156
    iget-object v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbZ:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 157
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 112
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 113
    iget-object v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->dbW:Lcom/mimikko/schedule/view/ClockView;

    invoke-virtual {v0}, Lcom/mimikko/schedule/view/ClockView;->axm()V

    return-void
.end method
