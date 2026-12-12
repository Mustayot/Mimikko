.class public Lcom/mimikko/user/function/feedback/edit/d;
.super Ldef/big;
.source "FeedbackPresenter.java"

# interfaces
.implements Lcom/mimikko/user/function/feedback/edit/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/user/function/feedback/edit/a$b;",
        ">;",
        "Lcom/mimikko/user/function/feedback/edit/a$a;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FeedbackPresenter"

.field private static final doI:J = 0xa00000L

.field private static final doJ:I = 0x6

.field private static final doK:Ljava/lang/String; = "feedback"

.field private static final doL:Ljava/lang/String; = "feedback/pic"

.field private static final doM:Ljava/lang/String; = "feedback/video"


# instance fields
.field private cDV:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation
.end field

.field protected dmn:Ldef/blo;

.field private doN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected doO:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;"
        }
    .end annotation
.end field

.field private doP:I

.field private doQ:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private doR:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private doS:Z

.field private doT:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 19

    move-object/from16 v0, p0

    .line 50
    invoke-direct/range {p0 .. p0}, Ldef/big;-><init>()V

    const-string v1, "\u52a9\u624b"

    const-string v2, "\u684c\u9762"

    const-string v3, "\u7528\u6237\u4e2d\u5fc3"

    const-string v4, "\u6267\u52e4\u8868"

    const-string v5, "\u7b7e\u5230"

    const-string v6, "\u58c1\u7eb8"

    const-string v7, "\u5929\u6c14\u5c0f\u63d2\u4ef6"

    const-string v8, "\u517d\u8033\u5546\u5e97"

    const-string v9, "\u652f\u4ed8"

    const-string v10, "\u5206\u4eab"

    const-string v11, "\u756a\u5267"

    const-string v12, "\u65b0\u95fb\u8d44\u8baf"

    const-string v13, "\u6bcf\u65e5\u5b89\u5229"

    const-string v14, "\u52a9\u624b\u7ffb\u8bd1\u5c0f\u63d2\u4ef6"

    const-string v15, "\u5907\u5fd8\u5f55"

    const-string v16, "\u5e2e\u52a9"

    const-string v17, "\u53cd\u9988\u5efa\u8bae"

    const-string v18, "\u4efb\u52a1\u5956\u52b1"

    .line 60
    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/mimikko/user/function/feedback/edit/d;->doN:Ljava/util/List;

    .line 64
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, v0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v1, -0x1

    .line 66
    iput v1, v0, Lcom/mimikko/user/function/feedback/edit/d;->doP:I

    .line 68
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/mimikko/user/function/feedback/edit/d;->cDV:Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 75
    iput-boolean v1, v0, Lcom/mimikko/user/function/feedback/edit/d;->doS:Z

    return-void
.end method

