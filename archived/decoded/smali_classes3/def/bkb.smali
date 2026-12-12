.class public Ldef/bkb;
.super Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;
.source "PreviousWeatherTimePlugin.java"

# interfaces
.implements Ldef/bke$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b<",
        "Ldef/bkh;",
        ">;",
        "Ldef/bke$b;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "PreviousWeatherTimePlug"


# instance fields
.field private cZT:Landroid/widget/TextView;

.field private cZU:Landroid/widget/TextView;

.field private cZV:Landroid/widget/TextView;

.field private cZW:Landroid/widget/TextView;

.field private cZX:Landroid/widget/TextView;

.field private dab:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 32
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

    .line 67
    invoke-virtual {p0}, Ldef/bkb;->getContext()Landroid/content/Context;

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

    .line 66
    invoke-virtual {p0}, Ldef/bkb;->getContext()Landroid/content/Context;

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

    .line 65
    iget-object p1, p0, Ldef/bkb;->daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private synthetic aU(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    iget-object p1, p0, Ldef/bkb;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/bkb;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast p1, Ldef/bkh;

    invoke-virtual {p1}, Ldef/bkh;->avK()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 74
    invoke-virtual {p0}, Ldef/bkb;->refresh()V

    :cond_0
    return-void
.end method

.method private synthetic aj(Landroid/app/Activity;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 69
    iget-object v0, p0, Ldef/bkb;->daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    invoke-virtual {p0}, Ldef/bkb;->awd()Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    move-result-object v1

    invoke-virtual {v0, p1, p0, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    return-void
.end method

.method public static synthetic lambda$-9IK21j973yOp839WNWvolyV5TU(Ldef/bkb;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkb;->aS(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$Eg3kdtJ1my89FSmW1HfTYCc_NkY(Ldef/bkb;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkb;->aj(Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic lambda$TjfacLQ4YZxF1rxKQ8r_fwSOVsw(Ldef/bkb;Ljava/lang/Object;)Landroid/app/Activity;
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkb;->aR(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$UHXrM3VIRiBP53NghKXzvvItWLg(Ldef/bkb;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkb;->aT(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$bCrN_xauI2mMyqjriK_ldfNxp_o(Ldef/bkb;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkb;->aU(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 94
    iget-object p1, p0, Ldef/bkb;->dab:Landroid/widget/ImageView;

    if-eqz p1, :cond_2

    iget-object p1, p0, Ldef/bkb;->cZW:Landroid/widget/TextView;

    if-nez p1, :cond_0

    goto :goto_1

    .line 97
    :cond_0
    iget-object p1, p0, Ldef/bkb;->cZW:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez p4, :cond_1

    .line 99
    iget-object p1, p0, Ldef/bkb;->dab:Landroid/widget/ImageView;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 101
    :cond_1
    iget-object p1, p0, Ldef/bkb;->dab:Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 102
    iget-object p1, p0, Ldef/bkb;->dab:Landroid/widget/ImageView;

    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public aca()V
    .locals 0

    return-void
.end method

.method public acf()V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Ldef/bkb;->cZX:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Ldef/bkb;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bkb$UHXrM3VIRiBP53NghKXzvvItWLg;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bkb$UHXrM3VIRiBP53NghKXzvvItWLg;-><init>(Ldef/bkb;)V

    .line 65
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bkb$-9IK21j973yOp839WNWvolyV5TU;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bkb$-9IK21j973yOp839WNWvolyV5TU;-><init>(Ldef/bkb;)V

    .line 66
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bkb$TjfacLQ4YZxF1rxKQ8r_fwSOVsw;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bkb$TjfacLQ4YZxF1rxKQ8r_fwSOVsw;-><init>(Ldef/bkb;)V

    .line 67
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bkb$Eg3kdtJ1my89FSmW1HfTYCc_NkY;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bkb$Eg3kdtJ1my89FSmW1HfTYCc_NkY;-><init>(Ldef/bkb;)V

    .line 68
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 71
    iget-object v0, p0, Ldef/bkb;->cZW:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Ldef/bkb;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bkb$bCrN_xauI2mMyqjriK_ldfNxp_o;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bkb$bCrN_xauI2mMyqjriK_ldfNxp_o;-><init>(Ldef/bkb;)V

    .line 72
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public avC()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected synthetic avD()Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;
    .locals 1

    .line 20
    invoke-virtual {p0}, Ldef/bkb;->avE()Ldef/bkh;

    move-result-object v0

    return-object v0
.end method

.method protected avE()Ldef/bkh;
    .locals 1

    .line 38
    new-instance v0, Ldef/bkh;

    invoke-direct {v0}, Ldef/bkh;-><init>()V

    return-object v0
.end method

.method protected bG(Landroid/view/View;)V
    .locals 1

    .line 48
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_time:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bkb;->cZT:Landroid/widget/TextView;

    .line 49
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_date:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bkb;->cZU:Landroid/widget/TextView;

    .line 50
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_week:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bkb;->cZV:Landroid/widget/TextView;

    .line 51
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_temp:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bkb;->cZW:Landroid/widget/TextView;

    .line 52
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_city:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bkb;->cZX:Landroid/widget/TextView;

    .line 53
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_weather:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ldef/bkb;->dab:Landroid/widget/ImageView;

    return-void
.end method

.method public c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 81
    iget-object v0, p0, Ldef/bkb;->cZT:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 82
    iget-object v0, p0, Ldef/bkb;->cZT:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    :cond_0
    iget-object p1, p0, Ldef/bkb;->cZU:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    .line 85
    iget-object p1, p0, Ldef/bkb;->cZU:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    :cond_1
    iget-object p1, p0, Ldef/bkb;->cZU:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    .line 88
    iget-object p1, p0, Ldef/bkb;->cZV:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 43
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$l;->widget_weather_time_old:I

    return v0
.end method

.method public setCity(Ljava/lang/String;)V
    .locals 1

    .line 108
    iget-object v0, p0, Ldef/bkb;->cZX:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 109
    iget-object v0, p0, Ldef/bkb;->cZX:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
