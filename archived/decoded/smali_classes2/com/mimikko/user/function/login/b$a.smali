.class Lcom/mimikko/user/function/login/b$a;
.super Lcom/mimikko/common/network/c;
.source "LoginPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/login/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/user/beans/models/UserEntity;",
        ">;"
    }
.end annotation


# instance fields
.field private dpO:Lcom/mimikko/user/beans/OAuthPayload;

.field final synthetic dqs:Lcom/mimikko/user/function/login/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/login/b;Landroid/content/Context;)V
    .locals 0

    .line 381
    iput-object p1, p0, Lcom/mimikko/user/function/login/b$a;->dqs:Lcom/mimikko/user/function/login/b;

    .line 382
    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic b(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 403
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$a;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->f(Lcom/mimikko/user/function/login/b;)Ldef/blo;

    move-result-object p1

    invoke-interface {p1}, Ldef/blo;->aCD()Lio/reactivex/Observable;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/login/b$a;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->j(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/common/network/c;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method public static synthetic lambda$jlC3F62TAHSWvoCQCrks0trwz0s(Lcom/mimikko/user/function/login/b$a;Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/b$a;->b(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/network/ErrorCode$Error;)V
    .locals 1

    .line 408
    sget-object v0, Lcom/mimikko/common/network/ErrorCode$Error;->NO_USER:Lcom/mimikko/common/network/ErrorCode$Error;

    if-ne p1, v0, :cond_1

    .line 409
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$a;->dpO:Lcom/mimikko/user/beans/OAuthPayload;

    if-nez p1, :cond_0

    return-void

    .line 413
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$a;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->x(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 414
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$a;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->y(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/login/a$a;

    iget-object v0, p0, Lcom/mimikko/user/function/login/b$a;->dpO:Lcom/mimikko/user/beans/OAuthPayload;

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/login/a$a;->a(Lcom/mimikko/user/beans/OAuthPayload;)V

    :cond_1
    return-void
.end method

.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    const-string v0, "LoginPresenter"

    .line 401
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " OAuthObserver onSuccess userEntity = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bma;->h(Lcom/mimikko/user/beans/models/UserEntity;)Lio/reactivex/Single;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/login/-$$Lambda$b$a$jlC3F62TAHSWvoCQCrks0trwz0s;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/login/-$$Lambda$b$a$jlC3F62TAHSWvoCQCrks0trwz0s;-><init>(Lcom/mimikko/user/function/login/b$a;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Single;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public aAO()Lcom/mimikko/user/beans/OAuthPayload;
    .locals 1

    .line 386
    iget-object v0, p0, Lcom/mimikko/user/function/login/b$a;->dpO:Lcom/mimikko/user/beans/OAuthPayload;

    return-object v0
.end method

.method public c(Lcom/mimikko/user/beans/OAuthPayload;)V
    .locals 0

    .line 390
    iput-object p1, p0, Lcom/mimikko/user/function/login/b$a;->dpO:Lcom/mimikko/user/beans/OAuthPayload;

    return-void
.end method

.method public cE(Z)V
    .locals 0

    if-nez p1, :cond_0

    .line 428
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$a;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->i(Lcom/mimikko/user/function/login/b;)V

    :cond_0
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 0

    .line 422
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 395
    iget-object v0, p0, Lcom/mimikko/user/function/login/b$a;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->w(Lcom/mimikko/user/function/login/b;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/login/b$a;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 377
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/login/b$a;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
