.class Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;
.super Lcom/mimikko/common/network/c;
.source "ChangePasswordActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->azN()V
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
.field final synthetic dnj:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;Landroid/content/Context;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->dnj:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic b(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 122
    iget-object p1, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->dnj:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    invoke-virtual {p1}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->finish()V

    return-void
.end method

.method public static synthetic lambda$NagfhhZgaVq1kXG49IyrWZDwt3c(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->b(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 3

    .line 118
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->dnj:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    iget-object v0, v0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 119
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->dnj:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    iget-object v1, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->dnj:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    sget v2, Lcom/mimikko/user/b$q;->change_password_success:I

    invoke-virtual {v1, v2}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->fB(Ljava/lang/String;)V

    .line 120
    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3e8

    .line 121
    invoke-virtual {p1, v1, v2, v0}, Lio/reactivex/Observable;->delay(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$1$NagfhhZgaVq1kXG49IyrWZDwt3c;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/changepsw/-$$Lambda$ChangePasswordActivity$1$NagfhhZgaVq1kXG49IyrWZDwt3c;-><init>(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;)V

    sget-object v1, Lcom/mimikko/user/function/changepsw/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Lcom/mimikko/user/function/changepsw/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 122
    invoke-virtual {p1, v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 133
    iget-object p1, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->dnj:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    iget-object p1, p1, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->dnj:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    iget-object v0, v0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmJ:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->dnj:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    iget-object v0, v0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->dmD:Lcom/dd/processbutton/iml/ActionProcessButton;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/dd/processbutton/iml/ActionProcessButton;->setProgress(I)V

    .line 128
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->dnj:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->a(Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 113
    iget-object v0, p0, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->dnj:Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity;->fk(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 109
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/changepsw/ChangePasswordActivity$1;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
