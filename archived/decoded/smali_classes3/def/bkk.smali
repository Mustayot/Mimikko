.class public Ldef/bkk;
.super Ljava/lang/Object;
.source "StationWeatherTask.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static synthetic a(Landroid/view/View;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 52
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object p1

    sget-object p2, Lcom/mimikko/mimikkoui/task/TaskType;->STATION_WEATHER_PLUGIN:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;Landroid/content/Context;)Z

    return-void
.end method

.method public static cm(Landroid/view/View;)V
    .locals 8
    .param p0    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 27
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->STATION_WEATHER_PLUGIN:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 28
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->STATION_WEATHER_PLUGIN:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "StationWeatherTask"

    const-string v3, "checkAndTipStationWeather: "

    .line 32
    invoke-static {v1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    invoke-static {p0}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 35
    sget v3, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_voice_switch:I

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 36
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 37
    invoke-virtual {v3, v4}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 38
    iget v3, v4, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v5, v6}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    sub-int/2addr v3, v5

    .line 39
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v6}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    .line 41
    invoke-virtual {p0, v4}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 43
    new-instance v6, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 44
    invoke-virtual {v6, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v6, 0x0

    .line 45
    invoke-virtual {v0, v6}, Lcom/mimikko/mimikkoui/task/ui/b;->eB(Z)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 46
    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->eC(Z)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 47
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v2, 0x5

    iget v6, v4, Landroid/graphics/Rect;->left:I

    iget v4, v4, Landroid/graphics/Rect;->top:I

    .line 48
    invoke-virtual {v0, v1, v2, v6, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->guide_station_weather_plugin:I

    const/16 v2, 0x81

    .line 49
    invoke-virtual {v0, v1, v2, v3, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 51
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Ldef/-$$Lambda$bkk$hOwIqjDskcloXBdu4OXUUZNWsxE;

    invoke-direct {v2, p0}, Ldef/-$$Lambda$bkk$hOwIqjDskcloXBdu4OXUUZNWsxE;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    :cond_1
    return-void
.end method

.method public static synthetic lambda$hOwIqjDskcloXBdu4OXUUZNWsxE(Landroid/view/View;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bkk;->a(Landroid/view/View;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method
