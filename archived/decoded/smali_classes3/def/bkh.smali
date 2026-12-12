.class public Ldef/bkh;
.super Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;
.source "ProviousWeatherTimePluginPresenter.java"

# interfaces
.implements Ldef/bke$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d<",
        "Ldef/bke$b;",
        ">;",
        "Ldef/bke$a;"
    }
.end annotation


# static fields
.field public static final daQ:Ljava/lang/String; = "\u2103"

.field public static final daR:Ljava/lang/String; = "--"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/d;-><init>()V

    return-void
.end method


# virtual methods
.method protected a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;)V
    .locals 5
    .param p1    # Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 35
    iget-object v0, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-nez v0, :cond_0

    return-void

    .line 38
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->getTemp()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 39
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->getWeather()Ljava/lang/String;

    move-result-object p2

    .line 40
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u2103"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez p1, :cond_1

    .line 42
    iget-object p1, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast p1, Ldef/bke$b;

    const/4 v1, 0x0

    invoke-interface {p1, p2, v0, v1, v1}, Ldef/bke$b;->a(Ljava/lang/String;Ljava/lang/String;II)V

    return-void

    .line 46
    :cond_1
    iget-object v1, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v1, Ldef/bke$b;

    invoke-interface {v1}, Ldef/bke$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Ldef/bkh;->b(Landroid/content/Context;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;)I

    move-result v1

    .line 47
    iget-object v2, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v2, Ldef/bke$b;

    invoke-interface {v2}, Ldef/bke$b;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0, v2, p1}, Ldef/bkh;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;)I

    move-result v2

    .line 48
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result v3

    const v4, 0x186a1

    if-eq v3, v4, :cond_3

    .line 49
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result p1

    const v3, 0x186a0

    if-ne p1, v3, :cond_2

    goto :goto_0

    .line 55
    :cond_2
    iget-object p1, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast p1, Ldef/bke$b;

    invoke-interface {p1, p2, v0, v1, v2}, Ldef/bke$b;->a(Ljava/lang/String;Ljava/lang/String;II)V

    return-void

    .line 51
    :cond_3
    :goto_0
    iget-object p1, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast p1, Ldef/bke$b;

    invoke-interface {p1}, Ldef/bke$b;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->weather_info_not_found_hint:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 52
    iget-object p2, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast p2, Ldef/bke$b;

    const-string v0, "--"

    invoke-interface {p2, v0, p1, v1, v2}, Ldef/bke$b;->a(Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method protected awa()I
    .locals 2

    .line 60
    iget-object v0, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bke$b;

    invoke-interface {v0}, Ldef/bke$b;->avC()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$q;->weather_launcher:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$q;->weather_previous:I

    :goto_0
    return v0
.end method

.method protected c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 25
    iget-object v0, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bke$b;

    invoke-interface {v0}, Ldef/bke$b;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 28
    :cond_0
    iget-object v0, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bke$b;

    invoke-interface {v0}, Ldef/bke$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 29
    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->dateformat_date_week:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p3, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 30
    iget-object v0, p0, Ldef/bkh;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bke$b;

    invoke-interface {v0, p1, p2, p3}, Ldef/bke$b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method
