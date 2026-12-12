.class Lcom/mimikko/user/function/feedback/edit/d$3;
.super Lcom/mimikko/common/network/c;
.source "FeedbackPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/feedback/edit/d;->aAp()V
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
.field final synthetic doU:Lcom/mimikko/user/function/feedback/edit/d;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/feedback/edit/d;Landroid/content/Context;)V
    .locals 0

    .line 487
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d$3;->doU:Lcom/mimikko/user/function/feedback/edit/d;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Void;)V
    .locals 1

    .line 496
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d$3;->doU:Lcom/mimikko/user/function/feedback/edit/d;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mimikko/user/function/feedback/edit/d;->a(Lcom/mimikko/user/function/feedback/edit/d;Z)Z

    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "FeedbackPresenter"

    .line 501
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " request feedback result is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 502
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d$3;->doU:Lcom/mimikko/user/function/feedback/edit/d;

    invoke-static {v0}, Lcom/mimikko/user/function/feedback/edit/d;->d(Lcom/mimikko/user/function/feedback/edit/d;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/feedback/edit/a$b;->fn(Z)V

    .line 503
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d$3;->doU:Lcom/mimikko/user/function/feedback/edit/d;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/edit/d;->e(Lcom/mimikko/user/function/feedback/edit/d;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 504
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d$3;->doU:Lcom/mimikko/user/function/feedback/edit/d;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/edit/d;->f(Lcom/mimikko/user/function/feedback/edit/d;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/feedback/edit/a$b;->axt()V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 491
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d$3;->doU:Lcom/mimikko/user/function/feedback/edit/d;

    invoke-static {v0}, Lcom/mimikko/user/function/feedback/edit/d;->c(Lcom/mimikko/user/function/feedback/edit/d;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/d$3;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 487
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/edit/d$3;->a(Ljava/lang/Void;)V

    return-void
.end method
