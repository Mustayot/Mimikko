.class Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;
.super Lcom/mimikko/common/network/c;
.source "ReplenishSignPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->acn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Landroid/content/Context;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 134
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 135
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 137
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    const/4 v2, 0x7

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;

    invoke-static {v1, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;)Ljava/lang/String;

    move-result-object p1

    .line 138
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->d(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/bij;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->c(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)I

    move-result v2

    invoke-interface {v1, v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->setReplenishCardCount(I)V

    .line 139
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->e(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/bij;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    invoke-interface {v1, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->fr(Ljava/lang/String;)V

    .line 140
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->f(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->ah(Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 146
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->g(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 147
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->h(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->aci()V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 126
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
