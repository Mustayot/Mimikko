.class public Lcom/mimikko/servant/utils/g;
.super Ljava/lang/Object;
.source "ServantUtils.java"


# static fields
.field public static final EXTRA_COLOR:Ljava/lang/String; = "color"

.field private static final TAG:Ljava/lang/String; = "ServantUtils"

.field public static final cLy:Ljava/lang/String; = "com.mimikko.servant.action.IDLE"

.field public static final dkU:Ljava/lang/String; = "\u9ed8\u8ba4\u79f0\u547c"

.field public static final dkV:Ljava/lang/String; = "806f15b8-3783-4093-9fa4-20854e507a2b"

.field public static final dkW:Ljava/lang/String; = "0d941b2d-848e-4459-b572-e4a040768d2b"

.field public static final dkX:Ljava/lang/String; = "\u516c\u5f0f\u670d"

.field public static final dkY:Ljava/lang/String; = "\u9ed8\u8ba4"

.field public static final dkZ:Ljava/lang/String; = "order"

.field public static final dla:Ljava/lang/String; = "order_src"

.field public static final dlb:Ljava/lang/String; = "action_servant_order"

.field public static final dlc:Ljava/lang/String; = "action_debug_mode"

.field public static final dld:Ljava/lang/String; = "reset_pos"

.field public static final dle:Ljava/lang/String; = "com.mimikko.servant.action.APPEARANCE_COLOR"

.field public static final dlf:Ljava/lang/String; = "com.mimikko.servant.action.CHANGE_SERVANT"

.field public static final dlg:Ljava/lang/String; = "appearance"

.field public static final dlh:I = 0x2

.field public static final dli:Ljava/lang/String; = "idle_delay"

.field public static final dlj:Ljava/lang/String; = "meta.json"

.field public static final dlk:Ljava/lang/String; = "action_categories.json"

.field public static final dll:Ljava/lang/String; = "actions.json"

.field public static final dlm:Ljava/lang/String; = "default_file_list.json"

.field public static final dln:Ljava/lang/String; = "skin_default.json"

.field public static final dlo:Ljava/lang/String; = "skin_hash.json"

.field public static final dlp:Ljava/lang/String; = "key_name_skin_hash"

.field private static dlq:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile dlr:Lcom/mimikko/servant/models/ServantEntity; = null

.field private static final dls:Ljava/lang/String; = "v2_mimikko.db"

.field private static final dlt:I = 0x9

.field private static sContext:Landroid/content/Context;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field

