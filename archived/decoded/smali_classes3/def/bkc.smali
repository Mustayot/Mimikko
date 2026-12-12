.class public Ldef/bkc;
.super Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;
.source "StationBoardWeatherTimePlugin.java"

# interfaces
.implements Ldef/bkf$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b<",
        "Ldef/bki;",
        ">;",
        "Ldef/bkf$a;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "StationBoardWeatherTime"

.field private static final cLm:J = 0x3e8L


# instance fields
.field private dac:Landroid/widget/TextView;

.field private dad:Landroid/widget/TextView;

.field private dae:Landroid/widget/TextView;

.field private daf:Landroid/widget/TextView;

.field private dag:Landroid/view/View;

.field private dah:Landroid/view/View;

.field private dai:Landroid/widget/ImageView;

.field private daj:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

.field private dak:Lcom/airbnb/lottie/LottieAnimationView;

.field private dal:Lcom/airbnb/lottie/LottieAnimationView;

.field private dam:Landroid/view/View;

.field private dan:Landroid/graphics/drawable/Drawable;

.field private dao:I

.field private dap:Z

.field daq:Ljava/lang/Runnable;

.field private mColor:I

.field private mDialog:Landroid/app/Dialog;

.field private mResources:Landroid/content/res/Resources;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;-><init>(Landroid/content/Context;)V

    .line 355
    new-instance p1, Ldef/-$$Lambda$bkc$Uud13edllQYvChMKqjaZD_RtqEA;

    invoke-direct {p1, p0}, Ldef/-$$Lambda$bkc$Uud13edllQYvChMKqjaZD_RtqEA;-><init>(Ldef/bkc;)V

    iput-object p1, p0, Ldef/bkc;->daq:Ljava/lang/Runnable;

    return-void
.end method