.method private static synthetic D(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 316
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private D(Ljava/util/ArrayList;)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 297
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 300
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cDV:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 301
    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$TdpFDqndvgDlvVDX5atUpGdLPYI;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$TdpFDqndvgDlvVDX5atUpGdLPYI;-><init>(Lcom/mimikko/user/function/feedback/edit/d;)V

    .line 302
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$i1CzKkHABP0yaSoTdkLh8EOzrIE;->INSTANCE:Lcom/mimikko/user/function/feedback/edit/-$$Lambda$i1CzKkHABP0yaSoTdkLh8EOzrIE;

    .line 303
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    .line 304
    invoke-virtual {p1}, Lio/reactivex/Observable;->distinct()Lio/reactivex/Observable;

    move-result-object p1

    .line 305
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    .line 306
    invoke-interface {v0}, Lcom/mimikko/user/function/feedback/edit/a$b;->agL()Ldef/bnu;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object p1

    .line 307
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->unsubscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 308
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$eqHwYrZe9gHrG5-hdZmieMvObnQ;->INSTANCE:Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$eqHwYrZe9gHrG5-hdZmieMvObnQ;

    .line 309
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->flatMapIterable(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$KEJCpfzu_1itK2Vv_ZOY2RHC-Ko;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$KEJCpfzu_1itK2Vv_ZOY2RHC-Ko;-><init>(Lcom/mimikko/user/function/feedback/edit/d;)V

    .line 310
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$lYc20q--atoTjXtqGWl1BDAdLmU;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$lYc20q--atoTjXtqGWl1BDAdLmU;-><init>(Lcom/mimikko/user/function/feedback/edit/d;)V

    .line 311
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->doOnNext(Lio/reactivex/functions/Consumer;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$waMLnlz1KdErT9SHhjto1aBsZko;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$waMLnlz1KdErT9SHhjto1aBsZko;-><init>(Lcom/mimikko/user/function/feedback/edit/d;)V

    sget-object v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$m4ueT9gud9IOUtLCLBrwCnZe0U0;->INSTANCE:Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$m4ueT9gud9IOUtLCLBrwCnZe0U0;

    .line 315
    invoke-virtual {p1, v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private E(Ljava/util/ArrayList;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;"
        }
    .end annotation

    .line 394
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    .line 395
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 397
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_0

    .line 398
    new-instance v4, Lcom/mimikko/user/function/feedback/edit/c;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-direct {v4, v5, v6}, Lcom/mimikko/user/function/feedback/edit/c;-><init>(ILcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 400
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    .line 401
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 402
    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/function/feedback/edit/c;

    .line 403
    invoke-virtual {v1}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object v3

    .line 405
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mimikko/user/function/feedback/edit/c;

    .line 406
    invoke-virtual {v6}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object v7

    .line 407
    invoke-direct {p0, v6}, Lcom/mimikko/user/function/feedback/edit/d;->b(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-direct {p0, v1}, Lcom/mimikko/user/function/feedback/edit/d;->b(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 408
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 409
    invoke-virtual {v1}, Lcom/mimikko/user/function/feedback/edit/c;->aAg()Z

    move-result v4

    invoke-virtual {v6, v4}, Lcom/mimikko/user/function/feedback/edit/c;->fp(Z)V

    .line 410
    invoke-virtual {v1}, Lcom/mimikko/user/function/feedback/edit/c;->aAh()Z

    move-result v4

    invoke-virtual {v6, v4}, Lcom/mimikko/user/function/feedback/edit/c;->fq(Z)V

    .line 411
    invoke-virtual {v1}, Lcom/mimikko/user/function/feedback/edit/c;->aAi()Z

    move-result v4

    invoke-virtual {v6, v4}, Lcom/mimikko/user/function/feedback/edit/c;->fr(Z)V

    .line 412
    invoke-virtual {v1}, Lcom/mimikko/user/function/feedback/edit/c;->isDelete()Z

    move-result v4

    invoke-virtual {v6, v4}, Lcom/mimikko/user/function/feedback/edit/c;->fo(Z)V

    .line 413
    invoke-virtual {v1}, Lcom/mimikko/user/function/feedback/edit/c;->aAk()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/mimikko/user/function/feedback/edit/c;->kH(Ljava/lang/String;)V

    .line 414
    invoke-virtual {v1}, Lcom/mimikko/user/function/feedback/edit/c;->aAj()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/mimikko/user/function/feedback/edit/c;->kG(Ljava/lang/String;)V

    const/4 v4, 0x1

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    :goto_2
    if-nez v4, :cond_1

    .line 420
    invoke-direct {p0, v1}, Lcom/mimikko/user/function/feedback/edit/d;->b(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 421
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqb()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 422
    invoke-virtual {v1}, Lcom/mimikko/user/function/feedback/edit/c;->aAk()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 423
    invoke-virtual {v1}, Lcom/mimikko/user/function/feedback/edit/c;->aAk()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    goto/16 :goto_1

    .line 427
    :cond_4
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    .line 428
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p1
.end method

.method private F(Ljava/util/ArrayList;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 432
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    const-string v2, "FeedbackPresenter"

    .line 433
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " selected filess = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    iget-object v2, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v3, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-gtz v3, :cond_0

    const/4 v3, 0x0

    goto :goto_1

    :cond_0
    iget-object v3, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v4

    :goto_1
    new-instance v5, Lcom/mimikko/user/function/feedback/edit/c;

    .line 435
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-direct {v5, v4, v6}, Lcom/mimikko/user/function/feedback/edit/c;-><init>(ILcom/mimikko/mimikkoui/photo_process/album/AlbumFile;)V

    .line 434
    invoke-virtual {v2, v3, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 437
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/edit/d;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private synthetic a(ZLcom/mimikko/user/function/feedback/edit/c;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 327
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/edit/d;->b(ZLcom/mimikko/user/function/feedback/edit/c;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method private static synthetic a(Ljava/util/concurrent/CopyOnWriteArrayList;)Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-object p0
.end method

.method private a(Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 1

    const/4 v0, 0x0

    .line 441
    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/feedback/edit/c;->fp(Z)V

    .line 442
    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/feedback/edit/c;->fr(Z)V

    .line 443
    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/feedback/edit/c;->fq(Z)V

    .line 444
    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/feedback/edit/c;->fs(Z)V

    return-void
.end method

.method private a(Lcom/mimikko/user/function/feedback/edit/c;Ljava/io/File;)V
    .locals 6

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    .line 356
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0xa00000

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 357
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/d;->a(Lcom/mimikko/user/function/feedback/edit/c;)V

    .line 358
    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/feedback/edit/c;->fs(Z)V

    .line 359
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/d;->aAm()V

    return-void

    .line 362
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqc()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 363
    :goto_0
    invoke-static {p2}, Lcom/mimikko/common/network/a;->N(Ljava/io/File;)Lokhttp3/y$b;

    move-result-object p2

    .line 364
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/d;->dmn:Ldef/blo;

    if-eqz v0, :cond_2

    const-string v0, "feedback/video"

    goto :goto_1

    :cond_2
    const-string v0, "feedback/pic"

    :goto_1
    invoke-interface {v1, p2, v0}, Ldef/blo;->a(Lokhttp3/y$b;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p2

    new-instance v0, Lcom/mimikko/user/function/feedback/edit/d$2;

    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/feedback/edit/a$b;

    .line 365
    invoke-interface {v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/mimikko/user/function/feedback/edit/d$2;-><init>(Lcom/mimikko/user/function/feedback/edit/d;Landroid/content/Context;Lcom/mimikko/user/function/feedback/edit/c;)V

    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    .line 390
    invoke-interface {p1}, Lcom/mimikko/user/function/feedback/edit/a$b;->agL()Ldef/bnu;

    move-result-object p1

    .line 364
    invoke-static {p2, v0, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/user/function/feedback/edit/c;Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 333
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/d;->a(Lcom/mimikko/user/function/feedback/edit/c;)V

    const/4 v0, 0x0

    .line 334
    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/feedback/edit/c;->fr(Z)V

    .line 335
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/d;->aAm()V

    .line 336
    invoke-virtual {p2}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/d;->a(Lcom/mimikko/user/function/feedback/edit/c;)V

    return-void
.end method

.method private a(ZLcom/mimikko/user/function/feedback/edit/c;Ljava/lang/String;)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 321
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAg()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAh()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAi()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 325
    invoke-virtual {p2, v0}, Lcom/mimikko/user/function/feedback/edit/c;->fp(Z)V

    .line 326
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$mWQH6Dvse9VbtZHUeYYpltBXam4;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$mWQH6Dvse9VbtZHUeYYpltBXam4;-><init>(Lcom/mimikko/user/function/feedback/edit/d;ZLcom/mimikko/user/function/feedback/edit/c;Ljava/lang/String;)V

    .line 327
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 328
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p3

    invoke-virtual {p1, p3}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p3, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p3, Lcom/mimikko/user/function/feedback/edit/a$b;

    .line 329
    invoke-interface {p3}, Lcom/mimikko/user/function/feedback/edit/a$b;->agL()Ldef/bnu;

    move-result-object p3

    invoke-virtual {p1, p3}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object p1

    .line 330
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p3

    invoke-virtual {p1, p3}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p3, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$SnI4zOiInEDdI6mR53eiFmq_Y6A;

    invoke-direct {p3, p0, p2}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$SnI4zOiInEDdI6mR53eiFmq_Y6A;-><init>(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;)V

    new-instance v0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$4yjxWFq2qJ95-5VwjkY_uDJrLz0;

    invoke-direct {v0, p0, p2}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$4yjxWFq2qJ95-5VwjkY_uDJrLz0;-><init>(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;)V

    .line 331
    invoke-virtual {p1, p3, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 322
    invoke-virtual {p2, p1}, Lcom/mimikko/user/function/feedback/edit/c;->fo(Z)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/edit/d;Z)Z
    .locals 0

    .line 50
    iput-boolean p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->doS:Z

    return p1
.end method

.method private aAm()V
    .locals 3

    .line 284
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$qsUIQahrhDpEtpYojGordpSDqoo;->INSTANCE:Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$qsUIQahrhDpEtpYojGordpSDqoo;

    .line 285
    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    .line 286
    invoke-virtual {v0}, Ldef/ib;->vf()Ldef/hv;

    move-result-object v0

    .line 287
    invoke-virtual {v0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 290
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lcom/mimikko/user/function/feedback/edit/c;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lcom/mimikko/user/function/feedback/edit/c;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 292
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->bD(Ljava/util/List;)V

    return-void
.end method

.method private aAn()Ljava/lang/String;
    .locals 2

    .line 468
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "feedback"

    invoke-static {v0, v1}, Ldef/bgw;->t(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private aAo()Ljava/io/File;
    .locals 3

    .line 472
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bcv;->fp(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 473
    new-instance v1, Ljava/io/File;

    const-string v2, "AlbumCache"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method private aAp()V
    .locals 2

    .line 487
    new-instance v0, Lcom/mimikko/user/function/feedback/edit/d$3;

    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/feedback/edit/d$3;-><init>(Lcom/mimikko/user/function/feedback/edit/d;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->doT:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private b(ZLcom/mimikko/user/function/feedback/edit/c;Ljava/lang/String;)Ljava/io/File;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 343
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/auw;->cC(Landroid/content/Context;)Ldef/auw;

    move-result-object p1

    .line 344
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p3}, Ldef/auw;->U(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 346
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v0, 0x0

    .line 347
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->WEBP:Landroid/graphics/Bitmap$CompressFormat;

    invoke-static {p1, p3, v0, v1}, Ldef/bgw;->a(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;)Ljava/lang/String;

    move-result-object p1

    .line 349
    :goto_0
    invoke-virtual {p2, p1}, Lcom/mimikko/user/function/feedback/edit/c;->kH(Ljava/lang/String;)V

    const-string p2, "FeedbackPresenter"

    .line 350
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " uploadPath "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", fileSize="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ldef/bgw;->aa(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p2
.end method

.method private synthetic b(ILjava/util/ArrayList;)V
    .locals 0

    .line 123
    invoke-direct {p0, p2}, Lcom/mimikko/user/function/feedback/edit/d;->D(Ljava/util/ArrayList;)V

    return-void
.end method

.method private synthetic b(Lcom/mimikko/user/function/feedback/edit/c;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 331
    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/feedback/edit/d;->a(Lcom/mimikko/user/function/feedback/edit/c;Ljava/io/File;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/feedback/edit/d;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/d;->aAm()V

    return-void
.end method

.method private b(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 477
    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/c;->getItemType()I

    move-result p1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic c(Lcom/mimikko/user/function/feedback/edit/d;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private synthetic c(Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 1

    const/4 v0, 0x0

    .line 460
    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/feedback/edit/c;->fo(Z)V

    .line 461
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cDV:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic d(Lcom/mimikko/user/function/feedback/edit/d;)Ldef/bij;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private synthetic d(Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 315
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/d;->aAm()V

    return-void
.end method

.method static synthetic e(Lcom/mimikko/user/function/feedback/edit/d;)Ldef/bij;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private synthetic e(Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 312
    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqc()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 313
    :goto_0
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/d;->aAn()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, p1, v1}, Lcom/mimikko/user/function/feedback/edit/d;->a(ZLcom/mimikko/user/function/feedback/edit/c;Ljava/lang/String;)V

    return-void
.end method

.method private eT(Ljava/lang/String;)Z
    .locals 1

    .line 481
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method static synthetic f(Lcom/mimikko/user/function/feedback/edit/d;)Ldef/bij;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private synthetic f(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 310
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/d;->b(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result p1

    return p1
.end method

.method private static synthetic g(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 1

    .line 285
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->getItemType()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static synthetic h(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 2

    .line 249
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->getItemType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->aAh()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static synthetic i(Lcom/mimikko/user/function/feedback/edit/c;)Ljava/lang/String;
    .locals 0

    .line 210
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->aAj()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic j(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 2

    .line 208
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->getItemType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 209
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->aAj()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static synthetic k(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 2

    .line 193
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->getItemType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/c;->aAg()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private kI(Ljava/lang/String;)V
    .locals 2

    .line 448
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 449
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    const-class v1, Lcom/mimikko/user/function/feedback/edit/b;

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/e;->e(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/b;

    .line 450
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/b;->azV()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->oU(I)V

    .line 451
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/b;->azW()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->ks(Ljava/lang/String;)V

    .line 452
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/b;->azX()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->kt(Ljava/lang/String;)V

    .line 453
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/b;->getPhone()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->ku(Ljava/lang/String;)V

    .line 454
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/b;->getEmail()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->kv(Ljava/lang/String;)V

    .line 455
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/b;->getModule()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->kw(Ljava/lang/String;)V

    .line 456
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/b;->getFiles()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    .line 457
    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/edit/b;->getFiles()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    sget-object v0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$577E3jF2_FSoqmWjF5BQnWQ8D2g;->INSTANCE:Lcom/mimikko/user/function/feedback/edit/-$$Lambda$577E3jF2_FSoqmWjF5BQnWQ8D2g;

    .line 458
    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$qwNM-N7Is8xb_AjiaZSWMvzeyho;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$qwNM-N7Is8xb_AjiaZSWMvzeyho;-><init>(Lcom/mimikko/user/function/feedback/edit/d;)V

    .line 459
    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/ij;)V

    .line 464
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/d;->aAm()V

    return-void
.end method

.method public static synthetic lambda$4yjxWFq2qJ95-5VwjkY_uDJrLz0(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/feedback/edit/d;->a(Lcom/mimikko/user/function/feedback/edit/c;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$AEKO1NCZ7tXPhzukm29RuNpXAhI(Lcom/mimikko/user/function/feedback/edit/d;ILjava/util/ArrayList;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/feedback/edit/d;->b(ILjava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic lambda$BLKAzu5sIx47ZCIdKCZUMON649M(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/feedback/edit/d;->k(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$KEJCpfzu_1itK2Vv_ZOY2RHC-Ko(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/d;->f(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$SnI4zOiInEDdI6mR53eiFmq_Y6A(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/feedback/edit/d;->b(Lcom/mimikko/user/function/feedback/edit/c;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic lambda$TdpFDqndvgDlvVDX5atUpGdLPYI(Lcom/mimikko/user/function/feedback/edit/d;Ljava/util/ArrayList;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/d;->F(Ljava/util/ArrayList;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$cHkgVL6DcRS3Gpg7Cm_eBtHyN4M(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/feedback/edit/d;->j(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$eqHwYrZe9gHrG5-hdZmieMvObnQ(Ljava/util/concurrent/CopyOnWriteArrayList;)Ljava/lang/Iterable;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/feedback/edit/d;->a(Ljava/util/concurrent/CopyOnWriteArrayList;)Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$lYc20q--atoTjXtqGWl1BDAdLmU(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/d;->e(Lcom/mimikko/user/function/feedback/edit/c;)V

    return-void
.end method

.method public static synthetic lambda$m4ueT9gud9IOUtLCLBrwCnZe0U0(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/feedback/edit/d;->D(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$mWQH6Dvse9VbtZHUeYYpltBXam4(Lcom/mimikko/user/function/feedback/edit/d;ZLcom/mimikko/user/function/feedback/edit/c;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/user/function/feedback/edit/d;->a(ZLcom/mimikko/user/function/feedback/edit/c;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$qsUIQahrhDpEtpYojGordpSDqoo(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/feedback/edit/d;->g(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$qwNM-N7Is8xb_AjiaZSWMvzeyho(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/d;->c(Lcom/mimikko/user/function/feedback/edit/c;)V

    return-void
.end method

.method public static synthetic lambda$rVPwt6oAXCN53nyViG0BGWloyQA(Lcom/mimikko/user/function/feedback/edit/c;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/feedback/edit/d;->h(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$sNbuzmh-dnuPG7OzelLZ7rQ1q1k(Lcom/mimikko/user/function/feedback/edit/c;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/feedback/edit/d;->i(Lcom/mimikko/user/function/feedback/edit/c;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$waMLnlz1KdErT9SHhjto1aBsZko(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/edit/d;->d(Lcom/mimikko/user/function/feedback/edit/c;)V

    return-void
.end method


# virtual methods
.method public ZQ()V
    .locals 3

    .line 79
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->dmn:Ldef/blo;

    .line 80
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bjo;->gK(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "key_feedback_temp_data"

    const-string v2, ""

    .line 81
    invoke-virtual {v0, v1, v2}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/user/function/feedback/edit/d;->doQ:Ldef/yt;

    const-string v1, "key_feedback_temp_data_list"

    const-string v2, ""

    .line 82
    invoke-virtual {v0, v1, v2}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->doR:Ldef/yt;

    .line 83
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->doQ:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/d;->kI(Ljava/lang/String;)V

    .line 84
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/d;->aAp()V

    return-void
.end method

.method public a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 17

    move-object/from16 v0, p0

    .line 248
    iget-object v1, v0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v1

    sget-object v2, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$rVPwt6oAXCN53nyViG0BGWloyQA;->INSTANCE:Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$rVPwt6oAXCN53nyViG0BGWloyQA;

    .line 249
    invoke-virtual {v1, v2}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v1

    .line 250
    invoke-virtual {v1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v5

    .line 251
    iget-boolean v1, v0, Lcom/mimikko/user/function/feedback/edit/d;->doS:Z

    if-nez v1, :cond_0

    .line 252
    new-instance v1, Lcom/mimikko/user/function/feedback/edit/b;

    move-object v2, v1

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p7

    invoke-direct/range {v2 .. v9}, Lcom/mimikko/user/function/feedback/edit/b;-><init>(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    iget-object v2, v0, Lcom/mimikko/user/function/feedback/edit/d;->doQ:Ldef/yt;

    invoke-virtual {v1}, Lcom/mimikko/user/function/feedback/edit/b;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ldef/yt;->set(Ljava/lang/Object;)V

    const-string v1, "FeedbackPresenter"

    .line 254
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " feedback request data record = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/mimikko/user/function/feedback/edit/d;->doQ:Ldef/yt;

    invoke-interface {v3}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 257
    :cond_0
    iget-object v1, v0, Lcom/mimikko/user/function/feedback/edit/d;->doQ:Ldef/yt;

    invoke-interface {v1}, Ldef/yt;->delete()V

    .line 259
    iget-object v1, v0, Lcom/mimikko/user/function/feedback/edit/d;->doR:Ldef/yt;

    invoke-interface {v1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 261
    new-instance v2, Lcom/google/gson/e;

    invoke-direct {v2}, Lcom/google/gson/e;-><init>()V

    new-instance v3, Lcom/mimikko/user/function/feedback/edit/d$1;

    invoke-direct {v3, v0}, Lcom/mimikko/user/function/feedback/edit/d$1;-><init>(Lcom/mimikko/user/function/feedback/edit/d;)V

    .line 262
    invoke-virtual {v3}, Lcom/mimikko/user/function/feedback/edit/d$1;->fb()Ljava/lang/reflect/Type;

    move-result-object v3

    .line 261
    invoke-virtual {v2, v1, v3}, Lcom/google/gson/e;->c(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_1

    .line 264
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 266
    :cond_1
    iget-object v2, v0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v2}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, v0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v3, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v3}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgp;->T(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 267
    iget-object v3, v0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v3, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v3}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Ldef/bgp;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    .line 268
    invoke-static {}, Lcom/mimikko/common/utils/c;->XR()Lcom/mimikko/common/utils/c;

    move-result-object v3

    iget-object v4, v0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v4, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v4}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mimikko/common/utils/c;->cr(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14

    .line 269
    sget-object v12, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 270
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 271
    new-instance v15, Lcom/mimikko/user/function/feedback/edit/b;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    sget-object v16, Landroid/os/Build;->BRAND:Ljava/lang/String;

    move-object v2, v15

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p7

    move-object v0, v15

    move-object/from16 v15, p6

    invoke-direct/range {v2 .. v16}, Lcom/mimikko/user/function/feedback/edit/b;-><init>(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    .line 276
    iget-object v2, v0, Lcom/mimikko/user/function/feedback/edit/d;->doR:Ldef/yt;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 277
    invoke-direct/range {p0 .. p0}, Lcom/mimikko/user/function/feedback/edit/d;->aAn()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 278
    invoke-direct/range {p0 .. p0}, Lcom/mimikko/user/function/feedback/edit/d;->aAo()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    const-string v1, "FeedbackPresenter"

    .line 279
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " feedback request data record list = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/mimikko/user/function/feedback/edit/d;->doR:Ldef/yt;

    invoke-interface {v3}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 172
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xc

    if-ge v0, v1, :cond_0

    goto/16 :goto_0

    .line 177
    :cond_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 178
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_feedback_qq:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 182
    :cond_1
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p4}, Ldef/bhi;->ir(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 183
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_feedback_phone:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 187
    :cond_2
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p5}, Ldef/bhi;->is(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 188
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_feedback_email:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 192
    :cond_3
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$BLKAzu5sIx47ZCIdKCZUMON649M;->INSTANCE:Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$BLKAzu5sIx47ZCIdKCZUMON649M;

    .line 193
    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    .line 194
    invoke-virtual {v0}, Ldef/ib;->vf()Ldef/hv;

    move-result-object v0

    .line 195
    invoke-virtual {v0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 198
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_feedback_not_request_annex:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 202
    :cond_4
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    if-eqz v0, :cond_5

    .line 203
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/feedback/edit/a$b;->ach()V

    .line 207
    :cond_5
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->doO:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$cHkgVL6DcRS3Gpg7Cm_eBtHyN4M;->INSTANCE:Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$cHkgVL6DcRS3Gpg7Cm_eBtHyN4M;

    .line 208
    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$sNbuzmh-dnuPG7OzelLZ7rQ1q1k;->INSTANCE:Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$sNbuzmh-dnuPG7OzelLZ7rQ1q1k;

    .line 210
    invoke-virtual {v0, v1}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v0

    .line 211
    invoke-virtual {v0}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v2

    .line 213
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgp;->T(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 214
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v1}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ldef/bgp;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 215
    invoke-static {}, Lcom/mimikko/common/utils/c;->XR()Lcom/mimikko/common/utils/c;

    move-result-object v3

    iget-object v4, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v4, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v4}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mimikko/common/utils/c;->cr(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 217
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 219
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v5

    invoke-virtual {v5}, Ldef/bma;->Xq()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 220
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v5

    invoke-virtual {v5}, Ldef/bma;->getUserName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 221
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u7528\u6237ID: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 223
    :cond_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u53cd\u9988\u7c7b\u578b: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 224
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8f6f\u4ef6\u7248\u672c\u53f7: "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 225
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u8f6f\u4ef6\u7248\u672c\u540d: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Android\u7cfb\u7edf\u7248\u672c: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AndroidSDK\u7248\u672c: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 228
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u624b\u673aRom\u7248\u672c: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u624b\u673a\u578b\u53f7: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 230
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "\u624b\u673a\u5382\u5546: "

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 231
    invoke-static {p7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 232
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "\u6a21\u5757: "

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    const-string p1, ","

    .line 234
    invoke-static {p1, v4}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v7

    const-string p1, "\n"

    .line 235
    invoke-static {p1, v4}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    const-string p1, "FeedbackPresenter"

    .line 237
    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    const-string p7, "request feedback files = "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p7

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p7, ", content = "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p7, ", email = "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p7, " , phone = "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p7, " , qq "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p7, ", types = "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    invoke-virtual {v7}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p7

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    .line 237
    invoke-static {p1, p6}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/d;->dmn:Ldef/blo;

    move-object v3, p2

    move-object v4, p5

    move-object v5, p4

    move-object v6, p3

    invoke-interface/range {v1 .. v7}, Ldef/blo;->a(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/d;->doT:Lcom/mimikko/common/network/c;

    iget-object p3, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p3, Lcom/mimikko/user/function/feedback/edit/a$b;

    .line 242
    invoke-interface {p3}, Lcom/mimikko/user/function/feedback/edit/a$b;->agL()Ldef/bnu;

    move-result-object p3

    .line 240
    invoke-static {p1, p2, p3}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void

    .line 173
    :cond_8
    :goto_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_feedback_content:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->fB(Ljava/lang/String;)V

    return-void
.end method

.method public azU()V
    .locals 3

    .line 89
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/d;->doN:Ljava/util/List;

    iget v2, p0, Lcom/mimikko/user/function/feedback/edit/d;->doP:I

    invoke-interface {v0, v1, v2}, Lcom/mimikko/user/function/feedback/edit/a$b;->o(Ljava/util/List;I)V

    return-void
.end method

.method public oW(I)V
    .locals 1

    .line 94
    iput p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->doP:I

    .line 95
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->doN:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 96
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/feedback/edit/a$b;->kw(Ljava/lang/String;)V

    return-void
.end method

.method public p(Ljava/util/List;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;I)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 101
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-le p2, v0, :cond_0

    return-void

    .line 104
    :cond_0
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/c;

    .line 106
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/d;->b(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result v1

    const/4 v2, 0x6

    if-nez v1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v1, v2, :cond_1

    .line 107
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$q;->msg_feedback_max_file:I

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 111
    :cond_1
    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/edit/c;->getItemType()I

    move-result v1

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v1, v3, :cond_2

    .line 112
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/b;->fd(Landroid/content/Context;)Ldef/bca;

    move-result-object p2

    .line 113
    invoke-interface {p2}, Ldef/bca;->aql()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/bbh;

    const-string v0, "\u56fe\u7247/\u89c6\u9891"

    .line 114
    invoke-virtual {p2, v0}, Ldef/bbh;->hp(Ljava/lang/String;)Ldef/bbj;

    move-result-object p2

    check-cast p2, Ldef/bbh;

    const/4 v0, 0x3

    .line 115
    invoke-virtual {p2, v0}, Ldef/bbh;->mC(I)Ldef/bbn;

    move-result-object p2

    check-cast p2, Ldef/bbh;

    .line 116
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr v2, p1

    invoke-virtual {p2, v2}, Ldef/bbh;->mx(I)Ldef/bbh;

    move-result-object p1

    .line 117
    invoke-virtual {p1, v4}, Ldef/bbh;->ep(Z)Ldef/bbn;

    move-result-object p1

    check-cast p1, Ldef/bbh;

    .line 118
    invoke-virtual {p1, v4}, Ldef/bbh;->mA(I)Ldef/bbl;

    move-result-object p1

    check-cast p1, Ldef/bbh;

    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/d;->cDV:Ljava/util/ArrayList;

    .line 119
    invoke-virtual {p1, p2}, Ldef/bbh;->aO(Ljava/lang/Object;)Ldef/bbn;

    move-result-object p1

    check-cast p1, Ldef/bbh;

    const-wide v0, 0x7fffffffffffffffL

    .line 120
    invoke-virtual {p1, v0, v1}, Ldef/bbh;->cs(J)Ldef/bbl;

    move-result-object p1

    check-cast p1, Ldef/bbh;

    .line 121
    invoke-virtual {p1, v0, v1}, Ldef/bbh;->ct(J)Ldef/bbl;

    move-result-object p1

    check-cast p1, Ldef/bbh;

    const/4 p2, 0x0

    .line 122
    invoke-virtual {p1, p2}, Ldef/bbh;->eq(Z)Ldef/bbn;

    move-result-object p1

    check-cast p1, Ldef/bbh;

    new-instance p2, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$AEKO1NCZ7tXPhzukm29RuNpXAhI;

    invoke-direct {p2, p0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$AEKO1NCZ7tXPhzukm29RuNpXAhI;-><init>(Lcom/mimikko/user/function/feedback/edit/d;)V

    .line 123
    invoke-virtual {p1, p2}, Ldef/bbh;->a(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbj;

    move-result-object p1

    check-cast p1, Ldef/bbh;

    .line 124
    invoke-virtual {p1}, Ldef/bbh;->start()V

    goto :goto_0

    .line 126
    :cond_2
    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/edit/c;->aAi()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 127
    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/d;->a(Lcom/mimikko/user/function/feedback/edit/c;)V

    .line 128
    invoke-virtual {v0, v4}, Lcom/mimikko/user/function/feedback/edit/c;->fp(Z)V

    .line 129
    new-instance p1, Ljava/io/File;

    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/edit/c;->aAk()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p1}, Lcom/mimikko/user/function/feedback/edit/d;->a(Lcom/mimikko/user/function/feedback/edit/c;Ljava/io/File;)V

    .line 130
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/feedback/edit/a$b;->oV(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public q(Ljava/util/List;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;I)Z"
        }
    .end annotation

    .line 137
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/c;

    .line 138
    invoke-direct {p0, p2}, Lcom/mimikko/user/function/feedback/edit/d;->b(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 139
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/c;

    .line 140
    invoke-direct {p0, p2}, Lcom/mimikko/user/function/feedback/edit/d;->b(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 141
    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/edit/c;->isDelete()Z

    move-result v2

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/feedback/edit/c;->fo(Z)V

    goto :goto_0

    .line 144
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/d;->aAm()V

    return v1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public r(Ljava/util/List;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;I)V"
        }
    .end annotation

    .line 152
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/function/feedback/edit/c;

    .line 153
    invoke-direct {p0, p2}, Lcom/mimikko/user/function/feedback/edit/d;->b(Lcom/mimikko/user/function/feedback/edit/c;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 154
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object v0

    .line 155
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqb()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimikko/user/function/feedback/edit/d;->eT(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 156
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqb()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 157
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAk()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/feedback/edit/d;->eT(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 158
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAk()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 161
    :cond_0
    invoke-interface {p1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 162
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cDV:Ljava/util/ArrayList;

    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 163
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d;->cDV:Ljava/util/ArrayList;

    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 165
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/edit/d;->aAm()V

    :cond_2
    return-void
.end method
