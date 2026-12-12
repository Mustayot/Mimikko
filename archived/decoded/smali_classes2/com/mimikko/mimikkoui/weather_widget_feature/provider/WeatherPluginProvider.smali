.class public Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;
.super Ljava/lang/Object;
.source "WeatherPluginProvider.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/app_widget_providers/IPluginProvider;


# static fields
.field public static final TAG:Ljava/lang/String; = "WeatherPluginMaster"

.field private static final dbk:I = 0x2018


# instance fields
.field private dbl:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;

.field private dbm:Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;

.field private dbn:Landroid/content/ComponentName;

.field private dbo:Landroid/content/ComponentName;

.field private dbp:Landroid/content/ComponentName;

.field private dbq:Landroid/content/ComponentName;

.field private dbr:Landroid/content/ComponentName;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.mimikko.mimikkoui.weather_widget_feature.plugins"

    const-string v2, "com.mimikko.mimikkoui.weather_widget_feature.plugins.LauncherWeatherTimePlugin"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbn:Landroid/content/ComponentName;

    .line 44
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.mimikko.mimikkoui.weather_widget_feature.plugins"

    const-string v2, "com.mimikko.mimikkoui.weather_widget_feature.plugins.BottleInWeatherTimePlugin"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbo:Landroid/content/ComponentName;

    .line 48
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.mimikko.mimikkoui.weather_widget_feature.plugins"

    const-string v2, "com.mimikko.mimikkoui.weather_widget_feature.plugins.BottleOutWeatherTimePlugin"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbp:Landroid/content/ComponentName;

    .line 52
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.mimikko.mimikkoui.weather_widget_feature.plugins"

    const-string v2, "com.mimikko.mimikkoui.weather_widget_feature.plugins.StationBoardWeatherTimePlugin"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbq:Landroid/content/ComponentName;

    .line 56
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.mimikko.mimikkoui.weather_widget_feature"

    const-string v2, "com.mimikko.mimikkoui.weather_widget_feature.plugins.PreviousWeatherTimePlugin"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbr:Landroid/content/ComponentName;

    return-void
.end method

