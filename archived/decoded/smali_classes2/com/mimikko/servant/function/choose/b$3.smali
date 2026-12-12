.class Lcom/mimikko/servant/function/choose/b$3;
.super Lcom/mimikko/common/network/c;
.source "ServantChoosePresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/choose/b;->jj(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/servant/beans/ServantItemModel;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dgq:Lcom/mimikko/servant/function/choose/b;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/choose/b;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lcom/mimikko/servant/function/choose/b$3;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/servant/beans/ServantItemModel;",
            ">;)V"
        }
    .end annotation

    .line 253
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$3;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {v0}, Lcom/mimikko/servant/function/choose/b;->i(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$3;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/beans/ServantItemModel;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mimikko/servant/function/choose/b;->a(Lcom/mimikko/servant/function/choose/b;Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantItemModel;

    move-result-object p1

    .line 260
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$3;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {v0, p1}, Lcom/mimikko/servant/function/choose/b;->a(Lcom/mimikko/servant/function/choose/b;Lcom/mimikko/servant/beans/ServantItemModel;)V

    return-void

    :cond_1
    :goto_0
    const-string p1, "ServantChoosePresenter"

    const-string v0, "in servantListObserver onSuccess,mView or data or data.getValue  is null or empty."

    .line 254
    invoke-static {p1, v0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    iget-object p1, p0, Lcom/mimikko/servant/function/choose/b$3;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/choose/b;->c(Lcom/mimikko/servant/function/choose/b;)V

    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 265
    iget-object p1, p0, Lcom/mimikko/servant/function/choose/b$3;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/choose/b;->j(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {p1}, Lcom/mimikko/servant/function/choose/a$a;->dismissDialog()V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 250
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/choose/b$3;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
