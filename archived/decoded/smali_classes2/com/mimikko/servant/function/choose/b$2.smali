.class Lcom/mimikko/servant/function/choose/b$2;
.super Lcom/mimikko/common/network/c;
.source "ServantChoosePresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/choose/b;->d(Lcom/mimikko/servant/beans/ServantItemModel;)V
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
.field final synthetic dgq:Lcom/mimikko/servant/function/choose/b;

.field final synthetic dgr:Lcom/mimikko/servant/beans/ServantItemModel;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/choose/b;Lcom/mimikko/servant/beans/ServantItemModel;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/mimikko/servant/function/choose/b$2;->dgq:Lcom/mimikko/servant/function/choose/b;

    iput-object p2, p0, Lcom/mimikko/servant/function/choose/b$2;->dgr:Lcom/mimikko/servant/beans/ServantItemModel;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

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

    .line 138
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$2;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {v0}, Lcom/mimikko/servant/function/choose/b;->f(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "ServantChoosePresenter"

    .line 142
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  downloadServant onSuccess : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$2;->dgr:Lcom/mimikko/servant/beans/ServantItemModel;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantItemModel;->setResource(Ljava/lang/String;)V

    .line 144
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$2;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget-object v1, p0, Lcom/mimikko/servant/function/choose/b$2;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {v1}, Lcom/mimikko/servant/function/choose/b;->g(Lcom/mimikko/servant/function/choose/b;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/mimikko/servant/function/choose/b;->a(Lcom/mimikko/servant/function/choose/b;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    const-string p1, "ServantChoosePresenter"

    const-string v0, "initServantPackageUrlRequest onSuccess,"

    .line 139
    invoke-static {p1, v0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 149
    iget-object p1, p0, Lcom/mimikko/servant/function/choose/b$2;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/choose/b;->h(Lcom/mimikko/servant/function/choose/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/function/choose/a$a;

    invoke-interface {p1}, Lcom/mimikko/servant/function/choose/a$a;->dismissDialog()V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 134
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/choose/b$2;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
