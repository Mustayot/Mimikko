.class Lcom/mimikko/user/function/feedback/replenish/b$1;
.super Lcom/mimikko/common/network/c;
.source "FeedbackRelenishPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/feedback/replenish/b;->aAv()V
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
.field final synthetic dpl:Lcom/mimikko/user/function/feedback/replenish/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/feedback/replenish/b;Landroid/content/Context;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/replenish/b$1;->dpl:Lcom/mimikko/user/function/feedback/replenish/b;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Void;)V
    .locals 3

    const-string v0, "FeedbackRelenishPresenter"

    .line 36
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " initFeedbackRelenishObserver onSuccess is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "FeedbackRelenishPresenter"

    .line 41
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " initFeedbackRelenishObserver onEnd is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/replenish/b$1;->dpl:Lcom/mimikko/user/function/feedback/replenish/b;

    invoke-static {v0}, Lcom/mimikko/user/function/feedback/replenish/b;->a(Lcom/mimikko/user/function/feedback/replenish/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/feedback/edit/a$b;->fn(Z)V

    .line 43
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/replenish/b$1;->dpl:Lcom/mimikko/user/function/feedback/replenish/b;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/replenish/b;->b(Lcom/mimikko/user/function/feedback/replenish/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 44
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/replenish/b$1;->dpl:Lcom/mimikko/user/function/feedback/replenish/b;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/replenish/b;->c(Lcom/mimikko/user/function/feedback/replenish/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/feedback/edit/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/feedback/edit/a$b;->axt()V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 33
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/replenish/b$1;->a(Ljava/lang/Void;)V

    return-void
.end method
