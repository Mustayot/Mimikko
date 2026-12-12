.class Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;
.super Lcom/mimikko/common/network/c;
.source "InviteFriendsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/invite/InviteFriendsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/user/beans/UserInvitationExchange;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Landroid/content/Context;)V
    .locals 0

    .line 276
    iput-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/user/beans/InviteExchangeItem;Ljava/lang/String;)Z
    .locals 0

    .line 314
    invoke-virtual {p0}, Lcom/mimikko/user/beans/InviteExchangeItem;->getUserInvitationExchangeId()Ljava/lang/String;

    move-result-object p0

    .line 313
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private synthetic b(Lcom/mimikko/user/beans/InviteExchangeItem;)Z
    .locals 4

    .line 312
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->c(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$4$W2kW6U53jnosGGr0m-AgvPyWOFg;

    invoke-direct {v1, p1}, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$4$W2kW6U53jnosGGr0m-AgvPyWOFg;-><init>(Lcom/mimikko/user/beans/InviteExchangeItem;)V

    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    .line 314
    invoke-virtual {p1}, Ldef/ib;->count()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public static synthetic lambda$W2kW6U53jnosGGr0m-AgvPyWOFg(Lcom/mimikko/user/beans/InviteExchangeItem;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->a(Lcom/mimikko/user/beans/InviteExchangeItem;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$_ShJyDJkiN0xaeTxz46KRaU1xLw(Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;Lcom/mimikko/user/beans/InviteExchangeItem;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->b(Lcom/mimikko/user/beans/InviteExchangeItem;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserInvitationExchange;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_6

    .line 286
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 288
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/beans/UserInvitationExchange;

    invoke-virtual {v1}, Lcom/mimikko/user/beans/UserInvitationExchange;->getInvitationCount()I

    move-result v1

    invoke-static {v0, v1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->b(Lcom/mimikko/user/function/invite/InviteFriendsActivity;I)V

    .line 289
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->h(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->g(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 290
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/UserInvitationExchange;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInvitationExchange;->getInvitationExchangeItems()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->a(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Ljava/util/List;)Ljava/util/List;

    .line 291
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->a(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_3

    .line 294
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->b(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object p1

    .line 296
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/user/beans/InviteExchangeItem;

    const/4 v3, 0x0

    .line 297
    invoke-virtual {v2, v3}, Lcom/mimikko/user/beans/InviteExchangeItem;->setHasExchange(Z)V

    goto :goto_0

    .line 299
    :cond_0
    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->c(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 300
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/user/beans/InviteExchangeItem;

    .line 301
    invoke-virtual {v4}, Lcom/mimikko/user/beans/InviteExchangeItem;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 302
    invoke-virtual {v4, v0}, Lcom/mimikko/user/beans/InviteExchangeItem;->setHasExchange(Z)V

    goto :goto_1

    .line 309
    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 310
    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->c(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 311
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->b(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    new-instance v1, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$4$_ShJyDJkiN0xaeTxz46KRaU1xLw;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$4$_ShJyDJkiN0xaeTxz46KRaU1xLw;-><init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;)V

    invoke-virtual {p1, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    .line 316
    invoke-virtual {p1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p1

    .line 319
    :cond_4
    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->b(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object v1

    .line 320
    invoke-interface {v1, p1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 321
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/user/beans/InviteExchangeItem;

    .line 322
    invoke-virtual {v3, v0}, Lcom/mimikko/user/beans/InviteExchangeItem;->setHasExchange(Z)V

    goto :goto_2

    .line 324
    :cond_5
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->d(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Lcom/mimikko/user/adapter/ExchangeInviteAdapter;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->setNewData(Ljava/util/List;)V

    .line 325
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->d(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Lcom/mimikko/user/adapter/ExchangeInviteAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->addData(Ljava/util/Collection;)V

    :cond_6
    return-void
.end method

.method public cE(Z)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 280
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    iget-object v0, v0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 276
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$4;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
