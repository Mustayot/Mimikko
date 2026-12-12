.class Lcom/mimikko/user/function/award/b$1;
.super Lcom/mimikko/common/network/c;
.source "MyAwardPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/award/b;->asy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/user/function/award/d;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dmp:Lcom/mimikko/user/function/award/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/award/b;Landroid/content/Context;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/mimikko/user/function/award/b$1;->dmp:Lcom/mimikko/user/function/award/b;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public c(Lcom/mimikko/user/function/award/d;)V
    .locals 3

    const-string v0, "MyAwardPresenter"

    .line 41
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestRewardLists data = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 43
    iget-object v0, p0, Lcom/mimikko/user/function/award/b$1;->dmp:Lcom/mimikko/user/function/award/b;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/award/b;->a(Lcom/mimikko/user/function/award/b;Lcom/mimikko/user/function/award/d;)Lcom/mimikko/user/function/award/d;

    .line 44
    iget-object v0, p1, Lcom/mimikko/user/function/award/d;->dmx:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 45
    iget-object v0, p0, Lcom/mimikko/user/function/award/b$1;->dmp:Lcom/mimikko/user/function/award/b;

    invoke-static {v0}, Lcom/mimikko/user/function/award/b;->a(Lcom/mimikko/user/function/award/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/award/a$a;

    const/4 v1, 0x1

    iget-object v2, p1, Lcom/mimikko/user/function/award/d;->dmx:Ljava/util/List;

    invoke-interface {v0, v1, v2}, Lcom/mimikko/user/function/award/a$a;->b(ZLjava/util/List;)V

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/award/b$1;->dmp:Lcom/mimikko/user/function/award/b;

    invoke-static {v0}, Lcom/mimikko/user/function/award/b;->b(Lcom/mimikko/user/function/award/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/award/a$a;

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/award/a$a;->a(Lcom/mimikko/user/function/award/d;)V

    goto :goto_0

    .line 49
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/award/b$1;->dmp:Lcom/mimikko/user/function/award/b;

    invoke-static {p1}, Lcom/mimikko/user/function/award/b;->c(Lcom/mimikko/user/function/award/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/award/a$a;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lcom/mimikko/user/function/award/a$a;->b(ZLjava/util/List;)V

    :goto_0
    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "MyAwardPresenter"

    .line 55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestRewardLists success = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 57
    iget-object p1, p0, Lcom/mimikko/user/function/award/b$1;->dmp:Lcom/mimikko/user/function/award/b;

    invoke-static {p1}, Lcom/mimikko/user/function/award/b;->d(Lcom/mimikko/user/function/award/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/award/a$a;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lcom/mimikko/user/function/award/a$a;->b(ZLjava/util/List;)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 38
    check-cast p1, Lcom/mimikko/user/function/award/d;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/award/b$1;->c(Lcom/mimikko/user/function/award/d;)V

    return-void
.end method
