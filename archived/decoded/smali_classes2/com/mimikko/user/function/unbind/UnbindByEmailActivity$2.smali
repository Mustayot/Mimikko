.class Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;
.super Lcom/mimikko/common/network/c;
.source "UnbindByEmailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->aCk()V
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
.field final synthetic dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;Landroid/content/Context;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 3

    .line 194
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->e(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;

    move-result-object v0

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 195
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    iget-object v1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-virtual {v1}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->f(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Lcom/mimikko/user/beans/UnbindUIInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/user/beans/UnbindUIInfo;->getSuccessToastRes()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->fB(Ljava/lang/String;)V

    .line 196
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->a(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;Lcom/mimikko/user/beans/models/UserEntity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 198
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->setResult(I)V

    .line 199
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-virtual {p1}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->finish()V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 211
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    iget-object p1, p1, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->d(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->e(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 206
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->a(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 189
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->fk(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 185
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$2;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
