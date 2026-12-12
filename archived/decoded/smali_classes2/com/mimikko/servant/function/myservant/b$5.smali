.class Lcom/mimikko/servant/function/myservant/b$5;
.super Lcom/mimikko/common/network/c;
.source "MyServantPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/myservant/b;->ayl()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/servant/beans/ServantProduct;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dhE:Lcom/mimikko/servant/function/myservant/b;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/myservant/b;)V
    .locals 0

    .line 759
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/b$5;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/servant/beans/ServantProduct;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 770
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$5;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/mimikko/servant/utils/g;->by(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;Ljava/util/List;)V

    .line 771
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$5;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/servant/utils/g;->bz(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mimikko/servant/function/myservant/b;->b(Lcom/mimikko/servant/function/myservant/b;Ljava/util/List;)V

    .line 772
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$5;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/myservant/b;->l(Lcom/mimikko/servant/function/myservant/b;)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 778
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    const-string v0, "MyServantPresenter"

    .line 779
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestUserOwnCommodity onEnd success="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 780
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$5;->dhE:Lcom/mimikko/servant/function/myservant/b;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;Z)Z

    if-nez p1, :cond_0

    .line 782
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$5;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/myservant/b;->m(Lcom/mimikko/servant/function/myservant/b;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 783
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$5;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/myservant/b;->n(Lcom/mimikko/servant/function/myservant/b;)V

    .line 784
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$5;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/myservant/b;->l(Lcom/mimikko/servant/function/myservant/b;)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 763
    invoke-super {p0}, Lcom/mimikko/common/network/c;->onStart()V

    .line 764
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$5;->dhE:Lcom/mimikko/servant/function/myservant/b;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;Z)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 759
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/myservant/b$5;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
