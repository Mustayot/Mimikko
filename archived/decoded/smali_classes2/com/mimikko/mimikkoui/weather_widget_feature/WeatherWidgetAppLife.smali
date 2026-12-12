.class public Lcom/mimikko/mimikkoui/weather_widget_feature/WeatherWidgetAppLife;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.source "WeatherWidgetAppLife.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 4

    .line 17
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/WeatherWidgetAppLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Ldef/bhh;->fv(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 18
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/WeatherWidgetAppLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "db_version_weather_plugin"

    const/4 v2, 0x0

    .line 20
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x5

    if-eq v2, v3, :cond_0

    .line 21
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method
