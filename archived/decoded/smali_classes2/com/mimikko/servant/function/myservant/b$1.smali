.class Lcom/mimikko/servant/function/myservant/b$1;
.super Lcom/mimikko/common/network/c;
.source "MyServantPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/myservant/b;->axU()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/servant/beans/RewardInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dhE:Lcom/mimikko/servant/function/myservant/b;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/myservant/b;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/b$1;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/beans/RewardInfo;)V
    .locals 3

    const-string v0, "MyServantPresenter"

    .line 171
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " exchangeEnergy onSuccess data "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 173
    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/b$1;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {v0, p1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/RewardInfo;)V

    .line 174
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$1;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "MyServantPresenter"

    .line 180
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " exchangeEnergy onEnd success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 168
    check-cast p1, Lcom/mimikko/servant/beans/RewardInfo;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/myservant/b$1;->a(Lcom/mimikko/servant/beans/RewardInfo;)V

    return-void
.end method
