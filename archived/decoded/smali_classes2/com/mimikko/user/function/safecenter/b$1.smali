.class Lcom/mimikko/user/function/safecenter/b$1;
.super Lcom/mimikko/common/network/c;
.source "SecurityCenterPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/safecenter/b;->aAL()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/user/beans/models/UserEntity;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dtc:Lcom/mimikko/user/function/safecenter/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/safecenter/b;Landroid/content/Context;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mimikko/user/function/safecenter/b$1;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic d(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 98
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b$1;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/safecenter/b;->c(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method

.method private static synthetic e(Lcom/mimikko/user/beans/models/UserEntity;)Lio/reactivex/ObservableSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 94
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/bma;->g(Lcom/mimikko/user/beans/models/UserEntity;)Lio/reactivex/Single;

    move-result-object p0

    invoke-virtual {p0}, Lio/reactivex/Single;->toObservable()Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$QgoPYPMPZnU7JZTpx1d4DHLIim0(Lcom/mimikko/user/beans/models/UserEntity;)Lio/reactivex/ObservableSource;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/safecenter/b$1;->e(Lcom/mimikko/user/beans/models/UserEntity;)Lio/reactivex/ObservableSource;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$xvLaBp4qlxLn4aM-Nqf62V9XcqA(Lcom/mimikko/user/function/safecenter/b$1;Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/safecenter/b$1;->d(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 3

    .line 88
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b$1;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-static {v0}, Lcom/mimikko/user/function/safecenter/b;->b(Lcom/mimikko/user/function/safecenter/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/safecenter/a$b;

    iget-object v1, p0, Lcom/mimikko/user/function/safecenter/b$1;->dtc:Lcom/mimikko/user/function/safecenter/b;

    sget v2, Lcom/mimikko/user/b$q;->bind_success:I

    invoke-static {v1, v2}, Lcom/mimikko/user/function/safecenter/b;->a(Lcom/mimikko/user/function/safecenter/b;I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/safecenter/a$b;->fB(Ljava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b$1;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-static {v0}, Lcom/mimikko/user/function/safecenter/b;->c(Lcom/mimikko/user/function/safecenter/b;)Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getQqOpenid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setQqOpenid(Ljava/lang/String;)V

    .line 91
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b$1;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-static {v0}, Lcom/mimikko/user/function/safecenter/b;->c(Lcom/mimikko/user/function/safecenter/b;)Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getWxOpenid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setWxOpenid(Ljava/lang/String;)V

    .line 93
    iget-object p1, p0, Lcom/mimikko/user/function/safecenter/b$1;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-static {p1}, Lcom/mimikko/user/function/safecenter/b;->c(Lcom/mimikko/user/function/safecenter/b;)Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$QgoPYPMPZnU7JZTpx1d4DHLIim0;->INSTANCE:Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$QgoPYPMPZnU7JZTpx1d4DHLIim0;

    .line 94
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1f4

    .line 95
    invoke-virtual {p1, v1, v2, v0}, Lio/reactivex/Observable;->delay(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p1

    .line 96
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 97
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$xvLaBp4qlxLn4aM-Nqf62V9XcqA;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$xvLaBp4qlxLn4aM-Nqf62V9XcqA;-><init>(Lcom/mimikko/user/function/safecenter/b$1;)V

    sget-object v1, Lcom/mimikko/user/function/safecenter/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Lcom/mimikko/user/function/safecenter/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 98
    invoke-virtual {p1, v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public cE(Z)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b$1;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-static {v0}, Lcom/mimikko/user/function/safecenter/b;->a(Lcom/mimikko/user/function/safecenter/b;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/safecenter/b$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 80
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/safecenter/b$1;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
