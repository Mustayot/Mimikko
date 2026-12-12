.class Lcom/mimikko/user/function/login/b$3;
.super Lcom/mimikko/common/network/c;
.source "LoginPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/login/b;->aAM()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/user/beans/UserInformation;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dqs:Lcom/mimikko/user/function/login/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/login/b;Landroid/content/Context;)V
    .locals 0

    .line 298
    iput-object p1, p0, Lcom/mimikko/user/function/login/b$3;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;)V"
        }
    .end annotation

    const-string v0, "LoginPresenter"

    .line 306
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UserInformationOberver onSuccess="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/UserInformation;

    .line 309
    iget-object v1, p0, Lcom/mimikko/user/function/login/b$3;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v1}, Lcom/mimikko/user/function/login/b;->n(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 311
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {v1, p1}, Ldef/bma;->f(Lcom/mimikko/user/beans/UserInformation;)V

    .line 312
    const-class p1, Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-static {p1}, Ldef/bhj;->ac(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz p1, :cond_0

    const-string v1, "LoginPresenter"

    const-string v2, "requestLoginServantData..."

    .line 315
    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->requestLoginServantData()V

    .line 318
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$3;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1, v0}, Lcom/mimikko/user/function/login/b;->a(Lcom/mimikko/user/function/login/b;Lcom/mimikko/user/beans/UserInformation;)V

    :cond_1
    return-void
.end method

.method public cE(Z)V
    .locals 0

    if-nez p1, :cond_0

    .line 325
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$3;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->i(Lcom/mimikko/user/function/login/b;)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 301
    iget-object v0, p0, Lcom/mimikko/user/function/login/b$3;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->m(Lcom/mimikko/user/function/login/b;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/login/b$3;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 298
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/login/b$3;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
