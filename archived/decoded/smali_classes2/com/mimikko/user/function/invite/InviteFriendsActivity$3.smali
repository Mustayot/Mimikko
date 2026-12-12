.class Lcom/mimikko/user/function/invite/InviteFriendsActivity$3;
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
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/user/beans/InviteExchangeItem;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Landroid/content/Context;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$3;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/user/beans/InviteExchangeItem;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 265
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$3;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->b(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Ljava/util/List;)Ljava/util/List;

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 1

    .line 271
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$3;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->e(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Ldef/blo;

    move-result-object p1

    invoke-interface {p1}, Ldef/blo;->aCE()Lio/reactivex/Observable;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$3;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->f(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)Lcom/mimikko/common/network/c;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 259
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$3;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    iget-object v0, v0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$3;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 256
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$3;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
