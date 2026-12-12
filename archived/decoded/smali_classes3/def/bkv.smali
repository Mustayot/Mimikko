.class public Ldef/bkv;
.super Ljava/lang/Object;
.source "HistoryDataSource.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "HistoryDataSource"

.field private static volatile dfM:Ldef/bkv;


# instance fields
.field private dfN:I

.field private dfO:Ldef/bra;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/bkv;->mContext:Landroid/content/Context;

    .line 33
    iget-object p1, p0, Ldef/bkv;->mContext:Landroid/content/Context;

    const-string v0, "key_clear_history_day"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ldef/bkv;->dfN:I

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p1, "HistoryDataSource"

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saveRecord entity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private axq()V
    .locals 1

    .line 93
    new-instance v0, Ldef/-$$Lambda$bkv$KZiFnt8Qn8JG7osiyNhxI8cEgyw;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bkv$KZiFnt8Qn8JG7osiyNhxI8cEgyw;-><init>(Ldef/bkv;)V

    invoke-static {v0}, Ldef/bhp;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic axr()V
    .locals 5

    .line 94
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 95
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v1, 0x6

    .line 96
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 97
    iget v2, p0, Ldef/bkv;->dfN:I

    if-ne v2, v1, :cond_0

    return-void

    :cond_0
    const-string v2, "HistoryDataSource"

    .line 100
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mayClearYesterdayRecord mClearDay="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ldef/bkv;->dfN:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    iput v1, p0, Ldef/bkv;->dfN:I

    .line 102
    iget-object v2, p0, Ldef/bkv;->mContext:Landroid/content/Context;

    const-string v3, "key_clear_history_day"

    invoke-static {v2, v3, v1}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    const/16 v1, 0xa

    const/4 v2, 0x0

    .line 103
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    .line 104
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 105
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 107
    :try_start_0
    invoke-virtual {p0}, Ldef/bkv;->axp()Ldef/bra;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bra;->aFV()Lio/requery/query/h;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    aput-object v4, v3, v2

    .line 108
    invoke-interface {v1, v3}, Lio/requery/query/h;->a([Ljava/lang/Class;)Lio/requery/query/x;

    move-result-object v1

    sget-object v2, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->TIME_STAMP:Lio/requery/meta/n;

    .line 109
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0}, Lio/requery/meta/n;->bU(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/f;

    invoke-interface {v1, v0}, Lio/requery/query/x;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v0

    .line 110
    invoke-interface {v0}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/brd;

    invoke-virtual {v0}, Ldef/brd;->call()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "HistoryDataSource"

    .line 111
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mayClearYesterdayRecord count="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 113
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static gW(Landroid/content/Context;)Ldef/bkv;
    .locals 2

    .line 40
    sget-object v0, Ldef/bkv;->dfM:Ldef/bkv;

    if-nez v0, :cond_1

    .line 41
    const-class v0, Ldef/bkv;

    monitor-enter v0

    .line 42
    :try_start_0
    sget-object v1, Ldef/bkv;->dfM:Ldef/bkv;

    if-nez v1, :cond_0

    .line 43
    new-instance v1, Ldef/bkv;

    invoke-direct {v1, p0}, Ldef/bkv;-><init>(Landroid/content/Context;)V

    sput-object v1, Ldef/bkv;->dfM:Ldef/bkv;

    .line 45
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 47
    :cond_1
    :goto_0
    sget-object p0, Ldef/bkv;->dfM:Ldef/bkv;

    return-object p0
.end method

.method public static synthetic lambda$6KjqgaKtPBXNC2RKTk0P48OxPaA(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/bkv;->a(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)V

    return-void
.end method

.method public static synthetic lambda$KZiFnt8Qn8JG7osiyNhxI8cEgyw(Ldef/bkv;)V
    .locals 0

    invoke-direct {p0}, Ldef/bkv;->axr()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    const-string v0, "HistoryDataSource"

    const-string v1, "saveRecord: "

    .line 60
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p0}, Ldef/bkv;->axp()Ldef/bra;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bra;->cr(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Lio/reactivex/Single;->toObservable()Lio/reactivex/Observable;

    move-result-object v0

    .line 63
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bkv$6KjqgaKtPBXNC2RKTk0P48OxPaA;

    invoke-direct {v1, p1}, Ldef/-$$Lambda$bkv$6KjqgaKtPBXNC2RKTk0P48OxPaA;-><init>(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)V

    sget-object p1, Ldef/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Ldef/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 64
    invoke-virtual {v0, v1, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 68
    invoke-direct {p0}, Ldef/bkv;->axq()V

    return-void
.end method

.method public axp()Ldef/bra;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Ldef/bkv;->dfO:Ldef/bra;

    if-nez v0, :cond_0

    .line 52
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v0

    iput-object v0, p0, Ldef/bkv;->dfO:Ldef/bra;

    .line 54
    :cond_0
    iget-object v0, p0, Ldef/bkv;->dfO:Ldef/bra;

    return-object v0
.end method

.method public b(Ljava/lang/String;Ljava/util/Date;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Date;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ServantHistoryRecordEntity;",
            ">;"
        }
    .end annotation

    const-string p2, "HistoryDataSource"

    const-string v0, "getTodayHistoryRecords: "

    .line 80
    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-virtual {p0}, Ldef/bkv;->axp()Ldef/bra;

    move-result-object p2

    const-class v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    const/4 v1, 0x0

    new-array v1, v1, [Lio/requery/meta/n;

    invoke-virtual {p2, v0, v1}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p2

    sget-object v0, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 82
    invoke-interface {v0, p1}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/f;

    invoke-interface {p2, p1}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p1

    sget-object p2, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->TIME_STAMP:Lio/requery/meta/n;

    .line 83
    invoke-interface {p2}, Lio/requery/meta/n;->aHT()Lio/requery/query/OrderingExpression;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/requery/query/ay;->B(Lio/requery/query/l;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/y;

    const/16 p2, 0x14

    .line 84
    invoke-interface {p1, p2}, Lio/requery/query/y;->qG(I)Lio/requery/query/ag;

    move-result-object p1

    .line 85
    invoke-interface {p1}, Lio/requery/query/ag;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/brc;

    invoke-virtual {p1}, Ldef/brc;->ve()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
