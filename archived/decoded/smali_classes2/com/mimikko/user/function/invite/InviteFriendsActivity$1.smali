.class Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;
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
        "Lcom/mimikko/user/beans/InviteExchangeResponse;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Landroid/content/Context;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/user/beans/InviteExchangeItem;Ljava/lang/String;)Z
    .locals 0

    .line 215
    invoke-virtual {p0}, Lcom/mimikko/user/beans/InviteExchangeItem;->getUserInvitationExchangeId()Ljava/lang/String;

    move-result-object p0

    .line 214
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private synthetic b(Lcom/mimikko/user/beans/InviteExchangeItem;)Z
    .locals 4

    .line 214
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->c(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$1$IPgJr3pUrU2GNr1-14ol5bXmBU8;

    invoke-direct {v1, p1}, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$1$IPgJr3pUrU2GNr1-14ol5bXmBU8;-><init>(Lcom/mimikko/user/beans/InviteExchangeItem;)V

    invoke-virtual {v0, v1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    .line 215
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

.method public static synthetic lambda$IPgJr3pUrU2GNr1-14ol5bXmBU8(Lcom/mimikko/user/beans/InviteExchangeItem;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->a(Lcom/mimikko/user/beans/InviteExchangeItem;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$ej2t7TddygX9ilUb2Ns9h-3Djf4(Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;Lcom/mimikko/user/beans/InviteExchangeItem;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->b(Lcom/mimikko/user/beans/InviteExchangeItem;)Z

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
            "Lcom/mimikko/user/beans/InviteExchangeResponse;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_6

    .line 187
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 188
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/InviteExchangeResponse;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/InviteExchangeResponse;->getUserInvitationExchange()Lcom/mimikko/user/beans/UserInvitationExchange;

    move-result-object v0

    .line 189
    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserInvitationExchange;->getInvitationExchangeItems()Ljava/util/List;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->a(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Ljava/util/List;)Ljava/util/List;

    .line 190
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->a(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    .line 192
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/InviteExchangeResponse;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/InviteExchangeResponse;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 193
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->b(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object p1

    .line 195
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/user/beans/InviteExchangeItem;

    const/4 v3, 0x0

    .line 197
    invoke-virtual {v2, v3}, Lcom/mimikko/user/beans/InviteExchangeItem;->setHasExchange(Z)V

    goto :goto_0

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->c(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 200
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/user/beans/InviteExchangeItem;

    .line 201
    invoke-virtual {v4}, Lcom/mimikko/user/beans/InviteExchangeItem;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 203
    invoke-virtual {v4, v1}, Lcom/mimikko/user/beans/InviteExchangeItem;->setHasExchange(Z)V

    goto :goto_1

    .line 211
    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 212
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->c(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 213
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->b(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$1$ej2t7TddygX9ilUb2Ns9h-3Djf4;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$1$ej2t7TddygX9ilUb2Ns9h-3Djf4;-><init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;)V

    invoke-virtual {p1, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    .line 216
    invoke-virtual {p1}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object p1

    .line 219
    :cond_4
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->b(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ljava/util/List;

    move-result-object v0

    .line 220
    invoke-interface {v0, p1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 221
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/user/beans/InviteExchangeItem;

    .line 222
    invoke-virtual {v3, v1}, Lcom/mimikko/user/beans/InviteExchangeItem;->setHasExchange(Z)V

    goto :goto_2

    .line 224
    :cond_5
    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->d(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Lcom/mimikko/user/adapter/ExchangeInviteAdapter;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->setNewData(Ljava/util/List;)V

    .line 225
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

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

    .line 182
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    iget-object v0, v0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 179
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$1;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
