.class public Ldef/bjz;
.super Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;
.source "BottleOutWeatherTimePlugin.java"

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


# static fields
.field private static final TAG:Ljava/lang/String; = "BottleOutWeatherTimePlugin"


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

    .line 35
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Ldef/bjz;)Landroid/widget/FrameLayout;
    .locals 0

    .line 24
    iget-object p0, p0, Ldef/bjz;->cZQ:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic a(Ldef/bjz;Landroid/view/View;F)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Ldef/bjz;->f(Landroid/view/View;F)V

    return-void
.end method

.method private synthetic aR(Ljava/lang/Object;)Landroid/app/Activity;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 103
    invoke-virtual {p0}, Ldef/bjz;->getContext()Landroid/content/Context;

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

    .line 102
    invoke-virtual {p0}, Ldef/bjz;->getContext()Landroid/content/Context;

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

    .line 101
    iget-object p1, p0, Ldef/bjz;->daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private synthetic aj(Landroid/app/Activity;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "BottleOutWeatherTimePlugin"

    .line 106
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " on click can Refresh "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/bjz;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast v2, Ldef/bkg;

    invoke-virtual {v2}, Ldef/bkg;->avK()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    iget-object v0, p0, Ldef/bjz;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bjz;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast v0, Ldef/bkg;

    invoke-virtual {v0}, Ldef/bkg;->avK()Z

    move-result v0

    if-nez v0, :cond_0

    .line 108
    iget-object v0, p0, Ldef/bjz;->daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    invoke-virtual {p0}, Ldef/bjz;->awd()Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    move-result-object v1

    invoke-virtual {v0, p1, p0, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    goto :goto_0

    .line 110
    :cond_0
    invoke-virtual {p0}, Ldef/bjz;->refresh()V

    :goto_0
    return-void
.end method

.method static synthetic b(Ldef/bjz;)Landroid/widget/ImageView;
    .locals 0

    .line 24
    iget-object p0, p0, Ldef/bjz;->cZK:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic c(Ldef/bjz;)Landroid/widget/ImageView;
    .locals 0

    .line 24
    iget-object p0, p0, Ldef/bjz;->cZM:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic d(Ldef/bjz;)Landroid/widget/ImageView;
    .locals 0

    .line 24
    iget-object p0, p0, Ldef/bjz;->cZL:Landroid/widget/ImageView;

    return-object p0
.end method

.method private f(Landroid/view/View;F)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 84
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 85
    iget v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    int-to-float v0, v0

    mul-float v0, v0, p2

    float-to-int v0, v0

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 86
    iget v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    int-to-float v0, v0

    mul-float v0, v0, p2

    float-to-int v0, v0

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 87
    iget v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    int-to-float v0, v0

    mul-float v0, v0, p2

    float-to-int v0, v0

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 88
    iget v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    int-to-float v0, v0

    mul-float v0, v0, p2

    float-to-int v0, v0

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 89
    iget v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    int-to-float v0, v0

    mul-float v0, v0, p2

    float-to-int v0, v0

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 90
    iget v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    int-to-float v0, v0

    mul-float v0, v0, p2

    float-to-int p2, v0

    iput p2, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    return-void
.end method

.method private getColor(I)I
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 173
    invoke-virtual {p0}, Ldef/bjz;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    return p1
.end method

.method public static synthetic lambda$0KQABoEV1s5itOjmYJbMWDiP7gY(Ldef/bjz;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1}, Ldef/bjz;->aS(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$JTxjfHpBhU-a1ioNpzbYyaHFYqM(Ldef/bjz;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1}, Ldef/bjz;->aT(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$gB6K5DzkjtuQrIp49aFMVxw8blk(Ldef/bjz;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bjz;->aj(Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic lambda$nR2TXqMo9rAvwV_xA0FuG3FsgXI(Ldef/bjz;Ljava/lang/Object;)Landroid/app/Activity;
    .locals 0

    invoke-direct {p0, p1}, Ldef/bjz;->aR(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method private ol(I)V
    .locals 3

    .line 167
    iget-object v0, p0, Ldef/bjz;->cZN:Landroid/widget/TextView;

    const/high16 v1, 0x41200000    # 10.0f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, p1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 168
    iget-object v0, p0, Ldef/bjz;->cZP:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v2, p1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 169
    iget-object v0, p0, Ldef/bjz;->cZO:Landroid/widget/TextView;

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

    .line 117
    iget-object v0, p0, Ldef/bjz;->cZK:Landroid/widget/ImageView;

    if-eqz v0, :cond_6

    iget-object v0, p0, Ldef/bjz;->cZP:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 120
    :cond_0
    iget-object v0, p0, Ldef/bjz;->cZN:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 121
    iget-object v0, p0, Ldef/bjz;->cZO:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 122
    iget-object v0, p0, Ldef/bjz;->cZN:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    iget-object p2, p0, Ldef/bjz;->cZP:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x4

    if-nez p5, :cond_1

    .line 126
    iget-object p3, p0, Ldef/bjz;->cZM:Landroid/widget/ImageView;

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 128
    :cond_1
    iget-object p3, p0, Ldef/bjz;->cZM:Landroid/widget/ImageView;

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 129
    iget-object p3, p0, Ldef/bjz;->cZM:Landroid/widget/ImageView;

    invoke-virtual {p3, p5}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_0
    if-nez p4, :cond_2

    .line 133
    iget-object p3, p0, Ldef/bjz;->cZL:Landroid/widget/ImageView;

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 135
    :cond_2
    iget-object p3, p0, Ldef/bjz;->cZL:Landroid/widget/ImageView;

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 136
    iget-object p3, p0, Ldef/bjz;->cZL:Landroid/widget/ImageView;

    invoke-virtual {p3, p4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 137
    iget-object p3, p0, Ldef/bjz;->cZK:Landroid/widget/ImageView;

    invoke-virtual {p3, p6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 140
    :goto_1
    invoke-direct {p0, p1}, Ldef/bjz;->om(I)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 141
    sget p1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$f;->weather_new_shadow_color_red:I

    invoke-direct {p0, p1}, Ldef/bjz;->getColor(I)I

    move-result p1

    invoke-direct {p0, p1}, Ldef/bjz;->ol(I)V

    .line 142
    iget-object p1, p0, Ldef/bjz;->cZL:Landroid/widget/ImageView;

    sget p3, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ic_weather_new_error_left:I

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 143
    iget-object p1, p0, Ldef/bjz;->cZN:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 144
    iget-object p1, p0, Ldef/bjz;->cZO:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 145
    :cond_3
    invoke-direct {p0, p1}, Ldef/bjz;->on(I)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 146
    sget p1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$f;->weather_new_shadow_color_orange:I

    invoke-direct {p0, p1}, Ldef/bjz;->getColor(I)I

    move-result p1

    invoke-direct {p0, p1}, Ldef/bjz;->ol(I)V

    goto :goto_2

    .line 147
    :cond_4
    invoke-direct {p0, p1}, Ldef/bjz;->oo(I)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 148
    sget p1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$f;->weather_new_shadow_color_gray:I

    invoke-direct {p0, p1}, Ldef/bjz;->getColor(I)I

    move-result p1

    invoke-direct {p0, p1}, Ldef/bjz;->ol(I)V

    goto :goto_2

    .line 150
    :cond_5
    sget p1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$f;->weather_new_shadow_color_blue:I

    invoke-direct {p0, p1}, Ldef/bjz;->getColor(I)I

    move-result p1

    invoke-direct {p0, p1}, Ldef/bjz;->ol(I)V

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

    .line 100
    iget-object v0, p0, Ldef/bjz;->cZQ:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Ldef/bjz;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bjz$JTxjfHpBhU-a1ioNpzbYyaHFYqM;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bjz$JTxjfHpBhU-a1ioNpzbYyaHFYqM;-><init>(Ldef/bjz;)V

    .line 101
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bjz$0KQABoEV1s5itOjmYJbMWDiP7gY;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bjz$0KQABoEV1s5itOjmYJbMWDiP7gY;-><init>(Ldef/bjz;)V

    .line 102
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bjz$nR2TXqMo9rAvwV_xA0FuG3FsgXI;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bjz$nR2TXqMo9rAvwV_xA0FuG3FsgXI;-><init>(Ldef/bjz;)V

    .line 103
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bjz$gB6K5DzkjtuQrIp49aFMVxw8blk;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bjz$gB6K5DzkjtuQrIp49aFMVxw8blk;-><init>(Ldef/bjz;)V

    .line 104
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected avB()Ldef/bkg;
    .locals 1

    .line 40
    new-instance v0, Ldef/bkg;

    invoke-direct {v0}, Ldef/bkg;-><init>()V

    return-object v0
.end method

.method public avC()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method protected synthetic avD()Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;
    .locals 1

    .line 24
    invoke-virtual {p0}, Ldef/bjz;->avB()Ldef/bkg;

    move-result-object v0

    return-object v0
.end method

.method protected bG(Landroid/view/View;)V
    .locals 2

    .line 50
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_panel:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Ldef/bjz;->cZQ:Landroid/widget/FrameLayout;

    .line 51
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_widget_weather_bg:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/bjz;->cZK:Landroid/widget/ImageView;

    .line 52
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_widget_weather_icon:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/bjz;->cZL:Landroid/widget/ImageView;

    .line 53
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_widget_emoji_icon:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/bjz;->cZM:Landroid/widget/ImageView;

    .line 54
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->tv_weather_widget_weather:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bjz;->cZN:Landroid/widget/TextView;

    .line 55
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->tv_weather_widget_temp:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bjz;->cZP:Landroid/widget/TextView;

    .line 56
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->tv_weather_widget_city:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bjz;->cZO:Landroid/widget/TextView;

    .line 58
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Ldef/bjz$1;

    invoke-direct {v1, p0, p1}, Ldef/bjz$1;-><init>(Ldef/bjz;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 45
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$l;->widget_weather_time_bottle_out:I

    return v0
.end method

.method public setCity(Ljava/lang/String;)V
    .locals 1

    .line 156
    iget-object v0, p0, Ldef/bjz;->cZO:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Ldef/bjz;->cZO:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
