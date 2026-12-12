.class Lcom/mimikko/user/function/userinfo/b$1;
.super Lcom/mimikko/common/network/c;
.source "UserInfoPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/userinfo/b;->aAM()V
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

    .line 184
    iput-object p1, p0, Lcom/mimikko/user/function/userinfo/b$1;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;)V"
        }
    .end annotation

    .line 192
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b$1;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {v0}, Lcom/mimikko/user/function/userinfo/b;->b(Lcom/mimikko/user/function/userinfo/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/userinfo/a$a;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/userinfo/a$a;->fB(Z)V

    .line 196
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/UserInformation;

    .line 197
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 198
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b$1;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {v0}, Lcom/mimikko/user/function/userinfo/b;->c(Lcom/mimikko/user/function/userinfo/b;)Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserInformation;->getUIName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/beans/UserInformation;->setUIName(Ljava/lang/String;)V

    .line 199
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b$1;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {v0}, Lcom/mimikko/user/function/userinfo/b;->c(Lcom/mimikko/user/function/userinfo/b;)Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserInformation;->getBirthday()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/beans/UserInformation;->setBirthday(Ljava/lang/String;)V

    .line 200
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b$1;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {v0}, Lcom/mimikko/user/function/userinfo/b;->c(Lcom/mimikko/user/function/userinfo/b;)Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserInformation;->getIdentity()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/beans/UserInformation;->setIdentity(I)V

    .line 201
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b$1;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {v0, v1}, Lcom/mimikko/user/function/userinfo/b;->a(Lcom/mimikko/user/function/userinfo/b;Z)Z

    .line 203
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b$1;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/userinfo/b;->a(Lcom/mimikko/user/function/userinfo/b;Lcom/mimikko/user/beans/UserInformation;)Lcom/mimikko/user/beans/UserInformation;

    const-string p1, "UserInfoPresenter"

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " initGetUserInfoObserver mUserInformation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/function/userinfo/b$1;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {v1}, Lcom/mimikko/user/function/userinfo/b;->c(Lcom/mimikko/user/function/userinfo/b;)Lcom/mimikko/user/beans/UserInformation;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    iget-object p1, p0, Lcom/mimikko/user/function/userinfo/b$1;->duH:Lcom/mimikko/user/function/userinfo/b;

    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b$1;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {v0}, Lcom/mimikko/user/function/userinfo/b;->c(Lcom/mimikko/user/function/userinfo/b;)Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mimikko/user/function/userinfo/b;->b(Lcom/mimikko/user/function/userinfo/b;Lcom/mimikko/user/beans/UserInformation;)V

    return-void
.end method

.method public cE(Z)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/mimikko/user/function/userinfo/b$1;->duH:Lcom/mimikko/user/function/userinfo/b;

    invoke-static {v0}, Lcom/mimikko/user/function/userinfo/b;->a(Lcom/mimikko/user/function/userinfo/b;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/userinfo/b$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 184
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/userinfo/b$1;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
