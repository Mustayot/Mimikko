.class Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;
.super Lcom/mimikko/common/network/c;
.source "UnbindByEmailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->azC()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;Landroid/content/Context;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Void;)V
    .locals 2

    .line 169
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-virtual {v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->send_verify_code_success:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->fB(Ljava/lang/String;)V

    .line 170
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->c(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    if-nez p1, :cond_0

    .line 176
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    iget-object p1, p1, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->d(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 163
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->a(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 164
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;->dud:Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;->b(Lcom/mimikko/user/function/unbind/UnbindByEmailActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 160
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/unbind/UnbindByEmailActivity$1;->a(Ljava/lang/Void;)V

    return-void
.end method
