.class Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;
.super Lcom/mimikko/common/network/c;
.source "AbsWeatherPluginPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avR()Lcom/mimikko/common/network/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Landroid/content/Context;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/network/ErrorCode$Error;)V
    .locals 3

    .line 248
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daA:Z

    .line 249
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daz:Z

    .line 250
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->val$context:Landroid/content/Context;

    invoke-static {v0, v2, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Landroid/content/Context;Z)V

    const-string v0, "AbsWeatherPluginPresenter"

    .line 251
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WeatherRequest onErrorServer error="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "AbsWeatherPluginPresenter"

    .line 256
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WeatherRequest onEnd success="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daz:Z

    .line 258
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daA:Z

    .line 259
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->das:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/disposables/CompositeDisposable;->remove(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 3

    .line 240
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daA:Z

    .line 241
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daz:Z

    .line 242
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->val$context:Landroid/content/Context;

    invoke-static {v0, v2, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Landroid/content/Context;Z)V

    const-string v0, "AbsWeatherPluginPresenter"

    .line 243
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WeatherRequest onError error="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    const-string v0, "AbsWeatherPluginPresenter"

    const-string v1, "getWeatherRequestObserver onStart "

    .line 223
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daz:Z

    .line 225
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->das:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    const-string v0, "AbsWeatherPluginPresenter"

    .line 230
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WeatherRequest onSuccess data="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 232
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->aV(Ljava/lang/Object;)V

    goto :goto_0

    .line 234
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->daI:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;->val$context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Landroid/content/Context;Z)V

    :goto_0
    return-void
.end method
