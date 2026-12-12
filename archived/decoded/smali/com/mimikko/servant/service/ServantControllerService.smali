.class public Lcom/mimikko/servant/service/ServantControllerService;
.super Landroid/app/Service;
.source "ServantControllerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/service/ServantControllerService$a;
    }
.end annotation


# static fields
.field public static final INVALID_ID:I = -0x1

.field public static final TAG:Ljava/lang/String; = "ServantControllerService"

.field public static final diH:J = 0x4e20L


# instance fields
.field private bQt:Z

.field private cXQ:Landroid/os/Binder;

.field private cgu:Ljava/lang/Runnable;

.field private chr:Ljava/lang/Runnable;

.field public dhL:Lcom/mimikko/servant/utils/f;

.field private diI:J

.field private diJ:I

.field private diK:I

.field private diL:J

.field private diM:Lcom/mimikko/servant/service/ServantControllerService$a;

.field private diN:Z

.field private diO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field diP:Ldef/bra;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation
.end field

.field private diQ:Lcom/mimikko/servant/receivers/NetworkReceiver;

.field private diR:Lcom/mimikko/servant/receivers/BatteryReceiver;

.field private diS:Landroid/os/HandlerThread;

.field private diT:Lio/reactivex/Scheduler;

.field final diU:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;",
            ">;"
        }
    .end annotation
.end field

.field private diV:Lcom/mimikko/servant/receivers/ServantFileReceiver;

.field private diW:Landroid/content/BroadcastReceiver;

.field private diX:Landroid/content/BroadcastReceiver;

.field private mHandler:Landroid/os/Handler;

