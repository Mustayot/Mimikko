.class Lcom/mimikko/servant/function/choose/b$1;
.super Lcom/mimikko/common/network/c;
.source "ServantChoosePresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/choose/b;->axv()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/servant/beans/ItemPage<",
        "Lcom/mimikko/servant/beans/ServantItemModel;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dgq:Lcom/mimikko/servant/function/choose/b;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/choose/b;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/mimikko/servant/function/choose/b$1;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/beans/ItemPage;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/servant/beans/ItemPage<",
            "Lcom/mimikko/servant/beans/ServantItemModel;",
            ">;)V"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$1;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {v0}, Lcom/mimikko/servant/function/choose/b;->a(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ItemPage;->getItems()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ItemPage;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "ServantChoosePresenter"

    .line 98
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  requestServantList onSuccess : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ItemPage;->getItems()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$1;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {v0}, Lcom/mimikko/servant/function/choose/b;->b(Lcom/mimikko/servant/function/choose/b;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 100
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$1;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ItemPage;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mimikko/servant/function/choose/b;->a(Lcom/mimikko/servant/function/choose/b;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 101
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$1;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {v0}, Lcom/mimikko/servant/function/choose/b;->b(Lcom/mimikko/servant/function/choose/b;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 102
    iget-object p1, p0, Lcom/mimikko/servant/function/choose/b$1;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/choose/b;->c(Lcom/mimikko/servant/function/choose/b;)V

    return-void

    :cond_1
    :goto_0
    const-string p1, "ServantChoosePresenter"

    const-string v0, "in servantListObserver onSuccess,mView or data or data.getValue is null or empty."

    .line 95
    invoke-static {p1, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public cE(Z)V
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$1;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {v0}, Lcom/mimikko/servant/function/choose/b;->d(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 108
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$1;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {v0}, Lcom/mimikko/servant/function/choose/b;->e(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {v0, p1}, Lcom/mimikko/servant/function/choose/a$a;->fc(Z)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 90
    check-cast p1, Lcom/mimikko/servant/beans/ItemPage;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/choose/b$1;->a(Lcom/mimikko/servant/beans/ItemPage;)V

    return-void
.end method
