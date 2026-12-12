.class public Ldef/bjy;
.super Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;
.source "BottleInWeatherTimePlugin.java"

# interfaces
.implements Ldef/bkd$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b<",
        "Ldef/bkg;",
        ">;",
        "Ldef/bkd$b;"
    }
.end annotation


# instance fields
.field private cZK:Landroid/widget/ImageView;

.field private cZL:Landroid/widget/ImageView;

.field private cZM:Landroid/widget/ImageView;

.field private cZN:Landroid/widget/TextView;

.field private cZO:Landroid/widget/TextView;

.field private cZP:Landroid/widget/TextView;

.field private cZQ:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aR(Ljava/lang/Object;)Landroid/app/Activity;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Ldef/bjy;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    return-object p1
.end method

.method private synthetic aS(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Ldef/bjy;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Landroid/app/Activity;

    return p1
.end method

.method private synthetic aT(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    iget-object p1, p0, Ldef/bjy;->daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private synthetic aj(Landroid/app/Activity;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    iget-object v0, p0, Ldef/bjy;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bjy;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast v0, Ldef/bkg;

    invoke-virtual {v0}, Ldef/bkg;->avK()Z

    move-result v0

    if-nez v0, :cond_0

    .line 64
    iget-object v0, p0, Ldef/bjy;->daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    invoke-virtual {p0}, Ldef/bjy;->awd()Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    move-result-object v1

    invoke-virtual {v0, p1, p0, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {p0}, Ldef/bjy;->refresh()V

    :goto_0
    return-void
.end method

.method private getColor(I)I
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 128
    invoke-virtual {p0}, Ldef/bjy;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    return p1
.end method

.method public static synthetic lambda$7XhaUhPfeLcSJvXrkFG78yh3mBY(Ldef/bjy;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1}, Ldef/bjy;->aS(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$_krkiyuUkvyZhgrsQncInxwH94w(Ldef/bjy;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1}, Ldef/bjy;->aT(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$qxBbYgRZftBjJLkYDgGj5iQ4ZlU(Ldef/bjy;Ljava/lang/Object;)Landroid/app/Activity;
    .locals 0

    invoke-direct {p0, p1}, Ldef/bjy;->aR(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$xfkxbbO6OsWXct9qaRVr62dbs9E(Ldef/bjy;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bjy;->aj(Landroid/app/Activity;)V

    return-void
.end method

.method private ol(I)V
    .locals 3

    .line 122
    iget-object v0, p0, Ldef/bjy;->cZN:Landroid/widget/TextView;

    const/high16 v1, 0x41200000    # 10.0f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, p1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 123
    iget-object v0, p0, Ldef/bjy;->cZP:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v2, p1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 124
    iget-object v0, p0, Ldef/bjy;->cZO:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v2, p1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-void
.end method

.method private om(I)Z
    .locals 1

    const v0, 0x186a1

    if-eq p1, v0, :cond_1

    const v0, 0x186a0

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private on(I)Z
    .locals 1

    const/16 v0, 0x14

    if-eq p1, v0, :cond_1

    const/16 v0, 0x15

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private oo(I)Z
    .locals 1

    const/16 v0, 0x1d

    if-eq p1, v0, :cond_1

    const/16 v0, 0x1e

    if-eq p1, v0, :cond_1

    const/16 v0, 0x35

    if-eq p1, v0, :cond_1

    const/16 v0, 0x36

    if-eq p1, v0, :cond_1

    const/16 v0, 0x37

    if-eq p1, v0, :cond_1

    const/16 v0, 0x38

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method


# virtual methods
.method public a(ILjava/lang/String;Ljava/lang/String;III)V
    .locals 2

    .line 85
    iget-object v0, p0, Ldef/bjy;->cZK:Landroid/widget/ImageView;

    if-eqz v0, :cond_6

    iget-object v0, p0, Ldef/bjy;->cZP:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 88
    :cond_0
    iget-object v0, p0, Ldef/bjy;->cZO:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 89
    iget-object v0, p0, Ldef/bjy;->cZP:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 90
    iget-object v0, p0, Ldef/bjy;->cZN:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    iget-object p2, p0, Ldef/bjy;->cZP:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x4

    if-nez p5, :cond_1

    .line 94
    iget-object p3, p0, Ldef/bjy;->cZM:Landroid/widget/ImageView;

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 96
    :cond_1
    iget-object p3, p0, Ldef/bjy;->cZM:Landroid/widget/ImageView;

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 97
    iget-object p3, p0, Ldef/bjy;->cZM:Landroid/widget/ImageView;

    invoke-virtual {p3, p5}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_0
    if-nez p4, :cond_2

    .line 101
    iget-object p3, p0, Ldef/bjy;->cZL:Landroid/widget/ImageView;

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 103
    :cond_2
    iget-object p2, p0, Ldef/bjy;->cZL:Landroid/widget/ImageView;

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 104
    iget-object p2, p0, Ldef/bjy;->cZL:Landroid/widget/ImageView;

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 105
    iget-object p2, p0, Ldef/bjy;->cZK:Landroid/widget/ImageView;

    invoke-virtual {p2, p6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 108
    :goto_1
    invoke-direct {p0, p1}, Ldef/bjy;->om(I)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 109
    sget p1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$f;->weather_new_shadow_color_red:I

    invoke-direct {p0, p1}, Ldef/bjy;->getColor(I)I

    move-result p1

    invoke-direct {p0, p1}, Ldef/bjy;->ol(I)V

    .line 110
    iget-object p1, p0, Ldef/bjy;->cZP:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 111
    iget-object p1, p0, Ldef/bjy;->cZO:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 112
    :cond_3
    invoke-direct {p0, p1}, Ldef/bjy;->on(I)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 113
    sget p1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$f;->weather_new_shadow_color_orange:I

    invoke-direct {p0, p1}, Ldef/bjy;->getColor(I)I

    move-result p1

    invoke-direct {p0, p1}, Ldef/bjy;->ol(I)V

    goto :goto_2

    .line 114
    :cond_4
    invoke-direct {p0, p1}, Ldef/bjy;->oo(I)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 115
    sget p1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$f;->weather_new_shadow_color_gray:I

    invoke-direct {p0, p1}, Ldef/bjy;->getColor(I)I

    move-result p1

    invoke-direct {p0, p1}, Ldef/bjy;->ol(I)V

    goto :goto_2

    .line 117
    :cond_5
    sget p1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$f;->weather_new_shadow_color_blue:I

    invoke-direct {p0, p1}, Ldef/bjy;->getColor(I)I

    move-result p1

    invoke-direct {p0, p1}, Ldef/bjy;->ol(I)V

    :goto_2
    return-void

    :cond_6
    :goto_3
    return-void
.end method

.method public aca()V
    .locals 0

    return-void
.end method

.method public acf()V
    .locals 2

    .line 58
    iget-object v0, p0, Ldef/bjy;->cZQ:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Ldef/bjy;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bjy$_krkiyuUkvyZhgrsQncInxwH94w;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bjy$_krkiyuUkvyZhgrsQncInxwH94w;-><init>(Ldef/bjy;)V

    .line 59
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bjy$7XhaUhPfeLcSJvXrkFG78yh3mBY;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bjy$7XhaUhPfeLcSJvXrkFG78yh3mBY;-><init>(Ldef/bjy;)V

    .line 60
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bjy$qxBbYgRZftBjJLkYDgGj5iQ4ZlU;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bjy$qxBbYgRZftBjJLkYDgGj5iQ4ZlU;-><init>(Ldef/bjy;)V

    .line 61
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bjy$xfkxbbO6OsWXct9qaRVr62dbs9E;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bjy$xfkxbbO6OsWXct9qaRVr62dbs9E;-><init>(Ldef/bjy;)V

    .line 62
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected avB()Ldef/bkg;
    .locals 1

    .line 32
    new-instance v0, Ldef/bkg;

    invoke-direct {v0}, Ldef/bkg;-><init>()V

    return-object v0
.end method

.method public avC()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method protected synthetic avD()Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;
    .locals 1

    .line 20
    invoke-virtual {p0}, Ldef/bjy;->avB()Ldef/bkg;

    move-result-object v0

    return-object v0
.end method

.method protected bG(Landroid/view/View;)V
    .locals 1

    .line 42
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_panel:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Ldef/bjy;->cZQ:Landroid/widget/FrameLayout;

    .line 43
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_widget_weather_bg:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/bjy;->cZK:Landroid/widget/ImageView;

    .line 44
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_widget_weather_icon:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/bjy;->cZL:Landroid/widget/ImageView;

    .line 45
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_widget_emoji_icon:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/bjy;->cZM:Landroid/widget/ImageView;

    .line 46
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->tv_weather_widget_weather:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bjy;->cZN:Landroid/widget/TextView;

    .line 47
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->tv_weather_widget_temp:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bjy;->cZP:Landroid/widget/TextView;

    .line 48
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->tv_weather_widget_city:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ldef/bjy;->cZO:Landroid/widget/TextView;

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 37
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$l;->widget_weather_time_bottle_in:I

    return v0
.end method

.method public setCity(Ljava/lang/String;)V
    .locals 1

    .line 73
    iget-object v0, p0, Ldef/bjy;->cZO:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 74
    iget-object v0, p0, Ldef/bjy;->cZO:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
