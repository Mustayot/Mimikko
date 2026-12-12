.class Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;
.super Landroid/content/BroadcastReceiver;
.source "AlarmScreenActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/schedule/activity/AlarmScreenActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic dca:Lcom/mimikko/schedule/activity/AlarmScreenActivity;


# direct methods
.method private constructor <init>(Lcom/mimikko/schedule/activity/AlarmScreenActivity;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;->dca:Lcom/mimikko/schedule/activity/AlarmScreenActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/schedule/activity/AlarmScreenActivity;Lcom/mimikko/schedule/activity/AlarmScreenActivity$1;)V
    .locals 0

    .line 160
    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;-><init>(Lcom/mimikko/schedule/activity/AlarmScreenActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 163
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p2, -0x1

    .line 167
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x7ed8ea7f

    if-eq v0, v1, :cond_3

    const v1, -0x1808c879

    if-eq v0, v1, :cond_2

    const v1, -0xad070cc

    if-eq v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "com.mimikko.schedule.alarmscreen.close"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p2, 0x0

    goto :goto_0

    :cond_2
    const-string v0, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p2, 0x1

    goto :goto_0

    :cond_3
    const-string v0, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p2, 0x2

    :cond_4
    :goto_0
    packed-switch p2, :pswitch_data_0

    goto :goto_1

    .line 173
    :pswitch_0
    iget-object p1, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;->dca:Lcom/mimikko/schedule/activity/AlarmScreenActivity;

    invoke-static {p1}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->b(Lcom/mimikko/schedule/activity/AlarmScreenActivity;)V

    goto :goto_1

    .line 169
    :pswitch_1
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity$a;->dca:Lcom/mimikko/schedule/activity/AlarmScreenActivity;

    invoke-virtual {p1, p2}, Ldef/bjl;->ai(Landroid/app/Activity;)V

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
