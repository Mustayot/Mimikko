.class Lcom/mimikko/user/function/changebind/b$2;
.super Lcom/mimikko/common/network/c;
.source "ChangeBindPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/changebind/b;->azL()V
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
.field final synthetic dna:Lcom/mimikko/user/function/changebind/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/changebind/b;Landroid/content/Context;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/mimikko/user/function/changebind/b$2;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Void;)V
    .locals 2

    .line 137
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$2;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->p(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 138
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$2;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->r(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    iget-object v0, p0, Lcom/mimikko/user/function/changebind/b$2;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {v0}, Lcom/mimikko/user/function/changebind/b;->q(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/changebind/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->send_verify_code_success:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/changebind/a$b;->fB(Ljava/lang/String;)V

    .line 139
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$2;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->s(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/changebind/a$b;->azI()V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 1

    if-nez p1, :cond_0

    .line 145
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$2;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->t(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 146
    iget-object p1, p0, Lcom/mimikko/user/function/changebind/b$2;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {p1}, Lcom/mimikko/user/function/changebind/b;->u(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/changebind/a$b;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/changebind/a$b;->fl(Z)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 130
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/b$2;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {v0}, Lcom/mimikko/user/function/changebind/b;->m(Lcom/mimikko/user/function/changebind/b;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/changebind/b$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 131
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/b$2;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {v0}, Lcom/mimikko/user/function/changebind/b;->n(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 132
    iget-object v0, p0, Lcom/mimikko/user/function/changebind/b$2;->dna:Lcom/mimikko/user/function/changebind/b;

    invoke-static {v0}, Lcom/mimikko/user/function/changebind/b;->o(Lcom/mimikko/user/function/changebind/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/changebind/a$b;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/changebind/a$b;->fl(Z)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 127
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/changebind/b$2;->a(Ljava/lang/Void;)V

    return-void
.end method
