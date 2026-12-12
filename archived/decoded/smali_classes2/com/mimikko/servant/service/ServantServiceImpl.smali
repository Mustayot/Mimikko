.class public Lcom/mimikko/servant/service/ServantServiceImpl;
.super Ljava/lang/Object;
.source "ServantServiceImpl.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/servant_service/IServantService;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static synthetic b(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lcom/mimikko/mimikkoui/servant_service/ServantRecord;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 78
    new-instance v0, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;

    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->getServantId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->getTimeStamp()J

    move-result-wide v2

    invoke-virtual {p0}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->getDoc()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    return-object v0
.end method

.method public static synthetic lambda$ywUnzpgdTXQrUGtfk74WDJTOgJ8(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lcom/mimikko/mimikkoui/servant_service/ServantRecord;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/service/ServantServiceImpl;->b(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)Lcom/mimikko/mimikkoui/servant_service/ServantRecord;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public doOrder(Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 56
    invoke-virtual/range {v0 .. v5}, Lcom/mimikko/servant/service/ServantServiceImpl;->doOrder(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;)V

    return-void
.end method

.method public doOrder(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 61
    invoke-static {p1, p2, p3, p4, p5}, Lcom/mimikko/servant/utils/g;->doOrder(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;)V

    return-void
.end method

.method public getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 51
    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    return-object p1
.end method

.method public getServantDefAppearanceId(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 106
    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->jZ(Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearance;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 107
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getId()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getServantFilePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 112
    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getServantRecords(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;",
            ">;"
        }
    .end annotation

    .line 71
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0xa

    .line 72
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xc

    .line 73
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v2, 0xd

    .line 74
    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    .line 75
    invoke-static {p1}, Ldef/bkv;->gW(Landroid/content/Context;)Ldef/bkv;

    move-result-object p1

    .line 76
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ldef/bkv;->b(Ljava/lang/String;Ljava/util/Date;)Ljava/util/List;

    move-result-object p1

    .line 77
    invoke-static {p1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object p2, Lcom/mimikko/servant/service/-$$Lambda$ServantServiceImpl$ywUnzpgdTXQrUGtfk74WDJTOgJ8;->INSTANCE:Lcom/mimikko/servant/service/-$$Lambda$ServantServiceImpl$ywUnzpgdTXQrUGtfk74WDJTOgJ8;

    .line 78
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 79
    invoke-virtual {p1}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public isAppSilent()Z
    .locals 1

    .line 46
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->isAppSilent()Z

    move-result v0

    return v0
.end method

.method public isMute()Z
    .locals 1

    .line 36
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/f;->isMute()Z

    move-result v0

    return v0
.end method

.method public playSound(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/MediaInfo;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/servant_service/MediaInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 96
    invoke-static {p1, p2}, Ldef/ble;->playSound(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/MediaInfo;)V

    return-void
.end method

.method public requestLoginServantData()V
    .locals 1

    .line 66
    invoke-static {}, Lcom/mimikko/servant/utils/e;->ayU()Lcom/mimikko/servant/utils/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/utils/e;->requestLoginServantData()V

    return-void
.end method

.method public saveServantRecords(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/ServantRecord;)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 84
    new-instance v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    invoke-direct {v0}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;-><init>()V

    .line 85
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->setId(Ljava/lang/String;)V

    .line 86
    iget-object v1, p2, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;->servantId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->setServantId(Ljava/lang/String;)V

    .line 87
    iget-object v1, p2, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;->servantWord:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->setDoc(Ljava/lang/String;)V

    .line 88
    iget-wide v1, p2, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;->recordTime:J

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->setTimeStamp(J)V

    .line 89
    invoke-static {p1}, Ldef/bkv;->gW(Landroid/content/Context;)Ldef/bkv;

    move-result-object p1

    .line 90
    invoke-virtual {p1, v0}, Ldef/bkv;->a(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)V

    return-void
.end method

.method public setMute(Z)V
    .locals 1

    .line 41
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/servant/utils/f;->setMute(Z)V

    return-void
.end method

.method public stopPlaySound(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 101
    invoke-static {p1}, Ldef/ble;->stopPlaySound(Landroid/content/Context;)V

    return-void
.end method
