.class Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;
.super Lcom/mimikko/common/network/c;
.source "UnbindByPhoneActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->aCm()V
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
.field final synthetic due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;Landroid/content/Context;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 3

    .line 193
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->e(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;

    move-result-object v0

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 194
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-virtual {v1}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->f(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Lcom/mimikko/user/beans/UnbindUIInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/user/beans/UnbindUIInfo;->getSuccessToastRes()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->fB(Ljava/lang/String;)V

    .line 195
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->f(Lcom/mimikko/user/beans/models/UserEntity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 197
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->setResult(I)V

    .line 198
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-virtual {p1}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->finish()V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 210
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    iget-object p1, p1, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->d(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    .line 204
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->e(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 205
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->a(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 188
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->fk(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 184
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$2;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
