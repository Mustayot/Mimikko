.class Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;
.super Lcom/mimikko/common/network/c;
.source "HelpActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic cbr:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;Landroid/content/Context;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;->cbr:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 68
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;->cbr:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;

    .line 70
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;->cbr:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 73
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;->cbr:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;

    .line 74
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->getInstructionPictureSource()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;->cbr:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;

    .line 75
    invoke-static {v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;)Lcom/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView;

    move-result-object v2

    .line 73
    invoke-virtual {v0, v1, p1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    :cond_1
    return-void
.end method

.method public cE(Z)V
    .locals 1

    .line 81
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;->cbr:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/disposables/CompositeDisposable;->remove(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;->cbr:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->cbp:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 60
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity$1;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
