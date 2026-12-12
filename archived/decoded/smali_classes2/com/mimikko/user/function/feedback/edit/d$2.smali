.class Lcom/mimikko/user/function/feedback/edit/d$2;
.super Lcom/mimikko/common/network/c;
.source "FeedbackPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/feedback/edit/d;->a(Lcom/mimikko/user/function/feedback/edit/c;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic doU:Lcom/mimikko/user/function/feedback/edit/d;

.field final synthetic doV:Lcom/mimikko/user/function/feedback/edit/c;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/feedback/edit/d;Landroid/content/Context;Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 0

    .line 365
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d$2;->doU:Lcom/mimikko/user/function/feedback/edit/d;

    iput-object p3, p0, Lcom/mimikko/user/function/feedback/edit/d$2;->doV:Lcom/mimikko/user/function/feedback/edit/c;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "FeedbackPresenter"

    .line 374
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "uploadFile success url = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d$2;->doV:Lcom/mimikko/user/function/feedback/edit/c;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/feedback/edit/c;->fo(Z)V

    .line 376
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d$2;->doV:Lcom/mimikko/user/function/feedback/edit/c;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/feedback/edit/c;->kG(Ljava/lang/String;)V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "FeedbackPresenter"

    .line 381
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " uploadFile onEnd = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d$2;->doU:Lcom/mimikko/user/function/feedback/edit/d;

    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/d$2;->doV:Lcom/mimikko/user/function/feedback/edit/c;

    invoke-static {v0, v1}, Lcom/mimikko/user/function/feedback/edit/d;->a(Lcom/mimikko/user/function/feedback/edit/d;Lcom/mimikko/user/function/feedback/edit/c;)V

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 384
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d$2;->doV:Lcom/mimikko/user/function/feedback/edit/c;

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/feedback/edit/c;->fq(Z)V

    goto :goto_0

    .line 386
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d$2;->doV:Lcom/mimikko/user/function/feedback/edit/c;

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/feedback/edit/c;->fr(Z)V

    .line 388
    :goto_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/edit/d$2;->doU:Lcom/mimikko/user/function/feedback/edit/d;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/edit/d;->b(Lcom/mimikko/user/function/feedback/edit/d;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 369
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/d$2;->doU:Lcom/mimikko/user/function/feedback/edit/d;

    invoke-static {v0}, Lcom/mimikko/user/function/feedback/edit/d;->a(Lcom/mimikko/user/function/feedback/edit/d;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/edit/d$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 365
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/edit/d$2;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
