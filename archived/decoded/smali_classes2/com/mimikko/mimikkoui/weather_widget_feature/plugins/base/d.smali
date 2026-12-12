.class public abstract Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;
.super Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;
.source "SingleWeatherPluginPresenter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V::",
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;",
        ">",
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter<",
        "TV;",
        "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;",
        ">;"
    }
.end annotation


# instance fields
.field private daO:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

.field private daP:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;-><init>()V

    return-void
.end method


# virtual methods
.method protected a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;)V
    .locals 1

    .line 39
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->getImg()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->op(I)Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 41
    invoke-virtual {p0, v0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;)V

    .line 42
    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->daO:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    .line 43
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->daP:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 45
    invoke-virtual {p0, v0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;)V

    :goto_0
    return-void
.end method

.method protected synthetic aV(Ljava/lang/Object;)V
    .locals 0

    .line 15
    check-cast p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;)V

    return-void
.end method

.method protected avM()V
    .locals 2

    .line 51
    invoke-super {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avM()V

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->daO:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->daP:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;

    if-eqz v0, :cond_0

    .line 53
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->daO:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->daP:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;)V

    :cond_0
    return-void
.end method

.method protected avV()Ljava/lang/String;
    .locals 1

    const-string v0, "cw_"

    return-object v0
.end method

.method protected iH(Ljava/lang/String;)Lio/reactivex/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->dat:Ldef/bjx;

    invoke-interface {v0, p1}, Ldef/bjx;->iC(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method protected iI(Ljava/lang/String;)Lio/reactivex/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;",
            ">;>;"
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;->dat:Ldef/bjx;

    invoke-interface {v0, p1}, Ldef/bjx;->iD(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method
