.class Lcom/mimikko/user/function/changebind/b$1;
.super Lcom/mimikko/common/network/c;
.source "ChangeBindPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/changebind/b;->azK()V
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
.field final synthetic dna:Lcom/mimikko/user/function/changebind/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/changebind/b;Landroid/content/Context;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    iget-object v1, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {v1}, Lcom/mimikko/user/function/changebind/b;->d(Lcom/mimikko/user/function/changebind/b;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/mimikko/user/function/changebind/b;->a(Lcom/mimikko/user/function/changebind/b;Ljava/lang/String;Lcom/mimikko/user/beans/models/UserEntity;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 104
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->e(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 105
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->g(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    iget-object v0, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {v0}, Lcom/mimikko/user/function/changebind/b;->f(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/changebind/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_change_bind_success:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/changebind/a$b;->fB(Ljava/lang/String;)V

    .line 107
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->h(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/changebind/a$b;->azJ()V

    goto :goto_0

    .line 109
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->i(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 110
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->j(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/changebind/a$b;->fm(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public cE(Z)V
    .locals 1

    if-nez p1, :cond_0

    .line 117
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->k(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 118
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->l(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/changebind/a$b;->fm(Z)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {v0}, Lcom/mimikko/user/function/changebind/b;->a(Lcom/mimikko/user/function/changebind/b;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/changebind/b$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 95
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {v0}, Lcom/mimikko/user/function/changebind/b;->b(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/b$1;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {v0}, Lcom/mimikko/user/function/changebind/b;->c(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/changebind/a$b;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/changebind/a$b;->fm(Z)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 90
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/changebind/b$1;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
