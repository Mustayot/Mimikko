.class Lcom/mimikko/user/function/invite/InviteFriendsActivity$2;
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
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Landroid/content/Context;)V
    .locals 0

    .line 235
    iput-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$2;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 244
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 245
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$2;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->a(Lcom/mimikko/user/function/invite/InviteFriendsActivity;I)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 239
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$2;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    iget-object v0, v0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 235
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$2;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
