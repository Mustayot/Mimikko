.class Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;
.super Lcom/mimikko/common/network/c;
.source "UnbindByPhoneActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->azC()V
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
.field final synthetic due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;Landroid/content/Context;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Void;)V
    .locals 2

    .line 168
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-virtual {v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->send_verify_code_success:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->fB(Ljava/lang/String;)V

    .line 169
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->c(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    if-nez p1, :cond_0

    .line 175
    iget-object p1, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    iget-object p1, p1, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->d(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->a(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 163
    iget-object v0, p0, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;->due:Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;->b(Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 159
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/unbind/UnbindByPhoneActivity$1;->a(Ljava/lang/Void;)V

    return-void
.end method
