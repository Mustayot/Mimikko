.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UserCardPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TimeUpdateReceiver"
.end annotation


# instance fields
.field final synthetic cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V
    .locals 0

    .line 382
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;->cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 386
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.TIME_SET"

    .line 387
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    const-string p2, "android.intent.action.TIME_TICK"

    .line 388
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    const-string p2, "android.intent.action.TIMEZONE_CHANGED"

    .line 389
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    :cond_0
    const-string p2, "android.intent.action.TIMEZONE_CHANGED"

    .line 390
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 391
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;->cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)Ljava/util/Calendar;

    move-result-object p1

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->setTimeZone(Ljava/util/TimeZone;)V

    .line 393
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;->cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)Ljava/util/Calendar;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 394
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;->cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)Ljava/util/Calendar;

    move-result-object p1

    const/4 p2, 0x6

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result p1

    .line 395
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;->cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)Ljava/util/Calendar;

    move-result-object p2

    const/16 v0, 0xb

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result p2

    .line 396
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;->cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->b(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)I

    move-result v0

    if-eq v0, p1, :cond_2

    .line 397
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;->cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;I)I

    .line 398
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;->cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->c(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    .line 400
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;->cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->d(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)I

    move-result p1

    if-eq p2, p1, :cond_3

    .line 401
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;->cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->b(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;I)I

    .line 402
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter$TimeUpdateReceiver;->cxO:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->e(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;)V

    :cond_3
    return-void
.end method
