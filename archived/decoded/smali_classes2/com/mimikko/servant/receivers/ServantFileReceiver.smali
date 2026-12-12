.class public Lcom/mimikko/servant/receivers/ServantFileReceiver;
.super Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;
.source "ServantFileReceiver.java"


# static fields
.field public static TAG:Ljava/lang/String;


# instance fields
.field private diz:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ldef/bgp;->APPLICATION_ID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".tag_servant_file"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;-><init>()V

    const/16 v0, 0x7d0

    .line 53
    iput v0, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver;->diz:I

    return-void
.end method

.method private a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 2
    .param p3    # Lcom/mimikko/servant/beans/ServantFileAction;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 65
    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->DOWNLOAD:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayC()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 66
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->b(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V

    goto :goto_0

    .line 67
    :cond_0
    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->UNZIP:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayC()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 68
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->c(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 141
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 142
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    long-to-int p4, v1

    .line 143
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x8000000

    invoke-static {v1, p4, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p4

    .line 144
    new-instance v0, Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "mimikkoui"

    invoke-direct {v0, v1, v2}, Landroid/support/v4/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 145
    sget v1, Lcom/mimikko/servant/b$h;->avatar_momona:I

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setSmallIcon(I)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 146
    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setPriority(I)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v0

    .line 147
    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v0

    .line 148
    invoke-virtual {v0, p4}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object p4

    .line 149
    invoke-virtual {p4, p2}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object p4

    .line 150
    invoke-virtual {p4, p3}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object p4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ","

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 151
    invoke-virtual {p4, p2}, Landroid/support/v4/app/NotificationCompat$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object p2

    .line 152
    invoke-virtual {p2}, Landroid/support/v4/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p2

    const-string p3, "notification"

    .line 153
    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    if-eqz p1, :cond_0

    .line 155
    sget-object p3, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    iget p4, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver;->diz:I

    add-int/lit8 v0, p4, 0x1

    iput v0, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver;->diz:I

    invoke-virtual {p1, p3, p4, p2}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    :cond_0
    return-void
.end method

.method private synthetic a(Lcom/mimikko/servant/beans/ServantFileAction;Landroid/content/Context;)V
    .locals 0

    .line 115
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantFileAction;->getServantId()Ljava/lang/String;

    move-result-object p1

    .line 116
    invoke-direct {p0, p2, p1}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->al(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/servant/beans/ServantFileAction;Ljava/lang/Integer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 222
    sget-object v0, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadServantActionData suc fileAction="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", addSize="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/servant/beans/ServantFileAction;Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 224
    sget-object v0, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadServantActionData error fileAction="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/receivers/ServantFileReceiver;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method private al(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 173
    :cond_0
    new-instance v0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;-><init>(Lcom/mimikko/servant/receivers/ServantFileReceiver;Ljava/lang/String;Landroid/content/Context;)V

    invoke-static {p2, v0}, Lcom/mimikko/servant/utils/g;->a(Ljava/lang/String;Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V

    return-void
.end method

.method private b(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 3
    .param p3    # Lcom/mimikko/servant/beans/ServantFileAction;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 73
    sget-object v0, Lcom/mimikko/servant/receivers/ServantFileReceiver$2;->dfZ:[I

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 82
    :pswitch_0
    sget p2, Lcom/mimikko/servant/b$n;->servant_download_failed:I

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 75
    :pswitch_1
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayB()Ljava/lang/String;

    move-result-object p2

    .line 76
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getServantId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getServantId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 79
    :goto_0
    sget-object v1, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    new-instance v2, Lcom/mimikko/servant/beans/ServantFileAction;

    invoke-direct {v2, p3}, Lcom/mimikko/servant/beans/ServantFileAction;-><init>(Lcom/mimikko/servant/beans/ServantFileAction;)V

    invoke-static {p1, p2, v0, v1, v2}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Parcelable;)V

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private b(Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 213
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantFileAction;->getServantId()Ljava/lang/String;

    move-result-object v0

    .line 214
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantFileAction;->getLanguage()Ljava/lang/String;

    move-result-object v1

    .line 215
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantFileAction;->getLevel()I

    move-result v2

    .line 216
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 219
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantFileAction;->getNickName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "\u9ed8\u8ba4\u79f0\u547c"

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantFileAction;->getNickName()Ljava/lang/String;

    move-result-object v3

    .line 220
    :goto_0
    invoke-static {v0, v1, v2, v3}, Lcom/mimikko/servant/utils/g;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    .line 221
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$9AnXZS7x1UFGFVZWrMjq4Z59i88;

    invoke-direct {v1, p1}, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$9AnXZS7x1UFGFVZWrMjq4Z59i88;-><init>(Lcom/mimikko/servant/beans/ServantFileAction;)V

    new-instance v2, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$4RNkNzLmbkas2VR1nIorFVypqFY;

    invoke-direct {v2, p1}, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$4RNkNzLmbkas2VR1nIorFVypqFY;-><init>(Lcom/mimikko/servant/beans/ServantFileAction;)V

    .line 222
    invoke-virtual {v0, v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private c(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 6

    .line 90
    sget-object v0, Lcom/mimikko/servant/receivers/ServantFileReceiver$2;->dfZ:[I

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    const-string v0, "tag_for_test"

    .line 127
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getTag()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    .line 130
    :cond_0
    invoke-direct {p0, p2}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->d(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    const-string p2, "\u89e3\u538b\u5931\u8d25\uff0c\u8bf7\u91cd\u65b0\u4e0b\u8f7d"

    .line 131
    invoke-static {p1, p2}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    .line 92
    :pswitch_1
    sget-object v0, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUnzip COMPLETE action is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getServantId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 94
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getServantId()Ljava/lang/String;

    move-result-object v0

    .line 95
    :goto_0
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mimikko/common/config/enums/Language;->from(Ljava/lang/String;)Lcom/mimikko/common/config/enums/Language;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 96
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getHandler()Ljava/lang/String;

    move-result-object v4

    const-string v5, "language"

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 97
    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->P(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 98
    sget v4, Lcom/mimikko/servant/b$n;->servant_package_complete_format:I

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v3

    .line 99
    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/Language;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v2

    const/4 v0, 0x2

    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getLevel()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v0

    .line 98
    invoke-virtual {p1, v4, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 100
    sget v1, Lcom/mimikko/servant/b$n;->servant_goto_my_servant:I

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 101
    const-class v2, Lcom/mimikko/servant/function/myservant/MyServantActivity;

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    .line 103
    invoke-direct {p0, p3}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->b(Lcom/mimikko/servant/beans/ServantFileAction;)V

    goto/16 :goto_1

    .line 104
    :cond_2
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getHandler()Ljava/lang/String;

    move-result-object v1

    const-string v4, "servant_appearance"

    invoke-static {v1, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 105
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 106
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->hR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v4, "#"

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 108
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getTag()Ljava/lang/String;

    move-result-object v1

    const-string v4, "#"

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    .line 109
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getMd5()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v1, v4}, Lcom/mimikko/servant/utils/g;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    sget v1, Lcom/mimikko/servant/b$n;->servant_appearance_complete:I

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v3

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 111
    sget v1, Lcom/mimikko/servant/b$n;->servant_goto_my_servant_appearance:I

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 112
    const-class v2, Lcom/mimikko/servant/function/myservant/MyServantActivity;

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    goto :goto_1

    .line 113
    :cond_3
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getHandler()Ljava/lang/String;

    move-result-object v0

    const-string v1, "servant"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 114
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$3ZylqmxpDPglytoY08wxfEF5nw0;

    invoke-direct {v1, p0, p3, p1}, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$3ZylqmxpDPglytoY08wxfEF5nw0;-><init>(Lcom/mimikko/servant/receivers/ServantFileReceiver;Lcom/mimikko/servant/beans/ServantFileAction;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_1
    const-string p1, "tag_for_test"

    .line 119
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getTag()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    return-void

    .line 122
    :cond_5
    invoke-direct {p0, p2}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->d(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private d(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 163
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mimikko/download"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 164
    sget-object v0, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unzip finish, delete file url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    :cond_0
    return-void
.end method

.method public static synthetic lambda$3ZylqmxpDPglytoY08wxfEF5nw0(Lcom/mimikko/servant/receivers/ServantFileReceiver;Lcom/mimikko/servant/beans/ServantFileAction;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->a(Lcom/mimikko/servant/beans/ServantFileAction;Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$4RNkNzLmbkas2VR1nIorFVypqFY(Lcom/mimikko/servant/beans/ServantFileAction;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->a(Lcom/mimikko/servant/beans/ServantFileAction;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$9AnXZS7x1UFGFVZWrMjq4Z59i88(Lcom/mimikko/servant/beans/ServantFileAction;Ljava/lang/Integer;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->a(Lcom/mimikko/servant/beans/ServantFileAction;Ljava/lang/Integer;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 58
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getTag()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 59
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayG()Landroid/os/Parcelable;

    move-result-object v0

    instance-of v0, v0, Lcom/mimikko/servant/beans/ServantFileAction;

    if-eqz v0, :cond_0

    .line 60
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayG()Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/beans/ServantFileAction;

    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V

    :cond_0
    return-void
.end method
