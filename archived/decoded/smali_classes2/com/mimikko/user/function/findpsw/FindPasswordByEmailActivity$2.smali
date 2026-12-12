.class Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;
.super Lcom/mimikko/common/network/c;
.source "FindPasswordByEmailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->aAy()V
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
.field final synthetic dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;Landroid/content/Context;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic d(Ljava/lang/Long;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 187
    iget-object p1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    invoke-virtual {p1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->finish()V

    return-void
.end method

.method public static synthetic lambda$ZIqKrIT-44urpNuiLhyKjp9Q12s(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;Ljava/lang/Long;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->d(Ljava/lang/Long;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 2

    .line 178
    iget-object p1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->d(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;

    move-result-object p1

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 179
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->Xq()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 180
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->logout()V

    .line 181
    iget-object p1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    sget v1, Lcom/mimikko/user/b$q;->login_again:I

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->fB(Ljava/lang/String;)V

    goto :goto_0

    .line 183
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    sget v1, Lcom/mimikko/user/b$q;->find_password_success:I

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->fB(Ljava/lang/String;)V

    :goto_0
    const-wide/16 v0, 0x3e8

    .line 185
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v0, v1, p1}, Lio/reactivex/Observable;->timer(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p1

    .line 186
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/findpsw/-$$Lambda$FindPasswordByEmailActivity$2$ZIqKrIT-44urpNuiLhyKjp9Q12s;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/findpsw/-$$Lambda$FindPasswordByEmailActivity$2$ZIqKrIT-44urpNuiLhyKjp9Q12s;-><init>(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;)V

    .line 187
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 199
    iget-object p1, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->c(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    iget-object v0, v0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->dmJ:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    .line 193
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->d(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)Lcom/dd/processbutton/iml/ActionProcessButton;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 194
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 172
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->a(Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 173
    iget-object v0, p0, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->dpt:Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity;->fk(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 169
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/findpsw/FindPasswordByEmailActivity$2;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
