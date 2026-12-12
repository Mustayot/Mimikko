.class public Lcom/liulishuo/filedownloader/services/FileDownloadService;
.super Landroid/app/Service;
.source "FileDownloadService.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "Registered"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/liulishuo/filedownloader/services/FileDownloadService$SeparateProcessService;,
        Lcom/liulishuo/filedownloader/services/FileDownloadService$SharedMainProcessService;
    }
.end annotation


# instance fields
.field private bAU:Lcom/liulishuo/filedownloader/services/j;

.field private bAV:Ldef/anr;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private j(Landroid/content/Intent;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "is_foreground"

    const/4 v1, 0x0

    .line 88
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 90
    invoke-static {}, Ldef/aof;->TO()Ldef/aof;

    move-result-object p1

    .line 91
    invoke-virtual {p1}, Ldef/aof;->TR()Lcom/liulishuo/filedownloader/services/i;

    move-result-object p1

    .line 92
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/services/i;->Vr()Z

    move-result v0

    if-eqz v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_2

    .line 94
    new-instance v0, Landroid/app/NotificationChannel;

    .line 95
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/services/i;->Vp()Ljava/lang/String;

    move-result-object v2

    .line 96
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/services/i;->Vq()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-direct {v0, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v2, "notification"

    .line 100
    invoke-virtual {p0, v2}, Lcom/liulishuo/filedownloader/services/FileDownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    if-nez v2, :cond_1

    return-void

    .line 102
    :cond_1
    invoke-virtual {v2, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 104
    :cond_2
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/services/i;->Vo()I

    move-result v0

    invoke-virtual {p1, p0}, Lcom/liulishuo/filedownloader/services/i;->bE(Landroid/content/Context;)Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/liulishuo/filedownloader/services/FileDownloadService;->startForeground(ILandroid/app/Notification;)V

    .line 105
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_3

    const-string v0, "run service foreground with config: %s"

    const/4 v2, 0x1

    .line 106
    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    invoke-static {p0, v0, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/FileDownloadService;->bAU:Lcom/liulishuo/filedownloader/services/j;

    invoke-interface {v0, p1}, Lcom/liulishuo/filedownloader/services/j;->onBind(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object p1

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 54
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 55
    invoke-static {p0}, Ldef/apb;->bG(Landroid/content/Context;)V

    .line 59
    :try_start_0
    invoke-static {}, Ldef/apd;->Vw()Ldef/apd;

    move-result-object v0

    iget v0, v0, Ldef/apd;->bBx:I

    .line 58
    invoke-static {v0}, Ldef/apf;->iU(I)V

    .line 61
    invoke-static {}, Ldef/apd;->Vw()Ldef/apd;

    move-result-object v0

    iget-wide v0, v0, Ldef/apd;->bBy:J

    .line 60
    invoke-static {v0, v1}, Ldef/apf;->bT(J)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 63
    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 66
    :goto_0
    new-instance v0, Lcom/liulishuo/filedownloader/services/g;

    invoke-direct {v0}, Lcom/liulishuo/filedownloader/services/g;-><init>()V

    .line 68
    invoke-static {}, Ldef/apd;->Vw()Ldef/apd;

    move-result-object v1

    iget-boolean v1, v1, Ldef/apd;->bBA:Z

    if-eqz v1, :cond_0

    .line 69
    new-instance v1, Lcom/liulishuo/filedownloader/services/e;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-direct {v1, v2, v0}, Lcom/liulishuo/filedownloader/services/e;-><init>(Ljava/lang/ref/WeakReference;Lcom/liulishuo/filedownloader/services/g;)V

    iput-object v1, p0, Lcom/liulishuo/filedownloader/services/FileDownloadService;->bAU:Lcom/liulishuo/filedownloader/services/j;

    goto :goto_1

    .line 71
    :cond_0
    new-instance v1, Lcom/liulishuo/filedownloader/services/d;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-direct {v1, v2, v0}, Lcom/liulishuo/filedownloader/services/d;-><init>(Ljava/lang/ref/WeakReference;Lcom/liulishuo/filedownloader/services/g;)V

    iput-object v1, p0, Lcom/liulishuo/filedownloader/services/FileDownloadService;->bAU:Lcom/liulishuo/filedownloader/services/j;

    .line 74
    :goto_1
    invoke-static {}, Ldef/anr;->Tu()V

    .line 75
    new-instance v0, Ldef/anr;

    iget-object v1, p0, Lcom/liulishuo/filedownloader/services/FileDownloadService;->bAU:Lcom/liulishuo/filedownloader/services/j;

    check-cast v1, Ldef/aos;

    invoke-direct {v0, v1}, Ldef/anr;-><init>(Ldef/aos;)V

    iput-object v0, p0, Lcom/liulishuo/filedownloader/services/FileDownloadService;->bAV:Ldef/anr;

    .line 76
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/FileDownloadService;->bAV:Ldef/anr;

    invoke-virtual {v0}, Ldef/anr;->Tv()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/FileDownloadService;->bAV:Ldef/anr;

    invoke-virtual {v0}, Ldef/anr;->Tw()V

    const/4 v0, 0x1

    .line 114
    invoke-virtual {p0, v0}, Lcom/liulishuo/filedownloader/services/FileDownloadService;->stopForeground(Z)V

    .line 115
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/FileDownloadService;->bAU:Lcom/liulishuo/filedownloader/services/j;

    invoke-interface {v0, p1, p2, p3}, Lcom/liulishuo/filedownloader/services/j;->a(Landroid/content/Intent;II)V

    .line 82
    invoke-direct {p0, p1}, Lcom/liulishuo/filedownloader/services/FileDownloadService;->j(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method
