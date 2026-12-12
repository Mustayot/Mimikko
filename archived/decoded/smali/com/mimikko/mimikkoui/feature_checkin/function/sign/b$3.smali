.class Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$3;
.super Lcom/mimikko/common/network/c;
.source "SignPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acN()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/mimikkoui/feature_checkin/beans/ServantSignStatus;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V
    .locals 0

    .line 202
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$3;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/feature_checkin/beans/ServantSignStatus;)V
    .locals 3

    const-string v0, "SignPresenter"

    .line 210
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestSignInStatus onSuccess = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$3;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/ServantSignStatus;->getContinuousSignDays()I

    move-result v1

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;I)I

    .line 212
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/ServantSignStatus;->isSign()Z

    move-result p1

    .line 213
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$3;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;Z)V

    .line 214
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$3;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->k(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->cQ(Z)V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "SignPresenter"

    .line 219
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestSignInStatus onEnd = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$3;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->j(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->cR(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 202
    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/beans/ServantSignStatus;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$3;->a(Lcom/mimikko/mimikkoui/feature_checkin/beans/ServantSignStatus;)V

    return-void
.end method
