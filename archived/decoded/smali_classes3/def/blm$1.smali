.class Ldef/blm$1;
.super Lcom/mimikko/common/network/c;
.source "RegisterByEmailFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/blm;->aBB()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dsx:Ldef/blm;


# direct methods
.method constructor <init>(Ldef/blm;Landroid/content/Context;)V
    .locals 0

    .line 107
    iput-object p1, p0, Ldef/blm$1;->dsx:Ldef/blm;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Void;)V
    .locals 2

    .line 116
    iget-object p1, p0, Ldef/blm$1;->dsx:Ldef/blm;

    iget-object v0, p0, Ldef/blm$1;->dsx:Ldef/blm;

    invoke-virtual {v0}, Ldef/blm;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->send_verify_code_success:I

    invoke-static {v0, v1}, Ldef/bhl;->J(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/blm;->fB(Ljava/lang/String;)V

    .line 117
    iget-object p1, p0, Ldef/blm$1;->dsx:Ldef/blm;

    invoke-virtual {p1}, Ldef/blm;->azI()V

    return-void
.end method

.method public cE(Z)V
    .locals 1

    if-nez p1, :cond_0

    .line 123
    iget-object p1, p0, Ldef/blm$1;->dsx:Ldef/blm;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ldef/blm;->fl(Z)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 110
    iget-object v0, p0, Ldef/blm$1;->dsx:Ldef/blm;

    invoke-static {v0}, Ldef/blm;->a(Ldef/blm;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Ldef/blm$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 111
    iget-object v0, p0, Ldef/blm$1;->dsx:Ldef/blm;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/blm;->fl(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 107
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ldef/blm$1;->a(Ljava/lang/Void;)V

    return-void
.end method
