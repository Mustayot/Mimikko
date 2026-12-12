.class Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;
.super Lcom/mimikko/common/network/c;
.source "FindPasswordByEmailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->azC()V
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
.field final synthetic dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;Landroid/content/Context;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Void;)V
    .locals 2

    .line 153
    iget-object p1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    invoke-virtual {v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->send_verify_code_success:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->fB(Ljava/lang/String;)V

    .line 154
    iget-object p1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->b(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    if-nez p1, :cond_0

    .line 160
    iget-object p1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->c(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    iget-object v0, v0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmJ:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->a(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 148
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->fl(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 144
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$1;->a(Ljava/lang/Void;)V

    return-void
.end method