.method private a(Landroid/content/ComponentName;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;Landroid/view/ViewGroup;)Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;
    .locals 2
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 124
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 125
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbr:Landroid/content/ComponentName;

    invoke-virtual {p1, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 126
    new-instance p1, Ldef/bkb;

    invoke-direct {p1, v0}, Ldef/bkb;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 127
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbn:Landroid/content/ComponentName;

    invoke-virtual {p1, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 128
    new-instance p1, Ldef/bka;

    invoke-direct {p1, v0}, Ldef/bka;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 129
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbo:Landroid/content/ComponentName;

    invoke-virtual {p1, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 130
    new-instance p1, Ldef/bjy;

    invoke-direct {p1, v0}, Ldef/bjy;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 131
    :cond_2
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbp:Landroid/content/ComponentName;

    invoke-virtual {p1, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 132
    new-instance p1, Ldef/bjz;

    invoke-direct {p1, v0}, Ldef/bjz;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 133
    :cond_3
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbq:Landroid/content/ComponentName;

    invoke-virtual {p1, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 134
    new-instance p1, Ldef/bkc;

    invoke-direct {p1, v0}, Ldef/bkc;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_5

    .line 138
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->b(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    .line 139
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->c(Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;)V

    .line 140
    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->t(Landroid/view/ViewGroup;)V

    :cond_5
    return-object p1
.end method


# virtual methods
.method public a(Landroid/view/ViewGroup;Landroid/content/ComponentName;Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;)Landroid/view/View;
    .locals 4

    .line 76
    iput-object p3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbm:Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;

    .line 78
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p3

    .line 79
    new-instance v0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;-><init>()V

    .line 80
    invoke-virtual {v0, p3}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->setId(Ljava/util/UUID;)V

    .line 81
    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->setName(Landroid/content/ComponentName;)V

    .line 82
    invoke-static {}, Ldef/bkl;->awr()Ldef/bkl;

    move-result-object p3

    invoke-virtual {p3, v0}, Ldef/bkl;->c(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    .line 84
    invoke-direct {p0, p2, v0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->a(Landroid/content/ComponentName;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;Landroid/view/ViewGroup;)Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;

    move-result-object p3

    const-string v1, "WeatherPluginMaster"

    .line 85
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "addPlugin: basePlugin="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p3, :cond_0

    const-string p1, "WeatherPluginMaster"

    .line 87
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "addPlugin, can not found  LauncherBasePlugin, cn="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 91
    :cond_0
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->awb()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 92
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1, p3, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    .line 94
    :cond_1
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->getView()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 105
    invoke-static {p2}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p2

    .line 106
    invoke-static {}, Ldef/bkl;->awr()Ldef/bkl;

    move-result-object v0

    invoke-virtual {v0, p2}, Ldef/bkl;->f(Ljava/util/UUID;)Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    move-result-object p2

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    .line 107
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->getName()Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 110
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->getName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-direct {p0, v1, p2, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->a(Landroid/content/ComponentName;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;Landroid/view/ViewGroup;)Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;

    move-result-object p1

    if-nez p1, :cond_1

    move-object p2, v0

    goto :goto_0

    .line 111
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->getView()Landroid/view/View;

    move-result-object p2

    :goto_0
    if-nez p2, :cond_2

    return-object v0

    :cond_2
    const-string v0, "WeatherPluginMaster"

    .line 115
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "restorePlugin: basePlugin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_3
    :goto_1
    return-object v0
.end method

.method public a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V
    .locals 3

    const-string v0, "WeatherPluginMaster"

    .line 163
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startConfig: basePlugin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    iput-object p2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbl:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;

    .line 165
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "config"

    .line 166
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->getId()Ljava/util/UUID;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 p3, 0x2018

    .line 167
    invoke-static {p1, p2, p3}, Lcom/mimikko/common/utils/b;->b(Landroid/app/Activity;Landroid/content/Intent;I)V

    return-void
.end method

.method public eZ(Ljava/lang/String;)V
    .locals 3

    .line 147
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "WeatherPluginMaster"

    .line 150
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removePluginRecord: uuid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    invoke-static {p1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    if-nez p1, :cond_1

    return-void

    .line 157
    :cond_1
    invoke-static {}, Ldef/bkl;->awr()Ldef/bkl;

    move-result-object p1

    invoke-virtual {p1, v0}, Ldef/bkl;->e(Ljava/util/UUID;)V

    return-void
.end method

.method public hY()I
    .locals 1

    const/16 v0, 0x2016

    return v0
.end method

.method public m(Landroid/app/Activity;)V
    .locals 1

    .line 71
    invoke-static {}, Ldef/bkl;->awr()Ldef/bkl;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bkl;->init(Landroid/content/Context;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)Z
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x2018

    if-ne p1, v1, :cond_7

    const/4 p1, -0x1

    const/4 v1, 0x1

    if-ne p2, p1, :cond_4

    if-eqz p3, :cond_4

    const-string p1, "picked_city"

    .line 174
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "WeatherPluginMaster"

    .line 175
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onActivityResult: cityName="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", mPendingPlugin="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbl:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    iget-object p2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbl:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;

    if-eqz p2, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    iget-object p2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbl:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->awd()Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 182
    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->setData(Ljava/lang/String;)V

    .line 183
    invoke-static {}, Ldef/bkl;->awr()Ldef/bkl;

    move-result-object p1

    invoke-virtual {p1, p2}, Ldef/bkl;->c(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    .line 185
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbl:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_1

    return v1

    .line 189
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-nez p2, :cond_2

    iget-object p2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbm:Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;

    if-eqz p2, :cond_2

    .line 190
    iget-object p2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbm:Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;

    iget-object p3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbl:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;

    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->getId()Ljava/util/UUID;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;->a(Ljava/lang/String;Landroid/view/View;)V

    .line 192
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbl:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->refresh()V

    goto :goto_1

    :cond_3
    :goto_0
    return v1

    .line 195
    :cond_4
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbm:Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;

    if-nez p1, :cond_5

    return v0

    :cond_5
    const-string p1, "WeatherPluginMaster"

    const-string p2, "onActivityResult: mPendingAddCallBack onCanceled"

    .line 198
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbm:Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;->onCanceled()V

    :cond_6
    :goto_1
    const/4 p1, 0x0

    .line 201
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbl:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;

    .line 202
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->dbm:Lcom/mimikko/mimikkoui/app_widget_providers/IPluginCallback;

    return v1

    :cond_7
    return v0
.end method
