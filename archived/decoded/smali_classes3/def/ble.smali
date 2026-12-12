.class public Ldef/ble;
.super Lcom/mimikko/servant/service/a;
.source "MediaService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MediaService"

.field public static final djL:Ljava/lang/String; = "media"

.field public static final djM:Ljava/lang/String; = "media_play"

.field public static final djN:Ljava/lang/String; = "media_stop"

.field public static final djO:Ljava/lang/String; = "media_info"

.field public static final djP:Ljava/lang/String; = "media_decrypt"


# instance fields
.field private djQ:Ldef/blf;


# direct methods
.method public constructor <init>(Lcom/mimikko/servant/service/BootstrapService;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/mimikko/servant/service/a;-><init>(Landroid/app/Service;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Ldef/ble;->djQ:Ldef/blf;

    return-void
.end method

.method public static playSound(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/MediaInfo;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/servant_service/MediaInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "MediaPlayer"

    .line 70
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimikko/servant/service/BootstrapService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "command"

    const-string v2, "media_play"

    .line 73
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "media_info"

    .line 74
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string p1, "media"

    .line 75
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 76
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "MediaService"

    const-string v0, "playSound"

    .line 78
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public static stopPlaySound(Landroid/content/Context;)V
    .locals 3

    .line 84
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimikko/servant/service/BootstrapService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "command"

    const-string v2, "media_stop"

    .line 85
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "media"

    .line 86
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 87
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "MediaService"

    const-string v1, "stopMediaPlayer"

    .line 89
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;IZZ)V
    .locals 1

    .line 66
    iget-object v0, p0, Ldef/ble;->djQ:Ldef/blf;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldef/blf;->a(Ljava/lang/String;IZZ)V

    return-void
.end method

.method public ayt()Ljava/lang/String;
    .locals 1

    const-string v0, "media"

    return-object v0
.end method

.method public b(Ljava/lang/String;Landroid/content/Intent;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 50
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x739e22af

    if-eq v0, v1, :cond_1

    const v1, 0x739f9f7d

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "media_stop"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const-string v0, "media_play"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, -0x1

    :goto_1
    packed-switch p1, :pswitch_data_0

    goto :goto_2

    .line 58
    :pswitch_0
    iget-object p1, p0, Ldef/ble;->djQ:Ldef/blf;

    invoke-virtual {p1}, Ldef/blf;->stop()V

    goto :goto_2

    :pswitch_1
    const-string p1, "media_info"

    .line 52
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;

    if-eqz p1, :cond_3

    .line 54
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->getStreamType()I

    move-result v0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->isLoop()Z

    move-result v1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->isDecrypt()Z

    move-result p1

    invoke-virtual {p0, p2, v0, v1, p1}, Ldef/ble;->a(Ljava/lang/String;IZZ)V

    :cond_3
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onCreate()V
    .locals 2

    .line 31
    invoke-super {p0}, Lcom/mimikko/servant/service/a;->onCreate()V

    const-string v0, "MediaService"

    const-string v1, "onCreate: "

    .line 32
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    new-instance v0, Ldef/blf;

    iget-object v1, p0, Ldef/ble;->diF:Landroid/app/Service;

    invoke-direct {v0, v1}, Ldef/blf;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldef/ble;->djQ:Ldef/blf;

    return-void
.end method

.method public onDestroy()V
    .locals 2

    const-string v0, "MediaService"

    const-string v1, "onDestroy: "

    .line 38
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    iget-object v0, p0, Ldef/ble;->djQ:Ldef/blf;

    invoke-virtual {v0}, Ldef/blf;->release()V

    .line 40
    invoke-super {p0}, Lcom/mimikko/servant/service/a;->onDestroy()V

    return-void
.end method
