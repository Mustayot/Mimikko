.class Lcom/mimikko/user/function/login/b$1;
.super Lcom/mimikko/common/network/c;
.source "LoginPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/login/b;->aAK()V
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
.field final synthetic dqs:Lcom/mimikko/user/function/login/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/login/b;Landroid/content/Context;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic b(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 237
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->f(Lcom/mimikko/user/function/login/b;)Ldef/blo;

    move-result-object p1

    invoke-interface {p1}, Ldef/blo;->aCD()Lio/reactivex/Observable;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    .line 238
    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->j(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/common/network/c;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v1}, Lcom/mimikko/user/function/login/b;->k(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/login/a$a;->agL()Ldef/bnu;

    move-result-object v1

    .line 237
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method public static synthetic lambda$K2ROWTUSJ0n0FKN6w1szgjwUxb8(Lcom/mimikko/user/function/login/b$1;Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/login/b$1;->b(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 3

    const-string v0, "LoginPresenter"

    .line 232
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loginObserver onSuccess: userEntity="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    iget-object v0, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->d(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bmd;->ht(Landroid/content/Context;)V

    .line 236
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bma;->h(Lcom/mimikko/user/beans/models/UserEntity;)Lio/reactivex/Single;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/login/-$$Lambda$b$1$K2ROWTUSJ0n0FKN6w1szgjwUxb8;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/login/-$$Lambda$b$1$K2ROWTUSJ0n0FKN6w1szgjwUxb8;-><init>(Lcom/mimikko/user/function/login/b$1;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Single;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 240
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->e(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/user/beans/OAuthPayload;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 241
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->f(Lcom/mimikko/user/function/login/b;)Ldef/blo;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->e(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/user/beans/OAuthPayload;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/user/beans/OAuthPayload;->getAuthType()Lcom/mimikko/user/enums/AuthType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/user/enums/AuthType;->getTypeName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    .line 242
    invoke-static {v1}, Lcom/mimikko/user/function/login/b;->e(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/user/beans/OAuthPayload;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/user/beans/OAuthPayload;->getOpenId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v2}, Lcom/mimikko/user/function/login/b;->e(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/user/beans/OAuthPayload;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/user/beans/OAuthPayload;->getAccessToken()Ljava/lang/String;

    move-result-object v2

    .line 241
    invoke-interface {p1, v0, v1, v2}, Ldef/blo;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    .line 243
    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->g(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/common/network/c;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v1}, Lcom/mimikko/user/function/login/b;->h(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {v1}, Lcom/mimikko/user/function/login/a$a;->agL()Ldef/bnu;

    move-result-object v1

    .line 241
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 0

    if-nez p1, :cond_0

    .line 257
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->i(Lcom/mimikko/user/function/login/b;)V

    :cond_0
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 0

    .line 250
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 224
    iget-object v0, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->a(Lcom/mimikko/user/function/login/b;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/login/b$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 225
    iget-object v0, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->b(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 226
    iget-object v0, p0, Lcom/mimikko/user/function/login/b$1;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->c(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/login/a$a;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/login/a$a;->fv(Z)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 221
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/login/b$1;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
