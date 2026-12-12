.class Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;
.super Lcom/mimikko/common/network/c;
.source "AbsWeatherPluginPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avQ()Lcom/mimikko/common/network/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Landroid/content/Context;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public cE(Z)V
    .locals 3

    const-string v0, "AbsWeatherPluginPresenter"

    .line 205
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CityUrlRequest onEnd success="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    xor-int/lit8 v1, p1, 0x1

    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daA:Z

    if-nez p1, :cond_0

    .line 208
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->val$context:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Landroid/content/Context;Z)V

    .line 210
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->das:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/disposables/CompositeDisposable;->remove(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public iL(Ljava/lang/String;)V
    .locals 3

    const-string v0, "AbsWeatherPluginPresenter"

    .line 193
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CityUrlRequest onSuccess data="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->iJ(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Ljava/lang/String;)Ljava/lang/String;

    .line 197
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;)V

    goto :goto_0

    .line 199
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->val$context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Landroid/content/Context;Z)V

    :goto_0
    return-void
.end method

.method public onStart()V
    .locals 2

    const-string v0, "AbsWeatherPluginPresenter"

    const-string v1, "CityUrlRequest onStart "

    .line 187
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->das:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 184
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;->iL(Ljava/lang/String;)V

    return-void
.end method