.field private static sDataSource:Ldef/bra;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lcom/mimikko/servant/models/ServantAction;IILjava/lang/String;)Lcom/mimikko/mimikkoui/servant_service/ServantOrder;
    .locals 15

    .line 533
    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantAction;->getSoundPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    const-string v0, ""

    :goto_0
    move-object v5, v0

    goto :goto_1

    :cond_0
    new-array v0, v3, [Ljava/lang/String;

    .line 534
    invoke-static {}, Lcom/mimikko/servant/utils/g;->getPath()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v2

    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantAction;->getSoundPath()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 535
    :goto_1
    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantAction;->getMotionPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ""

    :goto_2
    move-object v6, v0

    goto :goto_3

    :cond_1
    new-array v0, v3, [Ljava/lang/String;

    .line 536
    invoke-static {}, Lcom/mimikko/servant/utils/g;->getPath()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantAction;->getMotionPath()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 537
    :goto_3
    new-instance v0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantAction;->getFadeInMsec()I

    move-result v7

    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantAction;->getFadeOutMsec()I

    move-result v8

    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantAction;->getDurMsec()I

    move-result v9

    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantAction;->getDoc()Ljava/lang/String;

    move-result-object v13

    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v14

    move-object v4, v0

    move/from16 v10, p1

    move/from16 v11, p2

    move-object/from16 v12, p3

    invoke-direct/range {v4 .. v14}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 538
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->setSoundExist(Z)V

    .line 539
    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantAction;->getId()Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->setActionId(J)V

    return-object v0
.end method

.method public static a(Ljava/lang/String;Lcom/mimikko/servant/beans/PackageInfo;)Lio/reactivex/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/mimikko/servant/beans/PackageInfo;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 499
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/PackageInfo;->getVerify()Lcom/mimikko/servant/beans/PackageVerify;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/utils/-$$Lambda$g$1wGoPGyKoYWWcr781d0dBHIChiE;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$1wGoPGyKoYWWcr781d0dBHIChiE;

    .line 500
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/utils/-$$Lambda$g$SGb9tD7hqFjPYBNf7BSpvuBp2gQ;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/servant/utils/-$$Lambda$g$SGb9tD7hqFjPYBNf7BSpvuBp2gQ;-><init>(Ljava/lang/String;Lcom/mimikko/servant/beans/PackageInfo;)V

    .line 513
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    .line 514
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 515
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/Observable;->unsubscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 516
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lio/reactivex/Observable;
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 258
    invoke-static {p0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    sget-object v0, Lcom/mimikko/servant/utils/-$$Lambda$g$spXBgGLqDFOskq-M3meprKlYn1A;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$spXBgGLqDFOskq-M3meprKlYn1A;

    .line 259
    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p0

    .line 260
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 261
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    new-instance v0, Lcom/mimikko/servant/utils/-$$Lambda$g$Z1J9E7E1XWqTuGDKo23I-kH57gk;

    invoke-direct {v0, p3, p1, p2}, Lcom/mimikko/servant/utils/-$$Lambda$g$Z1J9E7E1XWqTuGDKo23I-kH57gk;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 262
    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic a(Ljava/lang/String;Lcom/mimikko/servant/beans/PackageInfo;Ljava/util/Map;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 513
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/PackageInfo;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/PackageInfo;->getLevel()I

    move-result p1

    invoke-static {p2, p0, v0, p1}, Lcom/mimikko/servant/utils/g;->a(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic a(Lcom/mimikko/servant/beans/PackageVerify;)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 501
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 502
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/PackageVerify;->getVoices()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 503
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/PackageVerify;->getVoices()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 505
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/PackageVerify;->getMotions()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 506
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/PackageVerify;->getMotions()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 508
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/PackageVerify;->getMouths()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 509
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/PackageVerify;->getMouths()Ljava/util/Map;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_2
    return-object v0
.end method

.method private static a(Lcom/mimikko/servant/beans/ServantAppearance;Lcom/mimikko/servant/beans/ServantColor;)V
    .locals 2

    .line 617
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantAppearance;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/utils/f;->setAppearanceId(Ljava/lang/String;)V

    .line 618
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantAppearance;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/utils/f;->setAppearanceName(Ljava/lang/String;)V

    .line 619
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object p0

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantColor;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/servant/utils/f;->setColorId(Ljava/lang/String;)V

    .line 620
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object p0

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantColor;->getDisplayName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/utils/f;->setColorName(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V
    .locals 2

    .line 652
    invoke-static {}, Lcom/mimikko/servant/utils/ServantInitUtils;->ayS()Lcom/mimikko/servant/utils/ServantInitUtils;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Ljava/lang/String;ZLcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "ServantUtils"

    .line 769
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "playSound action="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", isFileExist="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 770
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 769
    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 772
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v1

    const v2, 0x30022

    invoke-virtual {v1, v2, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 773
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->isNeedPlaySound()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 774
    new-instance v0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getStreamType()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;-><init>(Ljava/lang/String;I)V

    .line 775
    invoke-static {p0, v0}, Ldef/ble;->playSound(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/MediaInfo;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0

    :cond_2
    :goto_0
    return v0
.end method

.method public static a(Landroid/content/Context;Lcom/mimikko/servant/beans/ServantAppearance;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 580
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 583
    :cond_0
    invoke-static {p0}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v1

    const-string v2, "key_servant_appearance_id"

    invoke-virtual {v1, v2}, Ldef/yw;->cd(Ljava/lang/String;)Ldef/yt;

    move-result-object v1

    invoke-interface {v1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 584
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 587
    :cond_1
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 588
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getId()Ljava/lang/String;

    move-result-object v2

    .line 589
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/servant/beans/ServantColor;

    invoke-virtual {v3}, Lcom/mimikko/servant/beans/ServantColor;->getId()Ljava/lang/String;

    move-result-object v3

    .line 587
    invoke-static {v1, v2, v3}, Lcom/mimikko/servant/utils/g;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 590
    invoke-static {v1}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 591
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/beans/ServantColor;

    invoke-static {p1, v1}, Lcom/mimikko/servant/utils/g;->a(Lcom/mimikko/servant/beans/ServantAppearance;Lcom/mimikko/servant/beans/ServantColor;)V

    .line 592
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.mimikko.servant.action.APPEARANCE_COLOR"

    .line 593
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "appearance"

    .line 594
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v2, "color"

    .line 595
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Parcelable;

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 596
    invoke-static {p0, v1}, Lcom/mimikko/servant/utils/g;->k(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0

    return p0

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v0
.end method

.method public static a(Landroid/content/Context;Lcom/mimikko/servant/beans/ServantAppearance;Lcom/mimikko/servant/beans/ServantColor;)Z
    .locals 3

    .line 602
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 603
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantColor;->getId()Ljava/lang/String;

    move-result-object v2

    .line 602
    invoke-static {v0, v1, v2}, Lcom/mimikko/servant/utils/g;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 604
    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 605
    invoke-static {p1, p2}, Lcom/mimikko/servant/utils/g;->a(Lcom/mimikko/servant/beans/ServantAppearance;Lcom/mimikko/servant/beans/ServantColor;)V

    .line 606
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.mimikko.servant.action.APPEARANCE_COLOR"

    .line 607
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "appearance"

    .line 608
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string p1, "color"

    .line 609
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 610
    invoke-static {p0, v0}, Lcom/mimikko/servant/utils/g;->k(Landroid/content/Context;Landroid/content/Intent;)Z

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/mimikko/servant/beans/ServantLocalInfo;)Z
    .locals 9
    .param p2    # Lcom/mimikko/servant/beans/ServantLocalInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 657
    sput-object v0, Lcom/mimikko/servant/utils/g;->dlr:Lcom/mimikko/servant/models/ServantEntity;

    .line 659
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantLocalInfo;->getAppearanceId()Ljava/lang/String;

    move-result-object v0

    .line 660
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantLocalInfo;->getColorId()Ljava/lang/String;

    move-result-object v1

    .line 661
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantLocalInfo;->getAppearanceDisplayName()Ljava/lang/String;

    move-result-object v2

    .line 662
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantLocalInfo;->getColorName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ServantUtils"

    .line 663
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " changeServant servantId "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " , appearanceId "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " ,colorId "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " , appearanceName "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " ,colorName "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 667
    invoke-static {p1, v0, v1}, Lcom/mimikko/servant/utils/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_2

    .line 668
    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->jZ(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearance;

    move-result-object v0

    .line 670
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    new-instance v2, Ljava/io/File;

    .line 673
    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->kh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 671
    invoke-static {v1}, Lcom/mimikko/common/utils/a;->u(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ServantUtils"

    .line 674
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " appearance : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearance;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " skin Default : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 676
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 678
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 679
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v5, :cond_0

    goto :goto_1

    .line 683
    :cond_0
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/beans/ServantColor;

    .line 684
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearance;->getId()Ljava/lang/String;

    move-result-object v2

    .line 685
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearance;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    .line 686
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantColor;->getId()Ljava/lang/String;

    move-result-object v3

    .line 687
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantColor;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    move-object v7, v2

    move-object v2, v0

    move-object v0, v7

    move-object v8, v3

    move-object v3, v1

    move-object v1, v8

    goto :goto_2

    :cond_1
    :goto_1
    const-string p0, "ServantUtils"

    const-string p1, "changeServant: no default Appearance"

    .line 680
    invoke-static {p0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 690
    :cond_2
    :goto_2
    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->setServantId(Ljava/lang/String;)V

    .line 691
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/mimikko/servant/utils/f;->setAppearanceId(Ljava/lang/String;)V

    .line 692
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/mimikko/servant/utils/f;->setAppearanceName(Ljava/lang/String;)V

    .line 693
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/utils/f;->setColorId(Ljava/lang/String;)V

    .line 694
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/mimikko/servant/utils/f;->setColorName(Ljava/lang/String;)V

    .line 696
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantLocalInfo;->getLan()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 697
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azo()Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/models/ServantEntity;->getLanguage()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_3
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantLocalInfo;->getLan()Ljava/lang/String;

    move-result-object v1

    .line 696
    :goto_3
    invoke-static {v1}, Lcom/mimikko/common/config/enums/Language;->from(Ljava/lang/String;)Lcom/mimikko/common/config/enums/Language;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/utils/f;->b(Lcom/mimikko/common/config/enums/Language;)V

    .line 698
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantLocalInfo;->getLevel()I

    move-result v1

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/utils/f;->setServantLevel(I)V

    .line 699
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantLocalInfo;->getNickName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p2, "\u9ed8\u8ba4\u79f0\u547c"

    goto :goto_4

    :cond_4
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantLocalInfo;->getNickName()Ljava/lang/String;

    move-result-object p2

    :goto_4
    invoke-virtual {v0, p2}, Lcom/mimikko/servant/utils/f;->jT(Ljava/lang/String;)V

    .line 700
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p2

    const v0, 0x30023

    invoke-virtual {p2, v0, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 702
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string p2, "com.mimikko.servant.action.CHANGE_SERVANT"

    .line 703
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 704
    invoke-static {p0, p1}, Lcom/mimikko/servant/utils/g;->k(Landroid/content/Context;Landroid/content/Intent;)Z

    return v5
.end method

.method public static a(Ljava/lang/String;Lcom/mimikko/servant/beans/ServantAppearance;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 399
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getId()Ljava/lang/String;

    move-result-object v1

    .line 400
    invoke-static {p0, v1}, Lcom/mimikko/servant/utils/g;->al(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 401
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 402
    invoke-static {}, Ldef/bgp;->afV()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 404
    :try_start_0
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->kh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 405
    new-instance v4, Ljava/io/FileInputStream;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v4}, Lcom/mimikko/common/utils/a;->u(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "ServantUtils"

    .line 406
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " checkServantAppearance servanId "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " defSkinJson "

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 408
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 411
    :cond_1
    :goto_0
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_6

    .line 412
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".hitarea.json"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 413
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".moc"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 414
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".physics.json"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "index.json"

    .line 416
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 417
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 418
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 419
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 420
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 421
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_5

    const/4 p0, 0x1

    .line 423
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/beans/ServantColor;

    .line 424
    invoke-virtual {v1}, Lcom/mimikko/servant/beans/ServantColor;->getId()Ljava/lang/String;

    move-result-object v1

    .line 425
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".model.json"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "textures"

    .line 427
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 428
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 429
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v6, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 430
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 431
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 432
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    array-length v1, v1

    if-gtz v1, :cond_2

    :cond_3
    const/4 p0, 0x0

    :cond_4
    return p0

    :cond_5
    return v0

    :cond_6
    return v0
.end method

.method private static synthetic a(Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/servant/models/ServantActionEntity;)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    .line 236
    invoke-virtual {p2}, Lcom/mimikko/servant/models/ServantActionEntity;->getServantId()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 237
    invoke-virtual {p2}, Lcom/mimikko/servant/models/ServantActionEntity;->getLanguage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "\u9ed8\u8ba4\u79f0\u547c"

    .line 238
    invoke-virtual {p2}, Lcom/mimikko/servant/models/ServantActionEntity;->getNickname()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 239
    invoke-virtual {p2}, Lcom/mimikko/servant/models/ServantActionEntity;->getLevel()I

    move-result p0

    if-ne v0, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static synthetic a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/mimikko/servant/models/ServantActionEntity;)Z
    .locals 1

    if-eqz p4, :cond_0

    .line 279
    invoke-virtual {p4}, Lcom/mimikko/servant/models/ServantActionEntity;->getServantId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 280
    invoke-virtual {p4}, Lcom/mimikko/servant/models/ServantActionEntity;->getLanguage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 281
    invoke-virtual {p4}, Lcom/mimikko/servant/models/ServantActionEntity;->getNickname()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 282
    invoke-virtual {p4}, Lcom/mimikko/servant/models/ServantActionEntity;->getLevel()I

    move-result p0

    if-ne p3, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static a(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)Z"
        }
    .end annotation

    .line 520
    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 521
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 522
    new-instance v1, Ljava/io/File;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    const-string p0, "ServantUtils"

    .line 524
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkFileList file is not exist lan="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", level="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", entry="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static synthetic a([Lcom/mimikko/servant/beans/ServantProductData;)Z
    .locals 0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static synthetic a(Lcom/mimikko/servant/beans/ServantProduct;)[Lcom/mimikko/servant/beans/ServantProductData;
    .locals 2

    .line 487
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantProduct;->getDataJson()Ljava/lang/String;

    move-result-object p0

    const-class v1, [Lcom/mimikko/servant/beans/ServantProductData;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/e;->e(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/mimikko/servant/beans/ServantProductData;

    return-object p0
.end method

.method public static al(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x3

    .line 363
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "skins"

    const/4 v1, 0x1

    aput-object p0, v0, v1

    const/4 p0, 0x2

    aput-object p1, v0, p0

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static axF()Lcom/mimikko/servant/utils/f;
    .locals 1

    .line 190
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    return-object v0
.end method

.method public static axp()Ldef/bra;
    .locals 5
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation

    .line 143
    sget-object v0, Lcom/mimikko/servant/utils/g;->sDataSource:Ldef/bra;

    if-nez v0, :cond_0

    const-string v0, "ServantUtils"

    const-string v1, "initDataSource: "

    .line 144
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "initDataSource"

    .line 145
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 146
    new-instance v0, Lio/requery/meta/g;

    const-string v1, "default"

    invoke-direct {v0, v1}, Lio/requery/meta/g;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->$TYPE:Lio/requery/meta/r;

    .line 147
    invoke-virtual {v0, v1}, Lio/requery/meta/g;->d(Lio/requery/meta/r;)Lio/requery/meta/g;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->$TYPE:Lio/requery/meta/r;

    .line 149
    invoke-virtual {v0, v1}, Lio/requery/meta/g;->d(Lio/requery/meta/r;)Lio/requery/meta/g;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$TYPE:Lio/requery/meta/r;

    .line 150
    invoke-virtual {v0, v1}, Lio/requery/meta/g;->d(Lio/requery/meta/r;)Lio/requery/meta/g;

    move-result-object v0

    .line 151
    invoke-virtual {v0}, Lio/requery/meta/g;->aHn()Lio/requery/meta/f;

    move-result-object v0

    .line 152
    new-instance v1, Ldef/bkt;

    sget-object v2, Lcom/mimikko/servant/utils/g;->sContext:Landroid/content/Context;

    const-string v3, "v2_mimikko.db"

    const/16 v4, 0x9

    invoke-direct {v1, v2, v0, v3, v4}, Ldef/bkt;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V

    .line 157
    invoke-virtual {v1}, Ldef/bkt;->getConfiguration()Lio/requery/sql/m;

    move-result-object v0

    .line 158
    new-instance v1, Lio/requery/sql/t;

    invoke-direct {v1, v0}, Lio/requery/sql/t;-><init>(Lio/requery/sql/m;)V

    invoke-static {v1}, Ldef/bre;->a(Lio/requery/a;)Ldef/bra;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/utils/g;->sDataSource:Ldef/bra;

    const-string v0, "initDataSource"

    .line 160
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    .line 162
    :cond_0
    sget-object v0, Lcom/mimikko/servant/utils/g;->sDataSource:Ldef/bra;

    return-object v0
.end method

.method public static azm()V
    .locals 1

    .line 749
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->azm()V

    return-void
.end method

.method public static azo()Lcom/mimikko/servant/models/ServantEntity;
    .locals 5

    .line 121
    sget-object v0, Lcom/mimikko/servant/utils/g;->dlr:Lcom/mimikko/servant/models/ServantEntity;

    if-nez v0, :cond_0

    .line 122
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "ServantUtils"

    const-string v2, "getServant: "

    .line 124
    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    const-class v1, Lcom/mimikko/servant/models/ServantEntity;

    const/4 v2, 0x0

    new-array v3, v2, [Lio/requery/meta/n;

    invoke-virtual {v0, v1, v3}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v1

    sget-object v3, Lcom/mimikko/servant/models/ServantEntity;->ID:Lio/requery/meta/n;

    .line 126
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/query/f;

    invoke-interface {v1, v3}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v1

    .line 127
    invoke-interface {v1}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/brc;

    .line 128
    invoke-virtual {v1}, Ldef/brc;->aHI()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/models/ServantEntity;

    sput-object v1, Lcom/mimikko/servant/utils/g;->dlr:Lcom/mimikko/servant/models/ServantEntity;

    .line 130
    const-class v1, Lcom/mimikko/servant/models/ServantEntity;

    new-array v2, v2, [Lio/requery/meta/n;

    invoke-virtual {v0, v1, v2}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/query/aq;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/brc;

    invoke-virtual {v0}, Ldef/brc;->ve()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 132
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/servant/models/ServantEntity;

    .line 133
    invoke-virtual {v1}, Lcom/mimikko/servant/models/ServantEntity;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/mimikko/servant/models/ServantEntity;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->ab(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 138
    :cond_0
    sget-object v0, Lcom/mimikko/servant/utils/g;->dlr:Lcom/mimikko/servant/models/ServantEntity;

    return-object v0
.end method

.method public static azp()V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 167
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v0

    .line 168
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azo()Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 170
    invoke-virtual {v0, v1}, Ldef/bra;->ct(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static azq()Ljava/lang/String;
    .locals 3

    .line 381
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azo()Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    .line 382
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {}, Lcom/mimikko/servant/utils/g;->getPath()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-static {}, Lcom/mimikko/servant/utils/g;->azo()Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/models/ServantEntity;->getCover()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static azr()Ljava/lang/String;
    .locals 1

    .line 709
    sget-object v0, Lcom/mimikko/servant/utils/g;->sContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static azs()V
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 718
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/servant/utils/g;->kj(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantLocalInfo;

    move-result-object v0

    .line 719
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getAppearanceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantLocalInfo;->setAppearanceId(Ljava/lang/String;)V

    .line 720
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getAppearanceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantLocalInfo;->setAppearanceDisplayName(Ljava/lang/String;)V

    .line 721
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getColorId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantLocalInfo;->setColorId(Ljava/lang/String;)V

    .line 722
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getColorName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantLocalInfo;->setColorName(Ljava/lang/String;)V

    .line 723
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantLocalInfo;->setLan(Ljava/lang/String;)V

    .line 724
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantLocalInfo;->setLevel(I)V

    .line 725
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/utils/f;->azd()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantLocalInfo;->setNickName(Ljava/lang/String;)V

    .line 726
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mimikko/servant/utils/f;->a(Lcom/mimikko/servant/beans/ServantLocalInfo;)V

    return-void
.end method

.method private static synthetic b(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/Integer;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 263
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v0

    .line 265
    invoke-static {p3}, Lcom/mimikko/servant/utils/g;->kf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 266
    invoke-static {v1}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 267
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 270
    :cond_0
    const-class v2, Lcom/mimikko/servant/models/ServantActionEntity;

    const/4 v4, 0x1

    invoke-static {v1, v2, v4}, Lcom/mimikko/common/utils/g;->c(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/util/List;

    move-result-object v1

    const-string v2, "ServantUtils"

    .line 273
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " addServantActionData nickName : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " actions: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v1, :cond_1

    .line 276
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 278
    :cond_1
    invoke-static {v1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v1

    new-instance v2, Lcom/mimikko/servant/utils/-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw;

    invoke-direct {v2, p3, p1, p0, p2}, Lcom/mimikko/servant/utils/-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 279
    invoke-virtual {v1, v2}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v1

    .line 282
    invoke-virtual {v1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 283
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 288
    :cond_2
    const-class v2, Lcom/mimikko/servant/models/ServantActionEntity;

    invoke-virtual {v0, v2}, Ldef/bra;->aj(Ljava/lang/Class;)Lio/requery/query/h;

    move-result-object v2

    sget-object v3, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 289
    invoke-interface {v3, p3}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lio/requery/query/f;

    invoke-interface {v2, p3}, Lio/requery/query/h;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p3

    sget-object v2, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 290
    invoke-interface {v2, p1}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/f;

    invoke-interface {p3, p1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/ay;

    sget-object p3, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    .line 291
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/f;

    invoke-interface {p1, p2}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/ay;

    sget-object p2, Lcom/mimikko/servant/models/ServantActionEntity;->NICKNAME:Lio/requery/meta/n;

    .line 292
    invoke-interface {p2, p0}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/query/f;

    invoke-interface {p1, p0}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/query/ay;

    .line 293
    invoke-interface {p0}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/brd;

    .line 294
    invoke-virtual {p0}, Ldef/brd;->value()Ljava/lang/Object;

    .line 295
    invoke-virtual {v0, v1}, Ldef/bra;->u(Ljava/lang/Iterable;)Lio/reactivex/Single;

    move-result-object p0

    invoke-virtual {p0}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    .line 296
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_0
    const-string p0, "ServantUtils"

    const-string p1, " addServantActionData results == null || results.isEmpty() "

    .line 284
    invoke-static {p0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static b(Lcom/mimikko/servant/beans/ServantLocalInfo;)V
    .locals 1

    .line 730
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/utils/f;->a(Lcom/mimikko/servant/beans/ServantLocalInfo;)V

    return-void
.end method

.method public static b(Lcom/mimikko/servant/models/ServantEntity;)V
    .locals 0

    .line 495
    sput-object p0, Lcom/mimikko/servant/utils/g;->dlr:Lcom/mimikko/servant/models/ServantEntity;

    return-void
.end method

.method private static synthetic b([Lcom/mimikko/servant/beans/ServantProductData;)Z
    .locals 0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static synthetic b(Lcom/mimikko/servant/beans/ServantProduct;)[Lcom/mimikko/servant/beans/ServantProductData;
    .locals 2

    .line 479
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantProduct;->getDataJson()Ljava/lang/String;

    move-result-object p0

    const-class v1, [Lcom/mimikko/servant/beans/ServantProductData;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/e;->e(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/mimikko/servant/beans/ServantProductData;

    return-object p0
.end method

.method public static by(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantProduct;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantProductData;",
            ">;"
        }
    .end annotation

    .line 478
    invoke-static {p0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p0

    sget-object v0, Lcom/mimikko/servant/utils/-$$Lambda$g$Diw8a3yj8As4_8_ecT0C2j7lPz8;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$Diw8a3yj8As4_8_ecT0C2j7lPz8;

    .line 479
    invoke-virtual {p0, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p0

    sget-object v0, Lcom/mimikko/servant/utils/-$$Lambda$g$uuAZPbs-HtnXIF6VJNf53X6j0SE;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$uuAZPbs-HtnXIF6VJNf53X6j0SE;

    .line 480
    invoke-virtual {p0, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p0

    sget-object v0, Lcom/mimikko/servant/utils/-$$Lambda$RQrYoo5d5nNovwUUXHSxXOjI5Vo;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$RQrYoo5d5nNovwUUXHSxXOjI5Vo;

    .line 481
    invoke-virtual {p0, v0}, Ldef/ib;->k(Ldef/is;)Ldef/ib;

    move-result-object p0

    .line 482
    invoke-virtual {p0}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static bz(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantProduct;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantProductData;",
            ">;"
        }
    .end annotation

    .line 486
    invoke-static {p0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p0

    sget-object v0, Lcom/mimikko/servant/utils/-$$Lambda$g$ImXKYL2clGTv7pCjugbgnCPxoSk;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$ImXKYL2clGTv7pCjugbgnCPxoSk;

    .line 487
    invoke-virtual {p0, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p0

    sget-object v0, Lcom/mimikko/servant/utils/-$$Lambda$g$jaew1J1tQVNGjHThh1NFhzuqMdQ;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$jaew1J1tQVNGjHThh1NFhzuqMdQ;

    .line 488
    invoke-virtual {p0, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p0

    sget-object v0, Lcom/mimikko/servant/utils/-$$Lambda$RQrYoo5d5nNovwUUXHSxXOjI5Vo;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$RQrYoo5d5nNovwUUXHSxXOjI5Vo;

    .line 489
    invoke-virtual {p0, v0}, Ldef/ib;->k(Ldef/is;)Ldef/ib;

    move-result-object p0

    sget-object v0, Lcom/mimikko/servant/utils/-$$Lambda$g$pOA35ZdhcP1wRFi7uZIVhe-tdBI;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$pOA35ZdhcP1wRFi7uZIVhe-tdBI;

    .line 490
    invoke-virtual {p0, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p0

    .line 491
    invoke-virtual {p0}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static ck(Landroid/content/Context;)V
    .locals 0
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 116
    sput-object p0, Lcom/mimikko/servant/utils/g;->sContext:Landroid/content/Context;

    return-void
.end method

.method public static d(Landroid/content/Context;J)V
    .locals 2

    .line 556
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.mimikko.servant.action.IDLE"

    .line 557
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "idle_delay"

    .line 558
    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 559
    invoke-static {p0, v0}, Lcom/mimikko/servant/utils/g;->k(Landroid/content/Context;Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 561
    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static doOrder(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;)V
    .locals 3
    .param p4    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 545
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "order"

    .line 546
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "order_src"

    .line 547
    new-instance v2, Lcom/mimikko/servant/beans/ServantOrderSrc;

    invoke-direct {v2, p1, p2, p3, p4}, Lcom/mimikko/servant/beans/ServantOrderSrc;-><init>(Ljava/lang/String;IZLjava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 548
    invoke-static {p0, v0}, Lcom/mimikko/servant/utils/g;->k(Landroid/content/Context;Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 550
    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 368
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 369
    :cond_0
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->jZ(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearance;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 370
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 371
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 372
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearance;->getId()Ljava/lang/String;

    move-result-object p1

    .line 373
    invoke-virtual {v0}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/servant/beans/ServantColor;

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantColor;->getId()Ljava/lang/String;

    move-result-object p2

    :cond_1
    const/4 v0, 0x5

    .line 376
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    const-string v1, "skins"

    aput-object v1, v0, p0

    const/4 p0, 0x2

    aput-object p1, v0, p0

    const/4 p0, 0x3

    aput-object p2, v0, p0

    const/4 p0, 0x4

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".model.json"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, p0

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic e(Lcom/mimikko/servant/beans/ServantProductData;)Z
    .locals 2

    .line 490
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantProductData;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantProductData;->getType()I

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 447
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 450
    :cond_0
    invoke-static {p0, p1}, Lcom/mimikko/servant/utils/g;->al(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 451
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 452
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 453
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".hitarea.json"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 454
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".moc"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 455
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".physics.json"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "index.json"

    .line 457
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 458
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 459
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 460
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 461
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 462
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 463
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".model.json"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "textures"

    .line 465
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 466
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 467
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 468
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 469
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 470
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    array-length p0, p0

    if-lez p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    :cond_2
    return v1

    :cond_3
    return v1

    :cond_4
    :goto_0
    return v1
.end method

.method public static getContext()Landroid/content/Context;
    .locals 1

    .line 186
    sget-object v0, Lcom/mimikko/servant/utils/g;->sContext:Landroid/content/Context;

    return-object v0
.end method

.method public static getPath()Ljava/lang/String;
    .locals 1

    .line 354
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azr()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getVersion()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static he(Landroid/content/Context;)V
    .locals 2

    .line 625
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "reset_pos"

    .line 626
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 627
    invoke-static {p0, v0}, Lcom/mimikko/servant/utils/g;->k(Landroid/content/Context;Landroid/content/Intent;)Z

    return-void
.end method

.method public static hf(Landroid/content/Context;)Z
    .locals 4

    const-string v0, "phone"

    .line 638
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x2

    .line 642
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result v2

    const/4 v3, 0x1

    if-eq v1, v2, :cond_1

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result p0

    if-ne v3, p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static hg(Landroid/content/Context;)Ljava/util/HashMap;
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 782
    sget-object v0, Lcom/mimikko/servant/utils/g;->dlq:Ljava/util/HashMap;

    if-nez v0, :cond_2

    .line 783
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mimikko/servant/utils/g;->dlq:Ljava/util/HashMap;

    .line 784
    new-instance v0, Lcom/mimikko/servant/utils/g$1;

    invoke-direct {v0}, Lcom/mimikko/servant/utils/g$1;-><init>()V

    .line 785
    invoke-virtual {v0}, Lcom/mimikko/servant/utils/g$1;->fb()Ljava/lang/reflect/Type;

    move-result-object v0

    .line 787
    :try_start_0
    sget v1, Lcom/mimikko/servant/b$m;->skin_hash:I

    invoke-static {p0, v1}, Ldef/bgw;->I(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 788
    new-instance v2, Lcom/google/gson/e;

    invoke-direct {v2}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {v2, v1, v0}, Lcom/google/gson/e;->c(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    if-eqz v1, :cond_0

    .line 790
    sget-object v2, Lcom/mimikko/servant/utils/g;->dlq:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "ServantUtils"

    const-string v3, "ensureSkinHashMap local error"

    .line 793
    invoke-static {v2, v3, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 795
    :cond_0
    :goto_0
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "key_name_skin_hash"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 796
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 798
    :try_start_1
    new-instance v1, Lcom/google/gson/e;

    invoke-direct {v1}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {v1, p0, v0}, Lcom/google/gson/e;->c(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    if-eqz v0, :cond_1

    .line 800
    sget-object v1, Lcom/mimikko/servant/utils/g;->dlq:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    const-string v0, "ServantUtils"

    .line 803
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ensureSkinHashMap skinHash="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    const-string p0, "ServantUtils"

    .line 806
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ensureSkinHashMap sSkinHashMap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mimikko/servant/utils/g;->dlq:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 808
    :cond_2
    sget-object p0, Lcom/mimikko/servant/utils/g;->dlq:Ljava/util/HashMap;

    return-object p0
.end method

.method public static jW(Ljava/lang/String;)Z
    .locals 1

    .line 754
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/utils/f;->jW(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static jX(Ljava/lang/String;)Lcom/mimikko/servant/models/ServantEntity;
    .locals 3

    .line 175
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 177
    const-class v1, Lcom/mimikko/servant/models/ServantEntity;

    const/4 v2, 0x0

    new-array v2, v2, [Lio/requery/meta/n;

    invoke-virtual {v0, v1, v2}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->ID:Lio/requery/meta/n;

    .line 178
    invoke-interface {v1, p0}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/query/f;

    invoke-interface {v0, p0}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p0

    .line 179
    invoke-interface {p0}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/brc;

    .line 180
    invoke-virtual {p0}, Ldef/brc;->aHI()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/servant/models/ServantEntity;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static jY(Ljava/lang/String;)Lio/reactivex/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            ">;"
        }
    .end annotation

    .line 198
    invoke-static {p0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    .line 200
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 201
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    sget-object v0, Lcom/mimikko/servant/utils/-$$Lambda$g$79w5v8E4_OqIS1oltZesIevClP8;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$g$79w5v8E4_OqIS1oltZesIevClP8;

    .line 203
    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static jZ(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearance;
    .locals 2

    .line 302
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 305
    :cond_0
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->kh(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-class v0, Lcom/mimikko/servant/beans/ServantAppearance;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/mimikko/common/utils/g;->b(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/servant/beans/ServantAppearance;

    return-object p0
.end method

.method public static k(Landroid/content/Context;Landroid/content/Intent;)Z
    .locals 1

    .line 566
    const-class v0, Lcom/mimikko/servant/service/ServantControllerService;

    invoke-virtual {p1, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 569
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 573
    :catch_0
    invoke-static {p0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    const-string p0, "ServantUtils"

    const-string p1, "startServantService error, than sendBroadcast"

    .line 574
    invoke-static {p0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static k(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 812
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->hg(Landroid/content/Context;)Ljava/util/HashMap;

    move-result-object p0

    .line 813
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 814
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 815
    invoke-static {p2, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v1, "ServantUtils"

    .line 817
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkSkinHash not matched id = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", localmd5="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", target.md5="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static ka(Ljava/lang/String;)[F
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    const-string v0, "getServantRestPos"

    .line 310
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 311
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->kb(Ljava/lang/String;)Lcom/mimikko/servant/models/ServantEntity;

    move-result-object p0

    const-string v0, "getServantRestPos"

    .line 312
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    if-eqz p0, :cond_0

    .line 313
    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantEntity;->getViewMatrix()Lcom/mimikko/servant/beans/ViewMatrix;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantEntity;->getViewMatrix()Lcom/mimikko/servant/beans/ViewMatrix;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ViewMatrix;->getTr()[F

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    .line 314
    sget-object p0, Ldef/bep;->cOs:[F

    :cond_1
    return-object p0
.end method

.method private static kb(Ljava/lang/String;)Lcom/mimikko/servant/models/ServantEntity;
    .locals 2

    .line 319
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 322
    :cond_0
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->kd(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-class v0, Lcom/mimikko/servant/models/ServantEntity;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/mimikko/common/utils/g;->b(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/servant/models/ServantEntity;

    return-object p0
.end method

.method private static kc(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            ">;"
        }
    .end annotation

    .line 327
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 330
    :cond_0
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->kf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-class v0, Lcom/mimikko/servant/models/ServantActionEntity;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/mimikko/common/utils/g;->c(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static kd(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "meta.json"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ke(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "action_categories.json"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static kf(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 342
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "actions.json"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static kg(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "default_file_list.json"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static kh(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 350
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "skin_default.json"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static ki(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    .line 358
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {}, Lcom/mimikko/common/App;->WY()Lcom/mimikko/common/App;

    move-result-object v1

    invoke-static {v1}, Ldef/bgw;->ga(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "servants"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    aput-object p0, v0, v1

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static kj(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantLocalInfo;
    .locals 2

    .line 734
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/utils/f;->jV(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantLocalInfo;

    move-result-object v0

    if-nez v0, :cond_1

    .line 736
    new-instance v0, Lcom/mimikko/servant/beans/ServantLocalInfo;

    invoke-direct {v0}, Lcom/mimikko/servant/beans/ServantLocalInfo;-><init>()V

    .line 737
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->jX(Ljava/lang/String;)Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 739
    invoke-virtual {v1}, Lcom/mimikko/servant/models/ServantEntity;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantLocalInfo;->setLan(Ljava/lang/String;)V

    .line 741
    :cond_0
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->jZ(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearance;

    const-string v1, "\u9ed8\u8ba4\u79f0\u547c"

    .line 742
    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantLocalInfo;->setNickName(Ljava/lang/String;)V

    .line 744
    :cond_1
    invoke-virtual {v0, p0}, Lcom/mimikko/servant/beans/ServantLocalInfo;->setId(Ljava/lang/String;)V

    return-object v0
.end method

.method private static synthetic kk(Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static synthetic kl(Ljava/lang/String;)Lcom/mimikko/servant/models/ServantEntity;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 205
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->kb(Ljava/lang/String;)Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "ServantUtils"

    .line 207
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadServantData: can not found servant meta, servantId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v1, "ServantUtils"

    .line 211
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " loadServantData servant : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    invoke-virtual {v0}, Lcom/mimikko/servant/models/ServantEntity;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/mimikko/servant/models/ServantEntity;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->ab(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    invoke-virtual {v0}, Lcom/mimikko/servant/models/ServantEntity;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/mimikko/common/config/enums/Language;->CHINESE:Lcom/mimikko/common/config/enums/Language;

    invoke-virtual {v1}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 214
    :cond_1
    invoke-virtual {v0}, Lcom/mimikko/servant/models/ServantEntity;->getLanguage()Ljava/lang/String;

    move-result-object v1

    .line 213
    :goto_0
    invoke-virtual {v0, v1}, Lcom/mimikko/servant/models/ServantEntity;->setLanguage(Ljava/lang/String;)V

    .line 216
    invoke-virtual {v0}, Lcom/mimikko/servant/models/ServantEntity;->getLanguage()Ljava/lang/String;

    move-result-object v1

    .line 219
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v2

    .line 222
    const-class v3, Lcom/mimikko/servant/models/ServantEntity;

    invoke-virtual {v2, v3}, Ldef/bra;->aj(Ljava/lang/Class;)Lio/requery/query/h;

    move-result-object v3

    sget-object v4, Lcom/mimikko/servant/models/ServantEntity;->ID:Lio/requery/meta/n;

    invoke-interface {v4, p0}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/query/f;

    invoke-interface {v3, v4}, Lio/requery/query/h;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v3

    invoke-interface {v3}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/brd;

    invoke-virtual {v3}, Ldef/brd;->value()Ljava/lang/Object;

    .line 223
    invoke-virtual {v2, v0}, Ldef/bra;->cr(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object v3

    invoke-virtual {v3}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    .line 234
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->kc(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 235
    invoke-static {v3}, Ldef/ib;->d(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v3

    new-instance v4, Lcom/mimikko/servant/utils/-$$Lambda$g$2bM5FRtkRmlN2hDm3zCYc6CFeik;

    invoke-direct {v4, p0, v1}, Lcom/mimikko/servant/utils/-$$Lambda$g$2bM5FRtkRmlN2hDm3zCYc6CFeik;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    invoke-virtual {v3, v4}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v3

    .line 239
    invoke-virtual {v3}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v3

    const-string v4, "ServantUtils"

    .line 240
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " loadServantData actions: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v3, :cond_2

    .line 241
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "ServantUtils"

    const-string v5, " loadServantData action exist "

    .line 242
    invoke-static {v4, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    const-class v4, Lcom/mimikko/servant/models/ServantActionEntity;

    invoke-virtual {v2, v4}, Ldef/bra;->aj(Ljava/lang/Class;)Lio/requery/query/h;

    move-result-object v4

    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    invoke-interface {v5, p0}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/query/f;

    invoke-interface {v4, p0}, Lio/requery/query/h;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p0

    sget-object v4, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 244
    invoke-interface {v4, v1}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {p0, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/query/ay;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    const/4 v4, 0x1

    .line 245
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {p0, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/query/ay;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->NICKNAME:Lio/requery/meta/n;

    const-string v4, "\u9ed8\u8ba4\u79f0\u547c"

    .line 246
    invoke-interface {v1, v4}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {p0, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/requery/query/ay;

    .line 247
    invoke-interface {p0}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/brd;

    invoke-virtual {p0}, Ldef/brd;->value()Ljava/lang/Object;

    .line 248
    invoke-virtual {v2, v3}, Ldef/bra;->u(Ljava/lang/Iterable;)Lio/reactivex/Single;

    move-result-object p0

    invoke-virtual {p0}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    :cond_2
    return-object v0
.end method

.method public static l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "ServantUtils"

    .line 825
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "putSkinHashMap id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", md5="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 826
    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->hg(Landroid/content/Context;)Ljava/util/HashMap;

    move-result-object v0

    .line 827
    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 828
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 829
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "key_name_skin_hash"

    new-instance p2, Lcom/google/gson/e;

    invoke-direct {p2}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {p2, v0}, Lcom/google/gson/e;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static synthetic lambda$1wGoPGyKoYWWcr781d0dBHIChiE(Lcom/mimikko/servant/beans/PackageVerify;)Ljava/util/Map;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->a(Lcom/mimikko/servant/beans/PackageVerify;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$2bM5FRtkRmlN2hDm3zCYc6CFeik(Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/servant/models/ServantActionEntity;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/servant/utils/g;->a(Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/servant/models/ServantActionEntity;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$79w5v8E4_OqIS1oltZesIevClP8(Ljava/lang/String;)Lcom/mimikko/servant/models/ServantEntity;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->kl(Ljava/lang/String;)Lcom/mimikko/servant/models/ServantEntity;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$CI8XP35ZuaAmpMnbWu-4kB9uTPw(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/mimikko/servant/models/ServantActionEntity;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/mimikko/servant/utils/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/mimikko/servant/models/ServantActionEntity;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$Diw8a3yj8As4_8_ecT0C2j7lPz8(Lcom/mimikko/servant/beans/ServantProduct;)[Lcom/mimikko/servant/beans/ServantProductData;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->b(Lcom/mimikko/servant/beans/ServantProduct;)[Lcom/mimikko/servant/beans/ServantProductData;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$ImXKYL2clGTv7pCjugbgnCPxoSk(Lcom/mimikko/servant/beans/ServantProduct;)[Lcom/mimikko/servant/beans/ServantProductData;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->a(Lcom/mimikko/servant/beans/ServantProduct;)[Lcom/mimikko/servant/beans/ServantProductData;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$SGb9tD7hqFjPYBNf7BSpvuBp2gQ(Ljava/lang/String;Lcom/mimikko/servant/beans/PackageInfo;Ljava/util/Map;)Ljava/lang/Boolean;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/servant/utils/g;->a(Ljava/lang/String;Lcom/mimikko/servant/beans/PackageInfo;Ljava/util/Map;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$Z1J9E7E1XWqTuGDKo23I-kH57gk(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/Integer;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/mimikko/servant/utils/g;->b(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$jaew1J1tQVNGjHThh1NFhzuqMdQ([Lcom/mimikko/servant/beans/ServantProductData;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->a([Lcom/mimikko/servant/beans/ServantProductData;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$pOA35ZdhcP1wRFi7uZIVhe-tdBI(Lcom/mimikko/servant/beans/ServantProductData;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->e(Lcom/mimikko/servant/beans/ServantProductData;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$spXBgGLqDFOskq-M3meprKlYn1A(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->kk(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$uuAZPbs-HtnXIF6VJNf53X6j0SE([Lcom/mimikko/servant/beans/ServantProductData;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/utils/g;->b([Lcom/mimikko/servant/beans/ServantProductData;)Z

    move-result p0

    return p0
.end method

.method public static setServantId(Ljava/lang/String;)V
    .locals 1

    .line 713
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/servant/utils/f;->setServantId(Ljava/lang/String;)V

    return-void
.end method
