.class public final Lcom/mimikko/servant/utils/ServantInitUtils;
.super Ljava/lang/Object;
.source "ServantInitUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;
    }
.end annotation


# static fields
.field private static dkl:Lcom/mimikko/servant/utils/ServantInitUtils;


# instance fields
.field private dkm:Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;

.field private dkn:Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

.field private final dko:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    new-instance v0, Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-direct {v0}, Lcom/mimikko/servant/utils/ServantInitUtils;-><init>()V

    sput-object v0, Lcom/mimikko/servant/utils/ServantInitUtils;->dkl:Lcom/mimikko/servant/utils/ServantInitUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;

    invoke-direct {v0, p0}, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;-><init>(Lcom/mimikko/servant/utils/ServantInitUtils;)V

    iput-object v0, p0, Lcom/mimikko/servant/utils/ServantInitUtils;->dkm:Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;

    const-string v0, "assets://servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip"

    .line 28
    iput-object v0, p0, Lcom/mimikko/servant/utils/ServantInitUtils;->dko:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/utils/ServantInitUtils;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/servant/utils/ServantInitUtils;->dkn:Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    return-object p0
.end method

.method private static synthetic a(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Lcom/mimikko/servant/models/ServantEntity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 76
    invoke-interface {p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;->onComplete()V

    :cond_0
    return-void
.end method

.method private static synthetic a(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 79
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 80
    invoke-interface {p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;->onError()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/utils/ServantInitUtils;Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->hd(Landroid/content/Context;)V

    return-void
.end method

.method public static ayS()Lcom/mimikko/servant/utils/ServantInitUtils;
    .locals 1

    .line 34
    sget-object v0, Lcom/mimikko/servant/utils/ServantInitUtils;->dkl:Lcom/mimikko/servant/utils/ServantInitUtils;

    return-object v0
.end method

.method private synthetic ayT()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 69
    iput-object v0, p0, Lcom/mimikko/servant/utils/ServantInitUtils;->dkn:Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    return-void
.end method

.method private static synthetic b(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Lcom/mimikko/servant/models/ServantEntity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 64
    invoke-interface {p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;->onComplete()V

    :cond_0
    return-void
.end method

.method private static synthetic b(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 68
    invoke-interface {p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;->onError()V

    return-void
.end method

.method private hd(Landroid/content/Context;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/mimikko/servant/utils/ServantInitUtils;->dkm:Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->unregister(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$0TSazhslnoUBU-bfyT9Xp9bjd8I(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Lcom/mimikko/servant/models/ServantEntity;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->b(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Lcom/mimikko/servant/models/ServantEntity;)V

    return-void
.end method

.method public static synthetic lambda$6ww6oRPcZTNMgP645LWvZ25EqZI(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$pdewZKs670pWa2PeTo3t7yNhS4k(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Lcom/mimikko/servant/models/ServantEntity;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Lcom/mimikko/servant/models/ServantEntity;)V

    return-void
.end method

.method public static synthetic lambda$tuUxJp3XkVZCEBwWO9yrG6WShEU(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->b(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$vMda1-TYf1dpCS8GmMxVL3eUTWk(Lcom/mimikko/servant/utils/ServantInitUtils;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/servant/utils/ServantInitUtils;->ayT()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V
    .locals 1

    .line 44
    iput-object p3, p0, Lcom/mimikko/servant/utils/ServantInitUtils;->dkn:Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    .line 46
    iget-object p3, p0, Lcom/mimikko/servant/utils/ServantInitUtils;->dkm:Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;

    invoke-virtual {p3, p1}, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->register(Landroid/content/Context;)V

    const-string p3, "assets://servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip"

    .line 48
    invoke-static {p2}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p3, v0, p2}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;ZLcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 58
    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->jY(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    .line 59
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 60
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$0TSazhslnoUBU-bfyT9Xp9bjd8I;

    invoke-direct {p2, p3}, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$0TSazhslnoUBU-bfyT9Xp9bjd8I;-><init>(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V

    new-instance v0, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$tuUxJp3XkVZCEBwWO9yrG6WShEU;

    invoke-direct {v0, p3}, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$tuUxJp3XkVZCEBwWO9yrG6WShEU;-><init>(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V

    new-instance p3, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$vMda1-TYf1dpCS8GmMxVL3eUTWk;

    invoke-direct {p3, p0}, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$vMda1-TYf1dpCS8GmMxVL3eUTWk;-><init>(Lcom/mimikko/servant/utils/ServantInitUtils;)V

    .line 61
    invoke-virtual {p1, p2, v0, p3}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Action;)Lio/reactivex/disposables/Disposable;

    goto :goto_0

    .line 71
    :cond_0
    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->jY(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    .line 72
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$pdewZKs670pWa2PeTo3t7yNhS4k;

    invoke-direct {p2, p3}, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$pdewZKs670pWa2PeTo3t7yNhS4k;-><init>(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V

    new-instance v0, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$6ww6oRPcZTNMgP645LWvZ25EqZI;

    invoke-direct {v0, p3}, Lcom/mimikko/servant/utils/-$$Lambda$ServantInitUtils$6ww6oRPcZTNMgP645LWvZ25EqZI;-><init>(Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V

    .line 73
    invoke-virtual {p1, p2, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    :goto_0
    return-void
.end method
