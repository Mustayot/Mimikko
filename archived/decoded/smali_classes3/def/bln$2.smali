.class Ldef/bln$2;
.super Lcom/mimikko/common/network/c;
.source "RegisterByPhoneFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bln;->aBC()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/user/beans/models/UserEntity;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dsA:Ldef/bln;


# direct methods
.method constructor <init>(Ldef/bln;Landroid/content/Context;)V
    .locals 0

    .line 130
    iput-object p1, p0, Ldef/bln$2;->dsA:Ldef/bln;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 2

    .line 139
    iget-object p1, p0, Ldef/bln$2;->dsA:Ldef/bln;

    iget-object v0, p0, Ldef/bln$2;->dsA:Ldef/bln;

    invoke-virtual {v0}, Ldef/bln;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->register_success:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/bln;->fB(Ljava/lang/String;)V

    .line 140
    iget-object p1, p0, Ldef/bln$2;->dsA:Ldef/bln;

    invoke-virtual {p1}, Ldef/bln;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 150
    iget-object p1, p0, Ldef/bln$2;->dsA:Ldef/bln;

    invoke-static {p1}, Ldef/bln;->b(Ldef/bln;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Ldef/bln$2;->dsA:Ldef/bln;

    iget-object v0, v0, Ldef/bln;->dmJ:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 0

    .line 145
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 133
    iget-object v0, p0, Ldef/bln$2;->dsA:Ldef/bln;

    invoke-static {v0}, Ldef/bln;->a(Ldef/bln;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Ldef/bln$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 134
    iget-object v0, p0, Ldef/bln$2;->dsA:Ldef/bln;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/bln;->fk(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 130
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Ldef/bln$2;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
