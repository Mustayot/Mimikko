.class public Ldef/bka;
.super Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;
.source "LauncherWeatherTimePlugin.java"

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
.field private static final TAG:Ljava/lang/String; = "LauncherWeatherTimePlug"


# instance fields
.field private cZS:Landroid/view/View;

.field private cZT:Landroid/widget/TextView;

.field private cZU:Landroid/widget/TextView;

.field private cZV:Landroid/widget/TextView;

.field private cZW:Landroid/widget/TextView;

.field private cZX:Landroid/widget/TextView;

.field private cZY:Landroid/widget/TextView;

.field private cZZ:Landroid/widget/ImageView;

.field private daa:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 40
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

    .line 77
    invoke-virtual {p0}, Ldef/bka;->getContext()Landroid/content/Context;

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

    .line 76
    invoke-virtual {p0}, Ldef/bka;->getContext()Landroid/content/Context;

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

    .line 75
    iget-object p1, p0, Ldef/bka;->daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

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

    .line 83
    iget-object p1, p0, Ldef/bka;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/bka;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast p1, Ldef/bkh;

    invoke-virtual {p1}, Ldef/bkh;->avK()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 84
    invoke-virtual {p0}, Ldef/bka;->refresh()V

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

    .line 78
    iget-object v0, p0, Ldef/bka;->daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    invoke-virtual {p0}, Ldef/bka;->awd()Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    move-result-object v1

    invoke-virtual {v0, p1, p0, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    return-void
.end method

.method private avF()V
    .locals 2

    .line 132
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    .line 133
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/16 v1, 0x8

    if-gt v1, v0, :cond_0

    const/16 v1, 0x14

    if-ge v0, v1, :cond_0

    .line 136
    iget-object v0, p0, Ldef/bka;->cZS:Landroid/view/View;

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ui_weather_panel_day:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 137
    invoke-virtual {p0}, Ldef/bka;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$f;->dark:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    goto :goto_0

    .line 139
    :cond_0
    iget-object v0, p0, Ldef/bka;->cZS:Landroid/view/View;

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ui_weather_panel_night:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 140
    invoke-virtual {p0}, Ldef/bka;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$f;->weather_night_text:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 142
    :goto_0
    iget-object v1, p0, Ldef/bka;->cZT:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 143
    iget-object v1, p0, Ldef/bka;->cZU:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 144
    iget-object v1, p0, Ldef/bka;->cZV:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 145
    iget-object v1, p0, Ldef/bka;->cZW:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 146
    iget-object v1, p0, Ldef/bka;->cZX:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 147
    iget-object v1, p0, Ldef/bka;->cZY:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public static synthetic lambda$5uQgiKol5LrJR1WUhwTNyjbpd_A(Ldef/bka;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1}, Ldef/bka;->aT(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$QhIHhmhZavA_6Ccq6qRSZySw6lw(Ldef/bka;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1}, Ldef/bka;->aS(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$QqX-SCBPGzxrnI05YP3qItKQm58(Ldef/bka;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bka;->aU(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$XCMynONJmaDGi3Fx7yAJeaXO4S4(Ldef/bka;Ljava/lang/Object;)Landroid/app/Activity;
    .locals 0

    invoke-direct {p0, p1}, Ldef/bka;->aR(Ljava/lang/Object;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$wijmhCd5iaTHETmIl3roXzCEMl8(Ldef/bka;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bka;->aj(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 1

    .line 117
    iget-object v0, p0, Ldef/bka;->cZZ:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/bka;->cZW:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_1

    .line 120
    :cond_0
    iget-object v0, p0, Ldef/bka;->cZY:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    iget-object p1, p0, Ldef/bka;->cZW:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez p3, :cond_1

    .line 123
    iget-object p1, p0, Ldef/bka;->cZZ:Landroid/widget/ImageView;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 125
    :cond_1
    iget-object p1, p0, Ldef/bka;->cZZ:Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 126
    iget-object p1, p0, Ldef/bka;->cZZ:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 127
    iget-object p1, p0, Ldef/bka;->daa:Landroid/widget/ImageView;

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

    .line 74
    iget-object v0, p0, Ldef/bka;->cZX:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Ldef/bka;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bka$5uQgiKol5LrJR1WUhwTNyjbpd_A;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bka$5uQgiKol5LrJR1WUhwTNyjbpd_A;-><init>(Ldef/bka;)V

    .line 75
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bka$QhIHhmhZavA_6Ccq6qRSZySw6lw;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bka$QhIHhmhZavA_6Ccq6qRSZySw6lw;-><init>(Ldef/bka;)V

    .line 76
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bka$XCMynONJmaDGi3Fx7yAJeaXO4S4;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bka$XCMynONJmaDGi3Fx7yAJeaXO4S4;-><init>(Ldef/bka;)V

    .line 77
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bka$wijmhCd5iaTHETmIl3roXzCEMl8;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bka$wijmhCd5iaTHETmIl3roXzCEMl8;-><init>(Ldef/bka;)V

    .line 78
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 81
    iget-object v0, p0, Ldef/bka;->cZW:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Ldef/bka;->aX(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bka$QqX-SCBPGzxrnI05YP3qItKQm58;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bka$QqX-SCBPGzxrnI05YP3qItKQm58;-><init>(Ldef/bka;)V

    .line 82
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public avC()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected synthetic avD()Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;
    .locals 1

    .line 25
    invoke-virtual {p0}, Ldef/bka;->avE()Ldef/bkh;

    move-result-object v0

    return-object v0
.end method

.method protected avE()Ldef/bkh;
    .locals 1

    .line 45
    new-instance v0, Ldef/bkh;

    invoke-direct {v0}, Ldef/bkh;-><init>()V

    return-object v0
.end method

.method protected bG(Landroid/view/View;)V
    .locals 1

    .line 55
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_panel:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ldef/bka;->cZS:Landroid/view/View;

    .line 56
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_time:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bka;->cZT:Landroid/widget/TextView;

    .line 57
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_date:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bka;->cZU:Landroid/widget/TextView;

    .line 58
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_week:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bka;->cZV:Landroid/widget/TextView;

    .line 59
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_temp:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bka;->cZW:Landroid/widget/TextView;

    .line 60
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_city:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bka;->cZX:Landroid/widget/TextView;

    .line 61
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_weather:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bka;->cZY:Landroid/widget/TextView;

    .line 62
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_weather_icon:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/bka;->cZZ:Landroid/widget/ImageView;

    .line 63
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_weather_bg:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ldef/bka;->daa:Landroid/widget/ImageView;

    return-void
.end method

.method public c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 103
    iget-object v0, p0, Ldef/bka;->cZT:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 104
    iget-object v0, p0, Ldef/bka;->cZT:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    :cond_0
    iget-object p1, p0, Ldef/bka;->cZU:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    .line 107
    iget-object p1, p0, Ldef/bka;->cZU:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    :cond_1
    iget-object p1, p0, Ldef/bka;->cZV:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    .line 110
    iget-object p1, p0, Ldef/bka;->cZV:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 112
    :cond_2
    invoke-direct {p0}, Ldef/bka;->avF()V

    return-void
.end method

.method public getLayoutId()I
    .locals 1

    .line 50
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$l;->widget_weather_time:I

    return v0
.end method

.method public setCity(Ljava/lang/String;)V
    .locals 1

    .line 91
    iget-object v0, p0, Ldef/bka;->cZX:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 92
    iget-object v0, p0, Ldef/bka;->cZX:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
