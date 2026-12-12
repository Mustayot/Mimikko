.class Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;
.super Lcom/mimikko/common/network/c;
.source "SignPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acM()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;)V
    .locals 6

    const-string v0, "SignPresenter"

    .line 178
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestSign onSuccess:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->e(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)I

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;Z)V

    .line 181
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->f(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v0, p1, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->a(Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;Z)V

    .line 183
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->getSignTime()J

    move-result-wide v0

    .line 184
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string p1, "SignPresenter"

    .line 185
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " requestSign onSuccess: serverTime="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ", localTime="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    invoke-static {v0, v1, v2, v3}, Ldef/bjw;->w(JJ)Z

    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "SignPresenter"

    .line 191
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestSign onEnd:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 193
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->g(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->cR(Z)V

    .line 195
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->i(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->h(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)I

    move-result v0

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->kb(I)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 173
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->d(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->cR(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 170
    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;->a(Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;)V

    return-void
.end method
