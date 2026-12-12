.class Lcom/mimikko/user/function/userinfo/b$2;
.super Lcom/mimikko/common/network/c;
.source "UserInfoPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/userinfo/b;->aCw()V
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
.field final synthetic duH:Lcom/mimikko/user/function/userinfo/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/userinfo/b;Landroid/content/Context;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/mimikko/user/function/userinfo/b$2;->duH:Lcom/mimikko/user/function/userinfo/b;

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

    const-string v0, "UserInfoPresenter"

    .line 226
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " initUpdateUserInfoObserver data = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/UserInformation;

    invoke-virtual {v0, p1}, Ldef/bma;->f(Lcom/mimikko/user/beans/UserInformation;)V

    .line 228
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b$2;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {p1}, Lcom/mimikko/user/function/userinfo/b;->e(Lcom/mimikko/user/function/userinfo/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {p1}, Lcom/mimikko/user/function/userinfo/a$a;->onFinish()V

    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 233
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b$2;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {p1}, Lcom/mimikko/user/function/userinfo/b;->f(Lcom/mimikko/user/function/userinfo/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 234
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b$2;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {p1}, Lcom/mimikko/user/function/userinfo/b;->g(Lcom/mimikko/user/function/userinfo/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/userinfo/a$a;

    invoke-interface {p1}, Lcom/mimikko/user/function/userinfo/a$a;->aCo()V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b$2;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {v0}, Lcom/mimikko/user/function/userinfo/b;->d(Lcom/mimikko/user/function/userinfo/b;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/userinfo/b$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 218
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/userinfo/b$2;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
