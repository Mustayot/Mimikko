.class Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$1;
.super Lcom/mimikko/common/network/c;
.source "ReplenishSignPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->acm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Landroid/content/Context;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$1;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 109
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$1;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;->getValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;I)I

    .line 111
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$1;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$1;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->b(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/awc;

    move-result-object v0

    invoke-interface {v0}, Ldef/awc;->acU()Lio/reactivex/Observable;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Lio/reactivex/Observable;)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 103
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$1;->bWJ:Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 100
    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$1;->a(Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;)V

    return-void
.end method
