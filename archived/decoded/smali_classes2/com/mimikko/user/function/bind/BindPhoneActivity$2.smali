.class Lcom/mimikko/user/function/bind/BindPhoneActivity$2;
.super Lcom/mimikko/common/network/c;
.source "BindPhoneActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/bind/BindPhoneActivity;->azE()V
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
.field final synthetic dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/bind/BindPhoneActivity;Landroid/content/Context;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 3

    .line 150
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->d(Lcom/mimikko/user/function/bind/BindPhoneActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;

    move-result-object v0

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 151
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;

    iget-object v1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;

    invoke-virtual {v1}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$q;->bind_phone_success:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->fB(Ljava/lang/String;)V

    .line 152
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getPhonenum()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bma;->lG(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 154
    iget-object p1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->setResult(I)V

    .line 155
    iget-object p1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;

    invoke-virtual {p1}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->finish()V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 167
    iget-object p1, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;

    iget-object p1, p1, Lcom/mimikko/user/function/bind/BindPhoneActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;

    iget-object v0, v0, Lcom/mimikko/user/function/bind/BindPhoneActivity;->dmJ:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    .line 161
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->d(Lcom/mimikko/user/function/bind/BindPhoneActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 162
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->a(Lcom/mimikko/user/function/bind/BindPhoneActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 145
    iget-object v0, p0, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->dmP:Lcom/mimikko/user/function/bind/BindPhoneActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/bind/BindPhoneActivity;->fk(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 141
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/bind/BindPhoneActivity$2;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