.field private mRandom:Ljava/util/Random;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 169
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const-wide/16 v0, 0x0

    .line 74
    iput-wide v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diI:J

    const/4 v2, 0x0

    .line 76
    iput v2, p0, Lcom/mimikko/servant/service/ServantControllerService;->diJ:I

    .line 77
    iput-boolean v2, p0, Lcom/mimikko/servant/service/ServantControllerService;->bQt:Z

    const/4 v2, -0x1

    .line 78
    iput v2, p0, Lcom/mimikko/servant/service/ServantControllerService;->diK:I

    .line 79
    iput-wide v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diL:J

    .line 80
    new-instance v0, Lcom/mimikko/servant/service/ServantControllerService$a;

    invoke-direct {v0}, Lcom/mimikko/servant/service/ServantControllerService$a;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diM:Lcom/mimikko/servant/service/ServantControllerService$a;

    .line 84
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->mRandom:Ljava/util/Random;

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diO:Ljava/util/List;

    .line 97
    new-instance v0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$1Ii6S7-09cxrLgZXf1yKqP0zi04;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$1Ii6S7-09cxrLgZXf1yKqP0zi04;-><init>(Lcom/mimikko/servant/service/ServantControllerService;)V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->cgu:Ljava/lang/Runnable;

    .line 103
    new-instance v0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$UYRHypmjMqH6By0TP24tUr3NTJI;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$UYRHypmjMqH6By0TP24tUr3NTJI;-><init>(Lcom/mimikko/servant/service/ServantControllerService;)V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->chr:Ljava/lang/Runnable;

    .line 109
    new-instance v0, Lcom/mimikko/servant/service/ServantControllerService$1;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/service/ServantControllerService$1;-><init>(Lcom/mimikko/servant/service/ServantControllerService;)V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->cXQ:Landroid/os/Binder;

    .line 156
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    .line 158
    new-instance v0, Lcom/mimikko/servant/receivers/ServantFileReceiver;

    invoke-direct {v0}, Lcom/mimikko/servant/receivers/ServantFileReceiver;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diV:Lcom/mimikko/servant/receivers/ServantFileReceiver;

    .line 160
    new-instance v0, Lcom/mimikko/servant/service/ServantControllerService$2;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/service/ServantControllerService$2;-><init>(Lcom/mimikko/servant/service/ServantControllerService;)V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diW:Landroid/content/BroadcastReceiver;

    .line 541
    new-instance v0, Lcom/mimikko/servant/service/ServantControllerService$3;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/service/ServantControllerService$3;-><init>(Lcom/mimikko/servant/service/ServantControllerService;)V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diX:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private static synthetic C(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "ServantControllerService"

    const-string v1, "setupOrder: "

    .line 390
    invoke-static {v0, v1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/service/ServantControllerService;)I
    .locals 0

    .line 68
    iget p0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diK:I

    return p0
.end method

.method static synthetic a(Lcom/mimikko/servant/service/ServantControllerService;I)I
    .locals 0

    .line 68
    iput p1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diK:I

    return p1
.end method

.method private synthetic a(ILjava/lang/String;Ljava/util/List;)Lcom/mimikko/mimikkoui/servant_service/ServantOrder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 359
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->mRandom:Ljava/util/Random;

    .line 360
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/mimikko/servant/models/ServantAction;

    iget v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diJ:I

    .line 359
    invoke-static {p3, v0, p1, p2}, Lcom/mimikko/servant/utils/g;->a(Lcom/mimikko/servant/models/ServantAction;IILjava/lang/String;)Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    move-result-object p1

    return-object p1
.end method

.method private synthetic a(Ljava/lang/String;Ljava/lang/String;ZLcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 364
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/servant/service/ServantControllerService;->hN(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x2e

    .line 365
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v1, :cond_0

    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getPriority()I

    move-result v1

    const/4 v4, 0x2

    if-ne v1, v4, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v4, "ServantControllerService"

    .line 366
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " in setupOrder mIsL2dAlive="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/mimikko/servant/service/ServantControllerService;->bQt:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", servantOrder = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundStr()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", dur = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getDurMsec()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", streamType = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getStreamType()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", isIdle = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", fromPackage = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 366
    invoke-static {v4, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    invoke-virtual {p4, p2}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->setSrc(Ljava/lang/String;)V

    if-eqz p3, :cond_1

    .line 371
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mimikko/servant/utils/f;->isMute()Z

    move-result p2

    if-nez p2, :cond_1

    .line 372
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->isSoundExist()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 373
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->hf(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_1

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    const-string v4, "tap_"

    .line 374
    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 375
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mimikko/servant/utils/f;->aza()Z

    move-result v4

    xor-int/2addr v4, v3

    and-int/2addr p2, v4

    :cond_2
    if-nez v0, :cond_4

    .line 377
    iget-boolean v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->bQt:Z

    if-eqz v0, :cond_3

    if-nez v1, :cond_3

    .line 378
    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getStreamType()I

    move-result v0

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_ALARM:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v1

    if-ne v0, v1, :cond_4

    :cond_3
    if-eqz p3, :cond_5

    .line 381
    invoke-virtual {p4, p2}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->setNeedPlaySound(Z)V

    .line 382
    invoke-virtual {p0, p4, v3}, Lcom/mimikko/servant/service/ServantControllerService;->b(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;Z)V

    goto :goto_2

    .line 385
    :cond_4
    invoke-virtual {p4, p2}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->setNeedPlaySound(Z)V

    .line 386
    invoke-virtual {p0, p4, v2}, Lcom/mimikko/servant/service/ServantControllerService;->b(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;Z)V

    .line 388
    :cond_5
    :goto_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "ServantControllerService#setupOrder#"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/service/ServantControllerService;Landroid/content/Intent;)Z
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lcom/mimikko/servant/service/ServantControllerService;->r(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/mimikko/servant/service/ServantControllerService;Z)Z
    .locals 0

    .line 68
    iput-boolean p1, p0, Lcom/mimikko/servant/service/ServantControllerService;->bQt:Z

    return p1
.end method

.method private synthetic afE()V
    .locals 3

    const-string v0, "ServantControllerService"

    .line 98
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mIdleRunnable mCurrentPriority="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/servant/service/ServantControllerService;->diJ:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 99
    iput v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diJ:I

    .line 100
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diM:Lcom/mimikko/servant/service/ServantControllerService$a;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/ServantControllerService$a;->reset()V

    .line 101
    invoke-virtual {p0}, Lcom/mimikko/servant/service/ServantControllerService;->ayw()V

    return-void
.end method

.method private synthetic ak(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 268
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diO:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 269
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diO:Ljava/util/List;

    const-string v1, "sleep"

    .line 271
    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asF()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "tap_"

    .line 272
    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "awake"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "sleep_idle"

    .line 276
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    :goto_0
    const-string v1, "awake"

    .line 273
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 274
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diI:J

    goto :goto_1

    .line 279
    :cond_2
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->fE(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 280
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 281
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 283
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 284
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    const-string v1, "ServantControllerService"

    .line 287
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " setupOrder actionNames = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", mCurrentPriority = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/mimikko/servant/service/ServantControllerService;->diJ:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 291
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 294
    invoke-static {v3}, Lcom/mimikko/servant/utils/a;->jO(Ljava/lang/String;)Lcom/mimikko/servant/models/ActionCategory;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 301
    invoke-virtual {v3}, Lcom/mimikko/servant/models/ActionCategory;->getPriority()I

    move-result v4

    iget v5, p0, Lcom/mimikko/servant/service/ServantControllerService;->diJ:I

    if-gt v4, v5, :cond_5

    iget-wide v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diL:J

    .line 302
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-lez v8, :cond_5

    iget v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diK:I

    if-ltz v4, :cond_4

    iget-object v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diM:Lcom/mimikko/servant/service/ServantControllerService$a;

    iget v4, v4, Lcom/mimikko/servant/service/ServantControllerService$a;->diZ:I

    iget v5, p0, Lcom/mimikko/servant/service/ServantControllerService;->diK:I

    if-eq v4, v5, :cond_4

    iget-object v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diM:Lcom/mimikko/servant/service/ServantControllerService$a;

    iget-boolean v4, v4, Lcom/mimikko/servant/service/ServantControllerService$a;->dja:Z

    if-nez v4, :cond_4

    .line 305
    :cond_5
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->azd()Ljava/lang/String;

    move-result-object v1

    const-string v4, "\u9ed8\u8ba4\u79f0\u547c"

    invoke-static {v1, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_6

    .line 306
    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diP:Ldef/bra;

    const-class v5, Lcom/mimikko/servant/models/ServantActionEntity;

    new-array v6, v4, [Lio/requery/meta/n;

    invoke-virtual {v1, v5, v6}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v1

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->CATEGORY_ID:Lio/requery/meta/n;

    .line 307
    invoke-virtual {v3}, Lcom/mimikko/servant/models/ActionCategory;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v1, v5}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v1

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 308
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v1, v5}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    .line 309
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v6

    invoke-virtual {v6}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v1, v5}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 310
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v6

    invoke-virtual {v6}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v6

    invoke-virtual {v6}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v1, v5}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->NICKNAME:Lio/requery/meta/n;

    .line 311
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v6

    invoke-virtual {v6}, Lcom/mimikko/servant/utils/f;->azd()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v1, v5}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    .line 312
    invoke-interface {v1}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/brc;

    invoke-virtual {v1}, Ldef/brc;->ve()Ljava/util/List;

    move-result-object v1

    goto :goto_3

    .line 314
    :cond_6
    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diP:Ldef/bra;

    const-class v5, Lcom/mimikko/servant/models/ServantActionEntity;

    new-array v6, v4, [Lio/requery/meta/n;

    invoke-virtual {v1, v5, v6}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v1

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->CATEGORY_ID:Lio/requery/meta/n;

    .line 315
    invoke-virtual {v3}, Lcom/mimikko/servant/models/ActionCategory;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v1, v5}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v1

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 316
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v1, v5}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 317
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v6

    invoke-virtual {v6}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v6

    invoke-virtual {v6}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v1, v5}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->NICKNAME:Lio/requery/meta/n;

    .line 318
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v6

    invoke-virtual {v6}, Lcom/mimikko/servant/utils/f;->azd()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v1, v5}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    .line 319
    invoke-interface {v1}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/brc;

    invoke-virtual {v1}, Ldef/brc;->ve()Ljava/util/List;

    move-result-object v1

    :goto_3
    if-eqz v1, :cond_7

    .line 322
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_8

    :cond_7
    const-string v1, "ServantControllerService"

    const-string v5, " setupOrder servantActionEntities == null || servantActionEntities.isEmpty() "

    .line 323
    invoke-static {v1, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 325
    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diP:Ldef/bra;

    const-class v5, Lcom/mimikko/servant/models/ServantActionEntity;

    new-array v4, v4, [Lio/requery/meta/n;

    invoke-virtual {v1, v5, v4}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v1

    sget-object v4, Lcom/mimikko/servant/models/ServantActionEntity;->CATEGORY_ID:Lio/requery/meta/n;

    .line 326
    invoke-virtual {v3}, Lcom/mimikko/servant/models/ActionCategory;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/query/f;

    invoke-interface {v1, v4}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v1

    sget-object v4, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 327
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/query/f;

    invoke-interface {v1, v4}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    sget-object v4, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    .line 328
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v5

    invoke-virtual {v5}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/query/f;

    invoke-interface {v1, v4}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    sget-object v4, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 329
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v5

    invoke-virtual {v5}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v5

    invoke-virtual {v5}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/query/f;

    invoke-interface {v1, v4}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    .line 330
    invoke-interface {v1}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/brc;

    invoke-virtual {v1}, Ldef/brc;->ve()Ljava/util/List;

    move-result-object v1

    :cond_8
    if-eqz v1, :cond_9

    .line 333
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    .line 335
    invoke-virtual {v3}, Lcom/mimikko/servant/models/ActionCategory;->getPriority()I

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diJ:I

    const-string p1, "ServantControllerService"

    .line 336
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " setupOrder  category  servantActionEntities.size="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 337
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", category "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 338
    invoke-virtual {v3}, Lcom/mimikko/servant/models/ActionCategory;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 336
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_9
    const-string v4, "ServantControllerService"

    .line 341
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setupOrder category has none actions category="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 342
    invoke-virtual {v3}, Lcom/mimikko/servant/models/ActionCategory;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 341
    invoke-static {v4, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    invoke-static {p2}, Ldef/beo;->hO(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "ServantControllerService"

    const-string v4, "has no weather voice"

    .line 344
    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v3

    const v4, 0x30027

    invoke-virtual {v3, v4, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    goto/16 :goto_2

    :cond_a
    :goto_4
    if-nez v1, :cond_b

    const-string p1, "ServantControllerService"

    .line 351
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " setupOrder: not found actions = "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 352
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_b
    return-object v1
.end method

.method private synthetic anW()V
    .locals 3

    const-string v0, "ServantControllerService"

    .line 104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mResetRunnable mCurrentPriority="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/servant/service/ServantControllerService;->diJ:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 105
    iput v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diJ:I

    .line 106
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diM:Lcom/mimikko/servant/service/ServantControllerService$a;

    invoke-virtual {v0}, Lcom/mimikko/servant/service/ServantControllerService$a;->reset()V

    return-void
.end method

.method private declared-synchronized axF()Lcom/mimikko/servant/utils/f;
    .locals 1

    monitor-enter p0

    .line 594
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->dhL:Lcom/mimikko/servant/utils/f;

    if-nez v0, :cond_0

    .line 595
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->dhL:Lcom/mimikko/servant/utils/f;

    .line 597
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->dhL:Lcom/mimikko/servant/utils/f;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 593
    monitor-exit p0

    throw v0
.end method

.method private ayu()I
    .locals 3

    .line 177
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "ServantControllerService"

    const-string v2, "beginBroadcastSafely"

    .line 180
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 181
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 182
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    return v0
.end method

.method private ayv()V
    .locals 3

    .line 188
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "ServantControllerService"

    const-string v2, "finishBroadcastSafely: "

    .line 190
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private static synthetic bw(Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 358
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private synthetic cN(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    .line 484
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/service/ServantControllerService;->cM(J)V

    goto :goto_0

    .line 486
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/servant/service/ServantControllerService;->ayw()V

    :goto_0
    return-void
.end method

.method private e(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 4
    .param p1    # Lcom/mimikko/mimikkoui/servant_service/ServantOrder;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 234
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diM:Lcom/mimikko/servant/service/ServantControllerService$a;

    const/4 v1, -0x1

    iput v1, v0, Lcom/mimikko/servant/service/ServantControllerService$a;->diZ:I

    .line 235
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diM:Lcom/mimikko/servant/service/ServantControllerService$a;

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/service/ServantControllerService$a;->g(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    .line 236
    invoke-static {p0, p1}, Lcom/mimikko/servant/utils/g;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)Z

    .line 237
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getDurMsec()I

    move-result p1

    .line 239
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diL:J

    .line 240
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->cgu:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 241
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->chr:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 242
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->chr:Ljava/lang/Runnable;

    add-int/lit8 p1, p1, 0xa

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private synthetic f(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 1

    const/4 v0, 0x0

    .line 475
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/servant/service/ServantControllerService;->b(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;Z)V

    return-void
.end method

.method private hN(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "idle"

    .line 420
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "sleep_idle"

    .line 421
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "sleeping"

    .line 422
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public static synthetic lambda$1Ii6S7-09cxrLgZXf1yKqP0zi04(Lcom/mimikko/servant/service/ServantControllerService;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->afE()V

    return-void
.end method

.method public static synthetic lambda$EvYSNyRePAxNUyKGCzmOiAS51SY(Lcom/mimikko/servant/service/ServantControllerService;Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/servant/service/ServantControllerService;->f(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    return-void
.end method

.method public static synthetic lambda$UYRHypmjMqH6By0TP24tUr3NTJI(Lcom/mimikko/servant/service/ServantControllerService;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->anW()V

    return-void
.end method

.method public static synthetic lambda$ZRMcdviy-WLp-_0u_7S5BirBuLA(Lcom/mimikko/servant/service/ServantControllerService;ILjava/lang/String;Ljava/util/List;)Lcom/mimikko/mimikkoui/servant_service/ServantOrder;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/service/ServantControllerService;->a(ILjava/lang/String;Ljava/util/List;)Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$iqTdIoHCRAKVMqNsdvn1IRxxXj8(Ljava/util/List;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/service/ServantControllerService;->bw(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$njUBCMEtZIGp3EQbG_Qf3mVBrXU(Lcom/mimikko/servant/service/ServantControllerService;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/service/ServantControllerService;->ak(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$oNDQlI8frzJ_rLgoComSa-3YzH8(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/service/ServantControllerService;->C(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$tkNSAZVNyGx5-cnqfrLmXEeFta4(Lcom/mimikko/servant/service/ServantControllerService;Ljava/lang/String;Ljava/lang/String;ZLcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/servant/service/ServantControllerService;->a(Ljava/lang/String;Ljava/lang/String;ZLcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    return-void
.end method

.method public static synthetic lambda$xIlZ8oPoxoO_i77hQrwuPfbb9H4(Lcom/mimikko/servant/service/ServantControllerService;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/service/ServantControllerService;->cN(J)V

    return-void
.end method

.method private r(Landroid/content/Intent;)Z
    .locals 6

    .line 462
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    .line 463
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_7

    :cond_0
    const-string v2, "order"

    .line 466
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "order_src"

    .line 467
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/mimikko/servant/beans/ServantOrderSrc;

    if-eqz v2, :cond_1

    .line 469
    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantOrderSrc;->getActionName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantOrderSrc;->getStreamType()I

    move-result v4

    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantOrderSrc;->isNeedPlaySound()Z

    move-result v5

    invoke-virtual {v2}, Lcom/mimikko/servant/beans/ServantOrderSrc;->getSrc()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimikko/servant/service/ServantControllerService;->a(Ljava/lang/String;IZLjava/lang/String;)V

    :cond_1
    const-string v2, "action_servant_order"

    .line 472
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "action_servant_order"

    .line 473
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    if-eqz v2, :cond_2

    .line 475
    iget-object v3, p0, Lcom/mimikko/servant/service/ServantControllerService;->mHandler:Landroid/os/Handler;

    new-instance v4, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$EvYSNyRePAxNUyKGCzmOiAS51SY;

    invoke-direct {v4, p0, v2}, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$EvYSNyRePAxNUyKGCzmOiAS51SY;-><init>(Lcom/mimikko/servant/service/ServantControllerService;Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    const-string v2, "action_debug_mode"

    .line 478
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v0, "action_debug_mode"

    .line 479
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diN:Z

    goto/16 :goto_6

    :cond_3
    const-string v2, "com.mimikko.servant.action.IDLE"

    .line 480
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v0, "idle_delay"

    const-wide/16 v1, 0x0

    .line 481
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    .line 482
    iget-object p1, p0, Lcom/mimikko/servant/service/ServantControllerService;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$xIlZ8oPoxoO_i77hQrwuPfbb9H4;

    invoke-direct {v2, p0, v0, v1}, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$xIlZ8oPoxoO_i77hQrwuPfbb9H4;-><init>(Lcom/mimikko/servant/service/ServantControllerService;J)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_6

    :cond_4
    const-string v2, "reset_pos"

    .line 489
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 490
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->ayu()I

    move-result p1

    :goto_0
    if-ge v1, p1, :cond_5

    .line 493
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;->onResetPos()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v2, "ServantControllerService"

    const-string v3, "onStartCommand: "

    .line 495
    invoke-static {v2, v3, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 498
    :cond_5
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->ayv()V

    goto/16 :goto_6

    :cond_6
    const-string v2, "com.mimikko.servant.action.APPEARANCE_COLOR"

    .line 499
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const-string v0, "appearance"

    .line 500
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/beans/ServantAppearance;

    const-string v2, "color"

    .line 501
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/beans/ServantColor;

    .line 502
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v2

    if-eqz v2, :cond_a

    if-eqz v0, :cond_a

    if-eqz p1, :cond_a

    .line 503
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->ayu()I

    move-result v2

    :goto_2
    if-ge v1, v2, :cond_7

    .line 506
    :try_start_1
    iget-object v3, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearance;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantColor;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;->onReload(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v3

    const-string v4, "ServantControllerService"

    const-string v5, "onStartCommand: "

    .line 508
    invoke-static {v4, v5, v3}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 511
    :cond_7
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->ayv()V

    goto :goto_6

    :cond_8
    const-string p1, "com.mimikko.servant.action.CHANGE_SERVANT"

    .line 513
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 514
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/servant/utils/f;->getAppearanceId()Ljava/lang/String;

    move-result-object p1

    .line 515
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->getColorId()Ljava/lang/String;

    move-result-object v0

    .line 516
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->ayu()I

    move-result v2

    :goto_4
    if-ge v1, v2, :cond_9

    .line 519
    :try_start_2
    iget-object v3, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    invoke-interface {v3, p1, v0}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;->onReload(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_2
    move-exception v3

    const-string v4, "ServantControllerService"

    const-string v5, "onStartCommand: "

    .line 521
    invoke-static {v4, v5, v3}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 524
    :cond_9
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->ayv()V

    :cond_a
    :goto_6
    const/4 p1, 0x1

    return p1

    :cond_b
    :goto_7
    return v1
.end method


# virtual methods
.method public G(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x1

    .line 246
    invoke-virtual {p0, p1, p2, v0}, Lcom/mimikko/servant/service/ServantControllerService;->b(Ljava/lang/String;IZ)V

    return-void
.end method

.method public a(Ljava/lang/String;IZLjava/lang/String;)V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 255
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 258
    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diN:Z

    if-eqz v0, :cond_1

    const-string p1, "ServantControllerService"

    const-string p2, " setupOrder isDebugMode, return"

    .line 259
    invoke-static {p1, p2}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 263
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServantControllerService#setupOrder#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    const-string v0, "ServantControllerService"

    .line 264
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " in setupOrder start actionName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", needPlaySound = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diT:Lio/reactivex/Scheduler;

    .line 266
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$njUBCMEtZIGp3EQbG_Qf3mVBrXU;

    invoke-direct {v1, p0, p4}, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$njUBCMEtZIGp3EQbG_Qf3mVBrXU;-><init>(Lcom/mimikko/servant/service/ServantControllerService;Ljava/lang/String;)V

    .line 267
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$iqTdIoHCRAKVMqNsdvn1IRxxXj8;->INSTANCE:Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$iqTdIoHCRAKVMqNsdvn1IRxxXj8;

    .line 357
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$ZRMcdviy-WLp-_0u_7S5BirBuLA;

    invoke-direct {v1, p0, p2, p1}, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$ZRMcdviy-WLp-_0u_7S5BirBuLA;-><init>(Lcom/mimikko/servant/service/ServantControllerService;ILjava/lang/String;)V

    .line 359
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p2

    new-instance v0, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4;

    invoke-direct {v0, p0, p1, p4, p3}, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4;-><init>(Lcom/mimikko/servant/service/ServantControllerService;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object p1, Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$oNDQlI8frzJ_rLgoComSa-3YzH8;->INSTANCE:Lcom/mimikko/servant/service/-$$Lambda$ServantControllerService$oNDQlI8frzJ_rLgoComSa-3YzH8;

    .line 362
    invoke-virtual {p2, v0, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public declared-synchronized ayw()V
    .locals 7

    monitor-enter p0

    .line 403
    :try_start_0
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asF()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1

    .line 404
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 405
    iget-wide v5, p0, Lcom/mimikko/servant/service/ServantControllerService;->diI:J

    cmp-long v0, v5, v1

    if-eqz v0, :cond_0

    iget-wide v5, p0, Lcom/mimikko/servant/service/ServantControllerService;->diI:J

    const/4 v0, 0x0

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x4e20

    cmp-long v0, v3, v5

    if-ltz v0, :cond_0

    const-string v0, "sleep_idle"

    .line 406
    sget-object v3, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v3

    invoke-virtual {p0, v0, v3}, Lcom/mimikko/servant/service/ServantControllerService;->G(Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    const-string v0, "sleeping"

    .line 408
    sget-object v3, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v3

    invoke-virtual {p0, v0, v3}, Lcom/mimikko/servant/service/ServantControllerService;->G(Ljava/lang/String;I)V

    .line 410
    :goto_0
    iget-wide v3, p0, Lcom/mimikko/servant/service/ServantControllerService;->diI:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_2

    .line 411
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diI:J

    goto :goto_1

    :cond_1
    const-string v0, "idle"

    .line 414
    sget-object v3, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v3

    invoke-virtual {p0, v0, v3}, Lcom/mimikko/servant/service/ServantControllerService;->G(Ljava/lang/String;I)V

    .line 415
    iput-wide v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diI:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 417
    :cond_2
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 402
    monitor-exit p0

    throw v0
.end method

.method public b(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;Z)V
    .locals 6

    if-eqz p1, :cond_7

    .line 196
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->ayu()I

    move-result v0

    const-string v1, "ServantControllerService"

    .line 197
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setmNextOrder events.size="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", mAliveId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/mimikko/servant/service/ServantControllerService;->diK:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", isForce="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    .line 199
    invoke-direct {p0, p1}, Lcom/mimikko/servant/service/ServantControllerService;->e(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    goto/16 :goto_4

    .line 201
    :cond_0
    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    .line 203
    iget-object v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {v4, v3}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const-string v3, "ServantControllerService"

    .line 205
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setmNextOrder ids="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_1
    if-ge v2, v0, :cond_6

    .line 209
    :try_start_0
    iget-object v3, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 210
    iget v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diK:I

    if-ltz v4, :cond_2

    iget v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diK:I

    iget-object v5, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    .line 211
    invoke-virtual {v5, v2}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v4, v5, :cond_4

    :cond_2
    if-eqz p2, :cond_3

    .line 213
    iget-object v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {v4, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    invoke-interface {v4, p1}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;->onForceUpdateNextOrder(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    goto :goto_2

    .line 215
    :cond_3
    iget-object v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diU:Landroid/os/RemoteCallbackList;

    invoke-virtual {v4, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    invoke-interface {v4, p1}, Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;->onUpdateNextOrder(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    .line 217
    :goto_2
    iget-object v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diM:Lcom/mimikko/servant/service/ServantControllerService$a;

    invoke-virtual {v4, p1}, Lcom/mimikko/servant/service/ServantControllerService$a;->g(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    .line 218
    iget-object v4, p0, Lcom/mimikko/servant/service/ServantControllerService;->diM:Lcom/mimikko/servant/service/ServantControllerService$a;

    iput v3, v4, Lcom/mimikko/servant/service/ServantControllerService$a;->diZ:I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    goto :goto_3

    :catch_0
    move-exception v3

    const-string v4, "ServantControllerService"

    const-string v5, "setmNextOrder"

    .line 222
    invoke-static {v4, v5, v3}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 229
    :cond_6
    :goto_4
    invoke-direct {p0}, Lcom/mimikko/servant/service/ServantControllerService;->ayv()V

    :cond_7
    return-void
.end method

.method public b(Ljava/lang/String;IZ)V
    .locals 1

    const/4 v0, 0x0

    .line 250
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/mimikko/servant/service/ServantControllerService;->a(Ljava/lang/String;IZLjava/lang/String;)V

    return-void
.end method

.method public cM(J)V
    .locals 4

    const-string v0, "ServantControllerService"

    .line 395
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "prepareToIdle msec="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diL:J

    .line 397
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->chr:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 398
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->cgu:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 399
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->cgu:Ljava/lang/Runnable;

    const-wide/16 v2, 0xa

    add-long/2addr p1, v2

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 1

    .line 630
    invoke-static {p0}, Lcom/mimikko/servant/utils/d;->hc(Landroid/content/Context;)Lcom/mimikko/servant/utils/d;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimikko/servant/utils/d;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public ff(Z)V
    .locals 2
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30004
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    const-string p1, "ServantControllerService"

    const-string v0, "logout..."

    .line 554
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azm()V

    const-string p1, "acfc5434-a131-4cb9-855f-88d6ac07fe3a"

    const-string v0, "acfc5434-a131-4cb9-855f-88d6ac07fe3a"

    .line 557
    invoke-static {v0}, Lcom/mimikko/servant/utils/g;->kj(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantLocalInfo;

    move-result-object v0

    .line 556
    invoke-static {p0, p1, v0}, Lcom/mimikko/servant/utils/g;->a(Landroid/content/Context;Ljava/lang/String;Lcom/mimikko/servant/beans/ServantLocalInfo;)Z

    .line 558
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fz(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 559
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->o(Landroid/content/Context;Z)V

    .line 560
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const v0, 0x30020

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 562
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/b;->asH()V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 567
    iget-object p1, p0, Lcom/mimikko/servant/service/ServantControllerService;->cXQ:Landroid/os/Binder;

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 427
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const-string v0, "ServantControllerService"

    const-string v1, "onCreate..."

    .line 428
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 429
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diP:Ldef/bra;

    .line 430
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->dhL:Lcom/mimikko/servant/utils/f;

    .line 432
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "servant_control"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diS:Landroid/os/HandlerThread;

    .line 433
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diS:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 434
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diS:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/android/schedulers/AndroidSchedulers;->from(Landroid/os/Looper;)Lio/reactivex/Scheduler;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diT:Lio/reactivex/Scheduler;

    .line 435
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diS:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->mHandler:Landroid/os/Handler;

    .line 439
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    .line 440
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diV:Lcom/mimikko/servant/receivers/ServantFileReceiver;

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->register(Landroid/content/Context;)V

    .line 441
    new-instance v0, Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/receivers/NetworkReceiver;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diQ:Lcom/mimikko/servant/receivers/NetworkReceiver;

    .line 442
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diQ:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/receivers/NetworkReceiver;->register(Landroid/content/Context;)V

    .line 443
    new-instance v0, Lcom/mimikko/servant/receivers/BatteryReceiver;

    invoke-direct {v0}, Lcom/mimikko/servant/receivers/BatteryReceiver;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diR:Lcom/mimikko/servant/receivers/BatteryReceiver;

    .line 444
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diR:Lcom/mimikko/servant/receivers/BatteryReceiver;

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/receivers/BatteryReceiver;->register(Landroid/content/Context;)V

    .line 446
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    .line 447
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 448
    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diW:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/mimikko/servant/service/ServantControllerService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 450
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "order"

    .line 451
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "action_servant_order"

    .line 452
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "action_debug_mode"

    .line 453
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "reset_pos"

    .line 454
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.mimikko.servant.action.APPEARANCE_COLOR"

    .line 455
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.mimikko.servant.action.CHANGE_SERVANT"

    .line 456
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.mimikko.servant.action.IDLE"

    .line 457
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 458
    invoke-static {p0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/servant/service/ServantControllerService;->diX:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method public onDestroy()V
    .locals 3

    const-string v0, "ServantControllerService"

    const-string v1, "onDestroy..."

    .line 572
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 573
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    .line 574
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 576
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diV:Lcom/mimikko/servant/receivers/ServantFileReceiver;

    if-eqz v0, :cond_0

    .line 577
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diV:Lcom/mimikko/servant/receivers/ServantFileReceiver;

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->unregister(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 580
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 583
    :cond_0
    :goto_0
    :try_start_1
    invoke-static {p0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/service/ServantControllerService;->diX:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 584
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diQ:Lcom/mimikko/servant/receivers/NetworkReceiver;

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/receivers/NetworkReceiver;->unregister(Landroid/content/Context;)V

    .line 585
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diR:Lcom/mimikko/servant/receivers/BatteryReceiver;

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/receivers/BatteryReceiver;->unregister(Landroid/content/Context;)V

    .line 586
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diW:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/service/ServantControllerService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    const-string v1, "ServantControllerService"

    const-string v2, "onDestroy"

    .line 588
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 590
    :goto_1
    iget-object v0, p0, Lcom/mimikko/servant/service/ServantControllerService;->diS:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    const/4 v0, 0x2

    if-nez p1, :cond_0

    return v0

    .line 534
    :cond_0
    invoke-direct {p0, p1}, Lcom/mimikko/servant/service/ServantControllerService;->r(Landroid/content/Intent;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 538
    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method
