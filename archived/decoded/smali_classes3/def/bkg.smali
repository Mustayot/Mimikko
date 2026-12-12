.class public Ldef/bkg;
.super Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;
.source "BottleWeatherPluginPresenter.java"

# interfaces
.implements Ldef/bkd$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d<",
        "Ldef/bkd$b;",
        ">;",
        "Ldef/bkd$a;"
    }
.end annotation


# static fields
.field public static final daQ:Ljava/lang/String; = "\u00b0"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;-><init>()V

    return-void
.end method


# virtual methods
.method protected a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;)V
    .locals 9
    .param p1    # Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 28
    iget-object v0, p0, Ldef/bkg;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-nez v0, :cond_0

    return-void

    .line 31
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->getTemp()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 32
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->getWeather()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 34
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00b0"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez p1, :cond_1

    return-void

    .line 40
    :cond_1
    iget-object v1, p0, Ldef/bkg;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v1, Ldef/bkd$b;

    invoke-interface {v1}, Ldef/bkd$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Ldef/bkg;->b(Landroid/content/Context;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;)I

    move-result v6

    .line 41
    iget-object v1, p0, Ldef/bkg;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v1, Ldef/bkd$b;

    invoke-interface {v1}, Ldef/bkd$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Ldef/bkg;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;)I

    move-result v8

    .line 42
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getEmojiIcon()I

    move-result v7

    .line 43
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result v1

    const v2, 0x186a1

    if-eq v1, v2, :cond_3

    .line 44
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result v1

    const v3, 0x186a0

    if-ne v1, v3, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    move-object v4, p2

    move-object v5, v0

    goto :goto_2

    .line 46
    :cond_3
    :goto_1
    iget-object v1, p0, Ldef/bkg;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v1, Ldef/bkd$b;

    invoke-interface {v1}, Ldef/bkd$b;->avC()I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_5

    .line 47
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result p2

    if-ne p2, v2, :cond_4

    const-string p2, "\u65e0\u7f51\u7edc"

    goto :goto_0

    :cond_4
    const-string p2, "\u5f02\u5e38"

    goto :goto_0

    .line 49
    :cond_5
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result v0

    if-ne v0, v2, :cond_6

    const-string v0, "\u65e0\u7f51\u7edc"

    goto :goto_0

    :cond_6
    const-string v0, "\u5f02\u5e38"

    goto :goto_0

    .line 52
    :goto_2
    iget-object p2, p0, Ldef/bkg;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    move-object v2, p2

    check-cast v2, Ldef/bkd$b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result v3

    invoke-interface/range {v2 .. v8}, Ldef/bkd$b;->a(ILjava/lang/String;Ljava/lang/String;III)V

    return-void
.end method

.method protected awa()I
    .locals 1

    .line 57
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$q;->weather_bottle:I

    return v0
.end method

.method protected c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method
