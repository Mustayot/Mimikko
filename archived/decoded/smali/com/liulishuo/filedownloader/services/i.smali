.class public Lcom/liulishuo/filedownloader/services/i;
.super Ljava/lang/Object;
.source "ForegroundServiceConfig.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x1a
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/liulishuo/filedownloader/services/i$a;
    }
.end annotation


# static fields
.field private static final bBd:Ljava/lang/String; = "filedownloader_channel"

.field private static final bBe:Ljava/lang/String; = "Filedownloader"

.field private static final bBf:I = 0x1080002


# instance fields
.field private aIU:I

.field private aIW:Landroid/app/Notification;

.field private bBa:Ljava/lang/String;

.field private bBb:Ljava/lang/String;

.field private bBc:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/liulishuo/filedownloader/services/i$1;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/i;-><init>()V

    return-void
.end method

.method private bF(Landroid/content/Context;)Landroid/app/Notification;
    .locals 4

    .line 88
    sget v0, Ldef/ant$a;->default_filedownloader_notification_title:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 89
    sget v1, Ldef/ant$a;->default_filedownloader_notification_content:I

    .line 90
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 91
    new-instance v2, Landroid/app/Notification$Builder;

    iget-object v3, p0, Lcom/liulishuo/filedownloader/services/i;->bBa:Ljava/lang/String;

    invoke-direct {v2, p1, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 92
    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    const v0, 0x1080002

    .line 93
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 94
    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public Vo()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/liulishuo/filedownloader/services/i;->aIU:I

    return v0
.end method

.method public Vp()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/i;->bBa:Ljava/lang/String;

    return-object v0
.end method

.method public Vq()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/i;->bBb:Ljava/lang/String;

    return-object v0
.end method

.method public Vr()Z
    .locals 1

    .line 64
    iget-boolean v0, p0, Lcom/liulishuo/filedownloader/services/i;->bBc:Z

    return v0
.end method

.method public a(Landroid/app/Notification;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/i;->aIW:Landroid/app/Notification;

    return-void
.end method

.method public bE(Landroid/content/Context;)Landroid/app/Notification;
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/i;->aIW:Landroid/app/Notification;

    if-nez v0, :cond_1

    .line 55
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_0

    const-string v0, "build default notification"

    const/4 v1, 0x0

    .line 56
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 58
    :cond_0
    invoke-direct {p0, p1}, Lcom/liulishuo/filedownloader/services/i;->bF(Landroid/content/Context;)Landroid/app/Notification;

    move-result-object p1

    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/i;->aIW:Landroid/app/Notification;

    .line 60
    :cond_1
    iget-object p1, p0, Lcom/liulishuo/filedownloader/services/i;->aIW:Landroid/app/Notification;

    return-object p1
.end method

.method public cq(Z)V
    .locals 0

    .line 84
    iput-boolean p1, p0, Lcom/liulishuo/filedownloader/services/i;->bBc:Z

    return-void
.end method

.method public dH(Ljava/lang/String;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/i;->bBa:Ljava/lang/String;

    return-void
.end method

.method public dI(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/liulishuo/filedownloader/services/i;->bBb:Ljava/lang/String;

    return-void
.end method

.method public iR(I)V
    .locals 0

    .line 68
    iput p1, p0, Lcom/liulishuo/filedownloader/services/i;->aIU:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ForegroundServiceConfig{notificationId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/liulishuo/filedownloader/services/i;->aIU:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", notificationChannelId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/liulishuo/filedownloader/services/i;->bBa:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", notificationChannelName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/liulishuo/filedownloader/services/i;->bBb:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", notification="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/liulishuo/filedownloader/services/i;->aIW:Landroid/app/Notification;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", needRecreateChannelId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/liulishuo/filedownloader/services/i;->bBc:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
