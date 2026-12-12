.class Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;
.super Lcom/mimikko/common/network/c;
.source "InviteFriendsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/invite/InviteFriendsActivity;->aAD()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/user/beans/InvitationCode;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Landroid/content/Context;)V
    .locals 0

    .line 338
    iput-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic d(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 362
    iget-object p3, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {p3, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->a(Lcom/mimikko/user/function/invite/InviteFriendsActivity;Ljava/lang/String;)V

    .line 363
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method public static synthetic lambda$IOFXbL2sGUUdBbDSEN5dng7VnTg(Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;->d(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/InvitationCode;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 348
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-virtual {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$l;->dialog_invitation:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 350
    sget v1, Lcom/mimikko/user/b$i;->invitation_code:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 351
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/InvitationCode;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/InvitationCode;->getInvitationCodeId()Ljava/lang/String;

    move-result-object p1

    .line 353
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 355
    iget-object v1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-virtual {v1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 359
    :cond_0
    new-instance v1, Ldef/bfz$a;

    iget-object v2, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-direct {v1, v2}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 360
    invoke-virtual {v1, v0}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->copy:I

    new-instance v2, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$5$IOFXbL2sGUUdBbDSEN5dng7VnTg;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/user/function/invite/-$$Lambda$InviteFriendsActivity$5$IOFXbL2sGUUdBbDSEN5dng7VnTg;-><init>(Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;Ljava/lang/String;)V

    .line 361
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 365
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    .line 366
    invoke-virtual {p1}, Ldef/bfz;->show()V

    .line 367
    iget-object p1, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->i(Lcom/mimikko/user/function/invite/InviteFriendsActivity;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->a(Lcom/mimikko/user/function/invite/InviteFriendsActivity;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 369
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public cE(Z)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 341
    iget-object v0, p0, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;->dpM:Lcom/mimikko/user/function/invite/InviteFriendsActivity;

    iget-object v0, v0, Lcom/mimikko/user/function/invite/InviteFriendsActivity;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 338
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/invite/InviteFriendsActivity$5;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