.method private a(ILjava/lang/String;I)Ljava/lang/CharSequence;
    .locals 5

    .line 218
    invoke-virtual {p0}, Ldef/bkc;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p3}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    .line 219
    iget-object v0, p0, Ldef/bkc;->mResources:Landroid/content/res/Resources;

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$f;->white:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-static {p3, v0}, Ldef/bhs;->c(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    .line 220
    iget v0, p0, Ldef/bkc;->dao:I

    iget v1, p0, Ldef/bkc;->dao:I

    const/4 v2, 0x0

    invoke-virtual {p3, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 221
    iget-object v0, p0, Ldef/bkc;->mResources:Landroid/content/res/Resources;

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->weather_format_station_board_after_today:I

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Ldef/bkc;->mResources:Landroid/content/res/Resources;

    .line 222
    invoke-virtual {v4, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v2

    const/4 p1, 0x1

    aput-object p2, v3, p1

    .line 221
    invoke-virtual {v0, v1, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 223
    new-instance p2, Ldef/-$$Lambda$bkc$Nh0J5wvPnV_e4kwW3DEpPteW-Cw;

    invoke-direct {p2, p3}, Ldef/-$$Lambda$bkc$Nh0J5wvPnV_e4kwW3DEpPteW-Cw;-><init>(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1, p2}, Ldef/bho;->a(Ljava/lang/String;Ldef/bho$a;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method private static synthetic a(Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    .line 223
    new-instance p1, Ldef/bjk;

    invoke-direct {p1, p0}, Ldef/bjk;-><init>(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 154
    invoke-virtual {p0}, Ldef/bkc;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 155
    invoke-virtual {p0}, Ldef/bkc;->awd()Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    move-result-object v1

    .line 154
    invoke-virtual {p1, v0, p0, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    return-void
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 0

    .line 132
    iget-object p1, p0, Ldef/bkc;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast p1, Ldef/bki;

    invoke-virtual {p1}, Ldef/bki;->awj()Z

    move-result p1

    if-nez p1, :cond_0

    .line 133
    invoke-direct {p0}, Ldef/bkc;->acg()V

    return-void

    .line 136
    :cond_0
    iget-object p1, p0, Ldef/bkc;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast p1, Ldef/bki;

    invoke-virtual {p1}, Ldef/bki;->awf()V

    return-void
.end method

.method private synthetic aP(Landroid/view/View;)V
    .locals 2

    .line 144
    iget-object p1, p0, Ldef/bkc;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast p1, Ldef/bki;

    invoke-virtual {p1}, Ldef/bki;->awj()Z

    move-result p1

    if-nez p1, :cond_0

    .line 145
    invoke-direct {p0}, Ldef/bkc;->acg()V

    return-void

    .line 148
    :cond_0
    iget-object p1, p0, Ldef/bkc;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast p1, Ldef/bki;

    invoke-virtual {p1}, Ldef/bki;->awi()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 150
    invoke-virtual {p0}, Ldef/bkc;->refresh()V

    goto :goto_0

    .line 152
    :cond_1
    iget-object p1, p0, Ldef/bkc;->daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Ldef/-$$Lambda$bkc$xso4kFqUk5YvdNocYSXNb-UYwd4;->INSTANCE:Ldef/-$$Lambda$bkc$xso4kFqUk5YvdNocYSXNb-UYwd4;

    .line 153
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bkc$g2kDwxV5v5ejOOoevIeF9QM0LB4;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bkc$g2kDwxV5v5ejOOoevIeF9QM0LB4;-><init>(Ldef/bkc;)V

    sget-object v1, Ldef/-$$Lambda$bkc$7UgtVHRxtmSDpfjA80U8lxKVrSo;->INSTANCE:Ldef/-$$Lambda$bkc$7UgtVHRxtmSDpfjA80U8lxKVrSo;

    .line 154
    invoke-virtual {p1, v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    :goto_0
    return-void
.end method

.method private synthetic aT(Landroid/view/View;)V
    .locals 0

    .line 141
    iget-object p1, p0, Ldef/bkc;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast p1, Ldef/bki;

    invoke-virtual {p1}, Ldef/bki;->awg()V

    return-void
.end method

.method private synthetic aU(Landroid/view/View;)V
    .locals 0

    .line 139
    iget-object p1, p0, Ldef/bkc;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast p1, Ldef/bki;

    invoke-virtual {p1}, Ldef/bki;->awg()V

    return-void
.end method

.method private acg()V
    .locals 3

    .line 162
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/store/shopcenter"

    .line 163
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "WhichPage"

    const-string v2, "Vip"

    .line 164
    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    .line 165
    invoke-virtual {p0}, Ldef/bkc;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic avI()V
    .locals 1

    const/4 v0, 0x0

    .line 356
    invoke-virtual {p0, v0}, Ldef/bkc;->eV(Z)V

    .line 357
    iget-object v0, p0, Ldef/bkc;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast v0, Ldef/bki;

    invoke-virtual {v0}, Ldef/bki;->awh()V

    return-void
.end method

.method private synthetic avJ()V
    .locals 1

    .line 198
    iget-object v0, p0, Ldef/bkc;->itemView:Landroid/view/View;

    invoke-static {v0}, Ldef/bkk;->cm(Landroid/view/View;)V

    return-void
.end method

.method private static synthetic b(Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private synthetic bI(Landroid/view/View;)V
    .locals 0

    .line 130
    iget-object p1, p0, Ldef/bkc;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    check-cast p1, Ldef/bki;

    invoke-virtual {p1}, Ldef/bki;->awe()V

    return-void
.end method

.method private synthetic d(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 308
    invoke-direct {p0, p1}, Ldef/bkc;->eT(Z)V

    const/4 p1, 0x1

    .line 309
    invoke-direct {p0, p1}, Ldef/bkc;->eU(Z)V

    const/4 p1, 0x0

    .line 310
    iput-object p1, p0, Ldef/bkc;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private eT(Z)V
    .locals 2

    .line 332
    iget-object v0, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    if-nez v0, :cond_0

    return-void

    .line 335
    :cond_0
    iget-object v0, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz p1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setVisibility(I)V

    if-nez p1, :cond_2

    .line 336
    iget-object p1, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->isAnimating()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 337
    iget-object p1, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->bh()V

    .line 338
    iget-object p1, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    return-void
.end method

.method private eU(Z)V
    .locals 1

    .line 343
    iget-object v0, p0, Ldef/bkc;->dam:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 346
    :cond_0
    iget-object v0, p0, Ldef/bkc;->dam:Landroid/view/View;

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public static synthetic lambda$7UgtVHRxtmSDpfjA80U8lxKVrSo(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Ldef/bkc;->u(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$AfQ3cKWleSHXBVyj5bO_QJtm9cg(Ldef/bkc;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkc;->aP(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$Dv95BTPc7cenGJ3eykAhNc1epAY(Ldef/bkc;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkc;->u(Ljava/lang/CharSequence;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$EqRyyZegaqFe2pidkavqaT5CBFM(Ldef/bkc;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkc;->d(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$Nh0J5wvPnV_e4kwW3DEpPteW-Cw(Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1}, Ldef/bkc;->a(Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$Uud13edllQYvChMKqjaZD_RtqEA(Ldef/bkc;)V
    .locals 0

    invoke-direct {p0}, Ldef/bkc;->avI()V

    return-void
.end method

.method public static synthetic lambda$WCuYIsnRettl6Rl9Gsu7wTFwr7I(Ldef/bkc;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkc;->bI(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$XCfiSEuhL4C2pgmvjOSYYgtijq4(Ldef/bkc;)V
    .locals 0

    invoke-direct {p0}, Ldef/bkc;->avJ()V

    return-void
.end method

.method public static synthetic lambda$g2kDwxV5v5ejOOoevIeF9QM0LB4(Ldef/bkc;Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkc;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;)V

    return-void
.end method

.method public static synthetic lambda$i4pEcHEUmG7aE7cdc8e-txP8Vdk(Ldef/bkc;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkc;->aT(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$kklBMh-RTkVQPd162owlqDqxY7w(Ldef/bkc;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkc;->aL(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$wzzpUhXzZxpwmYLVoTBoEYjHhA8(Ldef/bkc;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bkc;->aU(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$xso4kFqUk5YvdNocYSXNb-UYwd4(Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;)Z
    .locals 0

    invoke-static {p0}, Ldef/bkc;->b(Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;)Z

    move-result p0

    return p0
.end method

.method private synthetic u(Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 1

    .line 192
    new-instance p1, Ldef/bjk;

    iget-object v0, p0, Ldef/bkc;->dan:Landroid/graphics/drawable/Drawable;

    invoke-direct {p1, v0}, Ldef/bjk;-><init>(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private static synthetic u(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 156
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public D(Ljava/lang/String;I)V
    .locals 2

    .line 205
    iget-object v0, p0, Ldef/bkc;->dad:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 206
    iget-object v0, p0, Ldef/bkc;->dad:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->tomorrow:I

    invoke-direct {p0, v1, p1, p2}, Ldef/bkc;->a(ILjava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public E(Ljava/lang/String;I)V
    .locals 2

    .line 212
    iget-object v0, p0, Ldef/bkc;->dae:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 213
    iget-object v0, p0, Ldef/bkc;->dae:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->after_tomorrow:I

    invoke-direct {p0, v1, p1, p2}, Ldef/bkc;->a(ILjava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public H(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 277
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    if-nez v0, :cond_0

    return-void

    .line 280
    :cond_0
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eqz p4, :cond_1

    .line 187
    iget-object p2, p0, Ldef/bkc;->mResources:Landroid/content/res/Resources;

    sget p3, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->weather_format_station_board_today_error:I

    new-array v3, v2, [Ljava/lang/Object;

    aput-object p1, v3, v0

    iget-object p1, p0, Ldef/bkc;->mResources:Landroid/content/res/Resources;

    if-eq p4, v2, :cond_0

    sget p4, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->weather_request_error:I

    goto :goto_0

    :cond_0
    sget p4, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->weather_request_disable:I

    .line 189
    :goto_0
    invoke-virtual {p1, p4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v1

    .line 188
    invoke-virtual {p2, p3, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    iget-object p4, p0, Ldef/bkc;->mResources:Landroid/content/res/Resources;

    sget v3, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->weather_format_station_board_today:I

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v0

    aput-object p2, v4, v1

    aput-object p3, v4, v2

    .line 191
    invoke-virtual {p4, v3, v4}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 192
    :goto_1
    new-instance p2, Ldef/-$$Lambda$bkc$Dv95BTPc7cenGJ3eykAhNc1epAY;

    invoke-direct {p2, p0}, Ldef/-$$Lambda$bkc$Dv95BTPc7cenGJ3eykAhNc1epAY;-><init>(Ldef/bkc;)V

    invoke-static {p1, p2}, Ldef/bho;->a(Ljava/lang/String;Ldef/bho$a;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    .line 194
    iget-object p2, p0, Ldef/bkc;->dac:Landroid/widget/TextView;

    if-eqz p2, :cond_2

    .line 195
    iget-object p2, p0, Ldef/bkc;->dac:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 197
    :cond_2
    iget-boolean p1, p0, Ldef/bkc;->dap:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Ldef/bkc;->itemView:Landroid/view/View;

    if-eqz p1, :cond_3

    .line 198
    iget-object p1, p0, Ldef/bkc;->itemView:Landroid/view/View;

    new-instance p2, Ldef/-$$Lambda$bkc$XCfiSEuhL4C2pgmvjOSYYgtijq4;

    invoke-direct {p2, p0}, Ldef/-$$Lambda$bkc$XCfiSEuhL4C2pgmvjOSYYgtijq4;-><init>(Ldef/bkc;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 200
    :cond_3
    iput-boolean v1, p0, Ldef/bkc;->dap:Z

    return-void
.end method

.method public aca()V
    .locals 4

    .line 105
    invoke-virtual {p0}, Ldef/bkc;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Ldef/bkc;->mResources:Landroid/content/res/Resources;

    .line 106
    iget-object v0, p0, Ldef/bkc;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->getColor()I

    move-result v0

    if-nez v0, :cond_0

    .line 107
    iget-object v0, p0, Ldef/bkc;->mResources:Landroid/content/res/Resources;

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$c;->Weather_Colors:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 108
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    array-length v2, v0

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 109
    aget-object v0, v0, v1

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ldef/bkc;->mColor:I

    .line 110
    iget-object v0, p0, Ldef/bkc;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    iget v1, p0, Ldef/bkc;->mColor:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->setColor(I)V

    .line 111
    invoke-static {}, Ldef/bkl;->awr()Ldef/bkl;

    move-result-object v0

    iget-object v1, p0, Ldef/bkc;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {v0, v1}, Ldef/bkl;->d(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    goto :goto_0

    .line 113
    :cond_0
    iget-object v0, p0, Ldef/bkc;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->getColor()I

    move-result v0

    iput v0, p0, Ldef/bkc;->mColor:I

    .line 115
    :goto_0
    iget-object v0, p0, Ldef/bkc;->dag:Landroid/view/View;

    iget v1, p0, Ldef/bkc;->mColor:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 118
    iget-object v0, p0, Ldef/bkc;->mResources:Landroid/content/res/Resources;

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->space_circle:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Ldef/bkc;->dan:Landroid/graphics/drawable/Drawable;

    .line 119
    iget-object v0, p0, Ldef/bkc;->dan:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Ldef/bkc;->context:Landroid/content/Context;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Ldef/bkc;->context:Landroid/content/Context;

    .line 120
    invoke-static {v3, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    .line 119
    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 122
    iget-object v0, p0, Ldef/bkc;->context:Landroid/content/Context;

    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Ldef/bkc;->dao:I

    .line 123
    iget-object v0, p0, Ldef/bkc;->dai:Landroid/widget/ImageView;

    iget v1, p0, Ldef/bkc;->mColor:I

    invoke-static {v0, v1}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 124
    iget-object v0, p0, Ldef/bkc;->dam:Landroid/view/View;

    iget v1, p0, Ldef/bkc;->mColor:I

    invoke-static {v0, v1}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 125
    invoke-virtual {p0, v3}, Ldef/bkc;->eS(Z)V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 130
    iget-object v0, p0, Ldef/bkc;->dai:Landroid/widget/ImageView;

    new-instance v1, Ldef/-$$Lambda$bkc$WCuYIsnRettl6Rl9Gsu7wTFwr7I;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bkc$WCuYIsnRettl6Rl9Gsu7wTFwr7I;-><init>(Ldef/bkc;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    new-instance v1, Ldef/-$$Lambda$bkc$kklBMh-RTkVQPd162owlqDqxY7w;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bkc$kklBMh-RTkVQPd162owlqDqxY7w;-><init>(Ldef/bkc;)V

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    iget-object v0, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    new-instance v1, Ldef/-$$Lambda$bkc$wzzpUhXzZxpwmYLVoTBoEYjHhA8;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bkc$wzzpUhXzZxpwmYLVoTBoEYjHhA8;-><init>(Ldef/bkc;)V

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    iget-object v0, p0, Ldef/bkc;->dam:Landroid/view/View;

    new-instance v1, Ldef/-$$Lambda$bkc$i4pEcHEUmG7aE7cdc8e-txP8Vdk;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bkc$i4pEcHEUmG7aE7cdc8e-txP8Vdk;-><init>(Ldef/bkc;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    iget-object v0, p0, Ldef/bkc;->dah:Landroid/view/View;

    new-instance v1, Ldef/-$$Lambda$bkc$AfQ3cKWleSHXBVyj5bO_QJtm9cg;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bkc$AfQ3cKWleSHXBVyj5bO_QJtm9cg;-><init>(Ldef/bkc;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public avC()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method

.method protected synthetic avD()Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;
    .locals 1

    .line 41
    invoke-virtual {p0}, Ldef/bkc;->avG()Ldef/bki;

    move-result-object v0

    return-object v0
.end method

.method protected avG()Ldef/bki;
    .locals 1

    .line 77
    new-instance v0, Ldef/bki;

    invoke-direct {v0}, Ldef/bki;-><init>()V

    return-object v0
.end method

.method public avH()V
    .locals 2

    .line 254
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    if-nez v0, :cond_0

    return-void

    .line 257
    :cond_0
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->isAnimating()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 258
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0}, Lcom/airbnb/lottie/LottieAnimationView;->bh()V

    .line 259
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 261
    :cond_1
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->i_mimikkoui_push:I

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setImageResource(I)V

    return-void
.end method

.method protected bG(Landroid/view/View;)V
    .locals 1

    .line 87
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->tv_weather_widget_today:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bkc;->dac:Landroid/widget/TextView;

    .line 88
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->tv_weather_widget_twm:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bkc;->dad:Landroid/widget/TextView;

    .line 89
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->tv_weather_widget_after_twm:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bkc;->dae:Landroid/widget/TextView;

    .line 90
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->layout_after_weather:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ldef/bkc;->dag:Landroid/view/View;

    .line 92
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->tv_weather_widget_date:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ldef/bkc;->daf:Landroid/widget/TextView;

    .line 94
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_voice_switch:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ldef/bkc;->dai:Landroid/widget/ImageView;

    .line 95
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->tv_weather_servant_voice:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

    iput-object v0, p0, Ldef/bkc;->daj:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

    .line 97
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_servant_animate:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/airbnb/lottie/LottieAnimationView;

    iput-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    .line 98
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_servant_birthday_star:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/airbnb/lottie/LottieAnimationView;

    iput-object v0, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    .line 99
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->iv_weather_birthday_wishes:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ldef/bkc;->dam:Landroid/view/View;

    .line 100
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$i;->widget_station_board:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Ldef/bkc;->dah:Landroid/view/View;

    return-void
.end method

.method public d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 179
    iget-object p2, p0, Ldef/bkc;->daf:Landroid/widget/TextView;

    if-eqz p2, :cond_0

    .line 180
    iget-object p2, p0, Ldef/bkc;->daf:Landroid/widget/TextView;

    iget-object v0, p0, Ldef/bkc;->mResources:Landroid/content/res/Resources;

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->weather_format_date_weekday:I

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p3, v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public e(JLjava/lang/String;)V
    .locals 3

    .line 236
    iget-object v0, p0, Ldef/bkc;->daj:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

    if-nez v0, :cond_0

    const-string p1, "StationBoardWeatherTime"

    const-string p2, " showServantVoiceWrite mFadeyTextView is null"

    .line 237
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 240
    :cond_0
    iget-object v0, p0, Ldef/bkc;->daj:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->isAnimating()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 241
    iget-object v0, p0, Ldef/bkc;->daj:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->setForceToShow(Z)V

    .line 244
    :cond_1
    invoke-virtual {p0, v1}, Ldef/bkc;->eV(Z)V

    .line 245
    iget-object v0, p0, Ldef/bkc;->daj:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

    invoke-virtual {v0, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object p3, p0, Ldef/bkc;->daj:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

    iget-object v0, p0, Ldef/bkc;->daq:Ljava/lang/Runnable;

    invoke-virtual {p3, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 248
    iget-object p3, p0, Ldef/bkc;->daj:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

    iget-object v0, p0, Ldef/bkc;->daq:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    add-long/2addr p1, v1

    invoke-virtual {p3, v0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public eQ(Z)V
    .locals 1

    .line 228
    iget-object v0, p0, Ldef/bkc;->dai:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 229
    iget-object v0, p0, Ldef/bkc;->dai:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    sget p1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ic_voice_off:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ic_voice_on:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method

.method public eR(Z)V
    .locals 1

    .line 297
    iget-object v0, p0, Ldef/bkc;->dag:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public eS(Z)V
    .locals 0

    .line 318
    invoke-direct {p0, p1}, Ldef/bkc;->eT(Z)V

    .line 319
    invoke-direct {p0, p1}, Ldef/bkc;->eU(Z)V

    return-void
.end method

.method public eV(Z)V
    .locals 4

    .line 350
    iget-object v0, p0, Ldef/bkc;->daj:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;->setVisibility(I)V

    .line 351
    iget-object v0, p0, Ldef/bkc;->dac:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const/16 v3, 0x8

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 352
    iget-object v0, p0, Ldef/bkc;->daf:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public g(Lcom/airbnb/lottie/f;)V
    .locals 2

    .line 266
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    if-nez v0, :cond_0

    return-void

    .line 269
    :cond_0
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setRepeatCount(I)V

    .line 270
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->o(Z)V

    .line 271
    iget-object v0, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->setComposition(Lcom/airbnb/lottie/f;)V

    .line 272
    iget-object p1, p0, Ldef/bkc;->dak:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->bd()V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 82
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$l;->widget_weather_time_station_board:I

    return v0
.end method

.method public h(Lcom/airbnb/lottie/f;)V
    .locals 3

    .line 285
    iget-object v0, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 288
    invoke-direct {p0, v0}, Ldef/bkc;->eT(Z)V

    .line 289
    iget-object v1, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Lcom/airbnb/lottie/LottieAnimationView;->setRepeatCount(I)V

    .line 290
    iget-object v1, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v1, v0}, Lcom/airbnb/lottie/LottieAnimationView;->o(Z)V

    .line 291
    iget-object v0, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->setComposition(Lcom/airbnb/lottie/f;)V

    .line 292
    iget-object p1, p0, Ldef/bkc;->dal:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->bd()V

    return-void
.end method

.method public iG(Ljava/lang/String;)V
    .locals 2

    .line 302
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/bkc;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->weather_birthday_wishes:I

    .line 303
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    .line 304
    invoke-virtual {v0, p1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->confirm:I

    const/4 v1, 0x0

    .line 305
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    const/4 v0, 0x1

    .line 306
    invoke-virtual {p1, v0}, Ldef/bfz$a;->eJ(Z)Ldef/bfz$a;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bkc$EqRyyZegaqFe2pidkavqaT5CBFM;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bkc$EqRyyZegaqFe2pidkavqaT5CBFM;-><init>(Ldef/bkc;)V

    .line 307
    invoke-virtual {p1, v0}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object p1

    .line 312
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Ldef/bkc;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 324
    iget-object v0, p0, Ldef/bkc;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 325
    iget-object v0, p0, Ldef/bkc;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 326
    iput-object v0, p0, Ldef/bkc;->mDialog:Landroid/app/Dialog;

    .line 328
    :cond_0
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->onViewDetachedFromWindow(Landroid/view/View;)V

    return-void
.end method

.method public setCity(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
