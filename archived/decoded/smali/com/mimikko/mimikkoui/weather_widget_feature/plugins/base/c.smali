.class public abstract Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/c;
.super Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;
.source "MultiWeatherPluginPresenter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V::",
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;",
        ">",
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter<",
        "TV;",
        "Ljava/util/List<",
        "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;",
        ">;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;-><init>()V

    return-void
.end method


# virtual methods
.method protected synthetic aV(Ljava/lang/Object;)V
    .locals 0

    .line 18
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/c;->bj(Ljava/util/List;)V

    return-void
.end method

.method protected avV()Ljava/lang/String;
    .locals 1

    const-string v0, "cw_multi_"

    return-object v0
.end method

.method protected bj(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;",
            ">;)V"
        }
    .end annotation

    return-void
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

    .line 32
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/c;->dat:Ldef/bjx;

    invoke-interface {v0, p1}, Ldef/bjx;->iE(Ljava/lang/String;)Lio/reactivex/Observable;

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
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;",
            ">;>;>;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/c;->dat:Ldef/bjx;

    invoke-interface {v0, p1}, Ldef/bjx;->iF(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method
