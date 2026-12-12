.class public Ldef/bld;
.super Ljava/lang/Object;
.source "NotificationHandler.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NotificationHandler"

.field public static final djx:Ljava/lang/String; = "FileTaskNotification"


# instance fields
.field private lh:Z

.field private final mNotification:Landroid/app/Notification;

.field private mNotificationManager:Landroid/app/NotificationManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Ldef/bld;->lh:Z

    const-string v1, "notification"

    .line 38
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    iput-object v1, p0, Ldef/bld;->mNotificationManager:Landroid/app/NotificationManager;

    .line 39
    new-instance v1, Landroid/support/v4/app/NotificationCompat$Builder;

    const-string v2, "mimikkoui"

    invoke-direct {v1, p1, v2}, Landroid/support/v4/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 40
    sget v2, Lcom/mimikko/servant/b$h;->i_mimikkoui_push:I

    invoke-virtual {v1, v2}, Landroid/support/v4/app/NotificationCompat$Builder;->setSmallIcon(I)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v2

    const/4 v3, 0x1

    .line 41
    invoke-virtual {v2, v3}, Landroid/support/v4/app/NotificationCompat$Builder;->setOngoing(Z)Landroid/support/v4/app/NotificationCompat$Builder;

    .line 42
    invoke-virtual {v1}, Landroid/support/v4/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    iput-object v1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    .line 44
    iget-object v1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    new-instance v2, Landroid/widget/RemoteViews;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/mimikko/servant/b$l;->layout_notification_file_task:I

    invoke-direct {v2, v4, v5}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    iput-object v2, v1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 46
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    long-to-int v1, v1

    .line 47
    new-instance v2, Landroid/content/Intent;

    const-class v4, Lcom/mimikko/servant/service/BootstrapService;

    invoke-direct {v2, p1, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "file_system"

    .line 48
    invoke-virtual {v2, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v4, "command"

    const-string v5, "play_and_pause"

    .line 49
    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v4, "info"

    .line 50
    invoke-virtual {v2, v4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 51
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v1, v2, v0}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 52
    iget-object v4, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object v4, v4, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v5, Lcom/mimikko/servant/b$i;->play_and_pause:I

    invoke-virtual {v4, v5, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 54
    new-instance v2, Landroid/content/Intent;

    const-class v4, Lcom/mimikko/servant/service/BootstrapService;

    invoke-direct {v2, p1, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "file_system"

    .line 55
    invoke-virtual {v2, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v4, "command"

    const-string v5, "clear"

    .line 56
    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v4, "info"

    .line 57
    invoke-virtual {v2, v4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 58
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    add-int/2addr v1, v3

    invoke-static {p1, v1, v2, v0}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 59
    iget-object p2, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object p2, p2, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v0, Lcom/mimikko/servant/b$i;->cancel:I

    invoke-virtual {p2, v0, p1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    return-void
.end method

.method private cO(J)Ljava/lang/String;
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DefaultLocale"
        }
    .end annotation

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "%.2f"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    long-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p1, p1, p2

    const/high16 p2, 0x44800000    # 1024.0f

    div-float/2addr p1, p2

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v2, p2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "M"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public f(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 7
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 64
    invoke-static {p2}, Lcom/mimikko/servant/service/filesystem/task/a;->i(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)I

    move-result v0

    .line 65
    sget-object v1, Ldef/bld$1;->djy:[I

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayC()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 72
    :pswitch_0
    iget-object v1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object v1, v1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v3, Lcom/mimikko/servant/b$i;->play_and_pause:I

    const/16 v4, 0x8

    invoke-virtual {v1, v3, v4}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 73
    iget-object v1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object v1, v1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v3, Lcom/mimikko/servant/b$i;->cancel:I

    invoke-virtual {v1, v3, v4}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 74
    iget-object v1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object v1, v1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v3, Lcom/mimikko/servant/b$i;->title:I

    sget v4, Lcom/mimikko/servant/b$n;->unzip:I

    invoke-virtual {p1, v4}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    goto :goto_0

    .line 67
    :pswitch_1
    iget-object v1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object v1, v1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v3, Lcom/mimikko/servant/b$i;->play_and_pause:I

    invoke-virtual {v1, v3, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 68
    iget-object v1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object v1, v1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v3, Lcom/mimikko/servant/b$i;->cancel:I

    invoke-virtual {v1, v3, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 69
    iget-object v1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object v1, v1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v3, Lcom/mimikko/servant/b$i;->title:I

    sget v4, Lcom/mimikko/servant/b$n;->download:I

    invoke-virtual {p1, v4}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 79
    :goto_0
    sget-object v1, Ldef/bld$1;->dfZ:[I

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v3

    aget v1, v1, v3

    const/16 v3, 0x64

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_1

    goto/16 :goto_2

    .line 93
    :pswitch_2
    iget-object p1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object p1, p1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v1, Lcom/mimikko/servant/b$i;->progressBar:I

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/RemoteViews;->setProgressBar(IIIZ)V

    .line 94
    iget-object p1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object p1, p1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v0, Lcom/mimikko/servant/b$i;->content:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayE()J

    move-result-wide v5

    invoke-direct {p0, v5, v6}, Ldef/bld;->cO(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayD()J

    move-result-wide v5

    invoke-direct {p0, v5, v6}, Ldef/bld;->cO(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 95
    iget-boolean p1, p0, Ldef/bld;->lh:Z

    if-eqz p1, :cond_0

    .line 96
    iget-object p1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object p1, p1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v0, Lcom/mimikko/servant/b$i;->play_and_pause:I

    const v1, 0x1080024

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 98
    :cond_0
    iput-boolean v2, p0, Ldef/bld;->lh:Z

    goto :goto_1

    .line 85
    :pswitch_3
    iget-object p1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object p1, p1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v1, Lcom/mimikko/servant/b$i;->progressBar:I

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/RemoteViews;->setProgressBar(IIIZ)V

    .line 86
    iget-object p1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object p1, p1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v0, Lcom/mimikko/servant/b$i;->content:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayE()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Ldef/bld;->cO(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayD()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Ldef/bld;->cO(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 87
    iget-boolean p1, p0, Ldef/bld;->lh:Z

    if-nez p1, :cond_1

    .line 88
    iget-object p1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object p1, p1, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v0, Lcom/mimikko/servant/b$i;->play_and_pause:I

    const v1, 0x1080023

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 90
    :cond_1
    iput-boolean v4, p0, Ldef/bld;->lh:Z

    goto :goto_1

    .line 81
    :pswitch_4
    iget-object v0, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object v0, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v1, Lcom/mimikko/servant/b$i;->progressBar:I

    const/16 v2, 0x32

    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/widget/RemoteViews;->setProgressBar(IIIZ)V

    .line 82
    iget-object v0, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    iget-object v0, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    sget v1, Lcom/mimikko/servant/b$i;->content:I

    sget v2, Lcom/mimikko/servant/b$n;->space_computation:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    :goto_1
    const/4 v2, 0x1

    :goto_2
    if-eqz v2, :cond_2

    .line 109
    iget-object p1, p0, Ldef/bld;->mNotificationManager:Landroid/app/NotificationManager;

    if-eqz p1, :cond_2

    .line 110
    iget-object p1, p0, Ldef/bld;->mNotificationManager:Landroid/app/NotificationManager;

    const-string v0, "FileTaskNotification"

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result p2

    add-int/lit16 p2, p2, 0x3e8

    iget-object v1, p0, Ldef/bld;->mNotification:Landroid/app/Notification;

    invoke-virtual {p1, v0, p2, v1}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method public h(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 3
    .param p1    # Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "NotificationHandler"

    .line 115
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cancel: info="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    iget-object v0, p0, Ldef/bld;->mNotificationManager:Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    .line 117
    iget-object v0, p0, Ldef/bld;->mNotificationManager:Landroid/app/NotificationManager;

    const-string v1, "FileTaskNotification"

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result p1

    add-int/lit16 p1, p1, 0x3e8

    invoke-virtual {v0, v1, p1}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method
