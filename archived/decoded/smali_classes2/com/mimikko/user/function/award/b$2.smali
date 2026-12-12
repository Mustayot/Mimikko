.class Lcom/mimikko/user/function/award/b$2;
.super Lcom/mimikko/common/network/c;
.source "MyAwardPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/award/b;->kn(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/user/beans/AwardExchangeModel;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dmp:Lcom/mimikko/user/function/award/b;

.field final synthetic dmq:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/award/b;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/mimikko/user/function/award/b$2;->dmp:Lcom/mimikko/user/function/award/b;

    iput-object p3, p0, Lcom/mimikko/user/function/award/b$2;->dmq:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/AwardExchangeModel;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 93
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 94
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/user/beans/AwardExchangeModel;

    iget-object v2, v2, Lcom/mimikko/user/beans/AwardExchangeModel;->id:Ljava/lang/String;

    iget-object v3, p0, Lcom/mimikko/user/function/award/b$2;->dmq:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 95
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/AwardExchangeModel;

    .line 96
    iget-boolean v2, p1, Lcom/mimikko/user/beans/AwardExchangeModel;->success:Z

    if-eqz v2, :cond_0

    .line 97
    iget-object p1, p0, Lcom/mimikko/user/function/award/b$2;->dmp:Lcom/mimikko/user/function/award/b;

    invoke-static {p1}, Lcom/mimikko/user/function/award/b;->e(Lcom/mimikko/user/function/award/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/award/a$a;

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/mimikko/user/function/award/b$2;->dmq:Ljava/lang/String;

    invoke-interface {p1, v0, v2, v1}, Lcom/mimikko/user/function/award/a$a;->a(ZLjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 99
    :cond_0
    iget-object v1, p0, Lcom/mimikko/user/function/award/b$2;->dmp:Lcom/mimikko/user/function/award/b;

    invoke-static {v1}, Lcom/mimikko/user/function/award/b;->f(Lcom/mimikko/user/function/award/b;)Ldef/bij;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/function/award/a$a;

    iget-object v2, p0, Lcom/mimikko/user/function/award/b$2;->dmq:Ljava/lang/String;

    iget-object p1, p1, Lcom/mimikko/user/beans/AwardExchangeModel;->message:Ljava/lang/String;

    invoke-interface {v1, v0, v2, p1}, Lcom/mimikko/user/function/award/a$a;->a(ZLjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 102
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/award/b$2;->dmp:Lcom/mimikko/user/function/award/b;

    invoke-static {p1}, Lcom/mimikko/user/function/award/b;->g(Lcom/mimikko/user/function/award/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/award/a$a;

    invoke-interface {p1, v0, v1, v1}, Lcom/mimikko/user/function/award/a$a;->a(ZLjava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public cE(Z)V
    .locals 2

    .line 109
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    if-nez p1, :cond_0

    .line 111
    iget-object p1, p0, Lcom/mimikko/user/function/award/b$2;->dmp:Lcom/mimikko/user/function/award/b;

    invoke-static {p1}, Lcom/mimikko/user/function/award/b;->h(Lcom/mimikko/user/function/award/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/award/a$a;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1, v1}, Lcom/mimikko/user/function/award/a$a;->a(ZLjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 90
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/award/b$2;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
