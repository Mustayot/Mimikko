.class public Ldef/bki;
.super Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/c;
.source "StationBoardWeatherTimePluginPresenter.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Ldef/bkf$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/c<",
        "Ldef/bkf$a;",
        ">;",
        "Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;",
        "Ldef/bkf$b;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "StationBoardWeatherTime"

.field private static final chk:Ljava/lang/String; = "mmn_"

.field private static final chl:Ljava/lang/String; = "nml_"

.field private static final chm:Z = true

.field private static final daS:Z = true

.field private static final daT:Ljava/lang/String; = "other"

.field private static final daU:Ljava/lang/String; = "ic_weather_servant.png"

.field private static final daV:Ljava/lang/String; = "ic_weather_servant_night.png"

.field private static final daW:Ljava/lang/String; = "lottie/weather_birthday_wish.json"

.field private static final daX:Ljava/lang/String; = "lottie/"

.field private static final daY:Ljava/lang/String; = "ll_"

.field private static final daZ:Ljava/lang/String; = "stop.json"

.field private static final dba:Ljava/lang/String; = "play.json"

.field private static final dbb:Ljava/lang/String; = "sleep.json"

.field private static final dbc:J = 0xbb8L


# instance fields
.field private cLr:Ljava/lang/String;

.field cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

.field private chq:Ljava/lang/String;

.field private dbd:Z

.field private dbe:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

.field private dbf:Z

.field private dbg:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;",
            ">;"
        }
    .end annotation
.end field

.field private dbh:Z

.field private dbi:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 88
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/c;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Ldef/bki;->dbd:Z

    const/4 v0, 0x0

    .line 77
    iput-object v0, p0, Ldef/bki;->dbe:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    .line 89
    const-class v0, Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-static {v0}, Ldef/ec;->k(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/servant_service/IServantService;

    iput-object v0, p0, Ldef/bki;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    return-void
.end method

.method static synthetic a(Ldef/bki;)Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;
    .locals 0

    .line 52
    iget-object p0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    return-object p0
.end method

.method private synthetic a(Ljava/io/FileInputStream;Lcom/airbnb/lottie/f;)V
    .locals 1

    .line 425
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0, p2}, Ldef/bkf$a;->g(Lcom/airbnb/lottie/f;)V

    .line 426
    invoke-static {p1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return-void
.end method

.method private awk()V
    .locals 2

    .line 440
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-nez v0, :cond_0

    return-void

    .line 443
    :cond_0
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-direct {p0}, Ldef/bki;->awq()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/bkf$a;->H(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private awl()V
    .locals 4

    .line 450
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asF()Z

    move-result v0

    const-string v1, "StationBoardWeatherTime"

    .line 451
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "doTimeChanged mIsSleepTime = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Ldef/bki;->dbf:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " isSleep = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    iget-boolean v1, p0, Ldef/bki;->dbf:Z

    if-ne v1, v0, :cond_0

    return-void

    .line 455
    :cond_0
    iput-boolean v0, p0, Ldef/bki;->dbf:Z

    .line 456
    invoke-virtual {p0, v0}, Ldef/bki;->eY(Z)V

    return-void
.end method

.method private awm()V
    .locals 5

    .line 477
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-nez v0, :cond_0

    const-string v0, "StationBoardWeatherTime"

    const-string v1, " mView == null"

    .line 478
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 482
    :cond_0
    iget-boolean v0, p0, Ldef/bki;->dbf:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 483
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0, v1}, Ldef/bkf$a;->eS(Z)V

    return-void

    .line 486
    :cond_1
    iget-object v0, p0, Ldef/bki;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    if-nez v0, :cond_2

    const-string v0, "StationBoardWeatherTime"

    const-string v1, " not find the weather plugin"

    .line 487
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 491
    :cond_2
    iget-object v0, p0, Ldef/bki;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->getCheckedTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ldef/bkm;->cI(J)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "StationBoardWeatherTime"

    const-string v1, " today checked birthday"

    .line 492
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 495
    :cond_3
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->fI(Landroid/content/Context;)Z

    move-result v0

    const-string v2, "StationBoardWeatherTime"

    .line 496
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " isBirthday = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_4

    .line 498
    invoke-direct {p0}, Ldef/bki;->awn()V

    goto :goto_0

    .line 500
    :cond_4
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0, v1}, Ldef/bkf$a;->eS(Z)V

    .line 502
    :goto_0
    iget-object v0, p0, Ldef/bki;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->setCheckedTime(J)V

    .line 503
    invoke-static {}, Ldef/bkl;->awr()Ldef/bkl;

    move-result-object v0

    iget-object v1, p0, Ldef/bki;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {v0, v1}, Ldef/bkl;->d(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    return-void
.end method

.method private awn()V
    .locals 2

    .line 510
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "lottie/weather_birthday_wish.json"

    invoke-static {v0, v1}, Lcom/airbnb/lottie/g;->l(Landroid/content/Context;Ljava/lang/String;)Lcom/airbnb/lottie/n;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bki$r3UOtxU54bjFzTxGliTWu_QHQNw;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$bki$r3UOtxU54bjFzTxGliTWu_QHQNw;-><init>(Ldef/bki;)V

    .line 512
    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/n;->a(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    return-void
.end method

.method private awo()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x2

    .line 531
    new-array v0, v0, [Ljava/lang/String;

    iget-object v1, p0, Ldef/bki;->dbi:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "sleep.json"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 532
    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "StationBoardWeatherTime"

    .line 533
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " getServantSleepFilePath use servant package resource path "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 537
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldef/bki;->chq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "sleep.json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private awp()Ljava/lang/String;
    .locals 3

    .line 544
    iget-object v0, p0, Ldef/bki;->cLr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x322189c0

    if-eq v1, v2, :cond_1

    const v2, 0x4b47cd2c    # 1.3094188E7f

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "53c25331-0229-4ac8-b2a6-62fece518a6c"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const-string v1, "c5c7026d-fc46-4972-81f6-ceb4978b691d"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    const-string v0, "mmn_"

    return-object v0

    :pswitch_0
    const-string v0, "ll_"

    return-object v0

    :pswitch_1
    const-string v0, "nml_"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private awq()Landroid/graphics/drawable/Drawable;
    .locals 6

    const/4 v0, 0x2

    .line 559
    new-array v0, v0, [Ljava/lang/String;

    iget-object v1, p0, Ldef/bki;->dbi:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-boolean v1, p0, Ldef/bki;->dbf:Z

    if-eqz v1, :cond_0

    const-string v1, "ic_weather_servant_night.png"

    goto :goto_0

    :cond_0
    const-string v1, "ic_weather_servant.png"

    :goto_0
    const/4 v3, 0x1

    aput-object v1, v0, v3

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 561
    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 562
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v2, "StationBoardWeatherTime"

    .line 563
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " getServantImage use servant package resource path "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v2, Ldef/bkf$a;

    invoke-interface {v2}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    :cond_1
    const-string v0, "StationBoardWeatherTime"

    const-string v1, " getServantImage use local drawable resource"

    .line 567
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    iget-object v0, p0, Ldef/bki;->cLr:Ljava/lang/String;

    const/4 v1, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v5, -0x322189c0

    if-eq v4, v5, :cond_3

    const v2, 0x4b47cd2c    # 1.3094188E7f

    if-eq v4, v2, :cond_2

    goto :goto_1

    :cond_2
    const-string v2, "53c25331-0229-4ac8-b2a6-62fece518a6c"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    const-string v3, "c5c7026d-fc46-4972-81f6-ceb4978b691d"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v1, 0x0

    :cond_4
    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 577
    iget-boolean v0, p0, Ldef/bki;->dbf:Z

    if-eqz v0, :cond_7

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ic_weather_servant_mmn_night:I

    goto :goto_2

    .line 574
    :pswitch_0
    iget-boolean v0, p0, Ldef/bki;->dbf:Z

    if-eqz v0, :cond_5

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ic_weather_servant_ll_night:I

    goto :goto_2

    :cond_5
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ic_weather_servant_ll:I

    goto :goto_2

    .line 571
    :pswitch_1
    iget-boolean v0, p0, Ldef/bki;->dbf:Z

    if-eqz v0, :cond_6

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ic_weather_servant_nml_night:I

    goto :goto_2

    :cond_6
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ic_weather_servant_nml:I

    goto :goto_2

    .line 577
    :cond_7
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ic_weather_servant_mmn:I

    .line 580
    :goto_2
    iget-object v1, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v1, Ldef/bkf$a;

    invoke-interface {v1}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private c(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 5

    .line 393
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundStr()Ljava/lang/String;

    move-result-object v0

    .line 394
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "StationBoardWeatherTime"

    .line 395
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " onTease action name = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " soundStr = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    iget-object v2, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-eqz v2, :cond_0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 398
    iget-object v2, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v2, Ldef/bkf$a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getDurMsec()I

    move-result p1

    int-to-long v3, p1

    invoke-interface {v2, v3, v4, v0}, Ldef/bkf$a;->e(JLjava/lang/String;)V

    const/4 p1, 0x0

    .line 399
    invoke-direct {p0, p1}, Ldef/bki;->eX(Z)V

    .line 400
    invoke-static {v1}, Ldef/beo;->hQ(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 401
    iget-object p1, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast p1, Ldef/bkf$a;

    invoke-interface {p1, v0}, Ldef/bkf$a;->iG(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private eX(Z)V
    .locals 3

    xor-int/lit8 p1, p1, 0x1

    .line 410
    invoke-direct {p0, p1}, Ldef/bki;->eZ(Z)Ljava/lang/String;

    move-result-object p1

    .line 411
    iget-boolean v0, p0, Ldef/bki;->dbf:Z

    if-eqz v0, :cond_0

    .line 412
    invoke-direct {p0}, Ldef/bki;->awo()Ljava/lang/String;

    move-result-object p1

    :cond_0
    const-string v0, "StationBoardWeatherTime"

    .line 414
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " changePlayAnimate filePath = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "lottie/"

    .line 415
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "StationBoardWeatherTime"

    const-string v1, " changePlayAnimate use lottie animate from asset "

    .line 416
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/airbnb/lottie/g;->l(Landroid/content/Context;Ljava/lang/String;)Lcom/airbnb/lottie/n;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bki$b3XJ3m4hmUbBpsggyFWUeiCQ8dg;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bki$b3XJ3m4hmUbBpsggyFWUeiCQ8dg;-><init>(Ldef/bki;)V

    .line 418
    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/n;->a(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    goto :goto_0

    :cond_1
    const-string v0, "StationBoardWeatherTime"

    const-string v1, " changePlayAnimate use lottie animate from url "

    .line 420
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 423
    invoke-static {v0, p1}, Lcom/airbnb/lottie/g;->a(Ljava/io/InputStream;Ljava/lang/String;)Lcom/airbnb/lottie/n;

    move-result-object p1

    new-instance v1, Ldef/-$$Lambda$bki$0fUENJD4iCrP6JVJ0V4THkzx_3E;

    invoke-direct {v1, p0, v0}, Ldef/-$$Lambda$bki$0fUENJD4iCrP6JVJ0V4THkzx_3E;-><init>(Ldef/bki;Ljava/io/FileInputStream;)V

    .line 424
    invoke-virtual {p1, v1}, Lcom/airbnb/lottie/n;->a(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 429
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    const-string v0, "StationBoardWeatherTime"

    const-string v1, " doChangeServantAnimate "

    .line 430
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private eZ(Z)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x2

    .line 520
    new-array v0, v0, [Ljava/lang/String;

    iget-object v1, p0, Ldef/bki;->dbi:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    if-eqz p1, :cond_0

    const-string v1, "play.json"

    goto :goto_0

    :cond_0
    const-string v1, "stop.json"

    :goto_0
    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 521
    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p1, "StationBoardWeatherTime"

    .line 522
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " getServantAnimateFilePath use servant package resource path "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 526
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldef/bki;->chq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2

    const-string p1, "play.json"

    goto :goto_1

    :cond_2
    const-string p1, "stop.json"

    :goto_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private hO(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "StationBoardWeatherTime"

    .line 599
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isWeatherAction action = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 600
    invoke-static {p1}, Ldef/beo;->hO(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 601
    invoke-static {p1}, Ldef/beo;->hP(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 602
    invoke-static {p1}, Ldef/beo;->hQ(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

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

.method private synthetic i(Lcom/airbnb/lottie/f;)V
    .locals 1

    .line 513
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0, p1}, Ldef/bkf$a;->h(Lcom/airbnb/lottie/f;)V

    return-void
.end method

.method private isMute()Z
    .locals 1

    .line 589
    iget-object v0, p0, Ldef/bki;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bki;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->isMute()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private synthetic j(Lcom/airbnb/lottie/f;)V
    .locals 1

    .line 418
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0, p1}, Ldef/bkf$a;->g(Lcom/airbnb/lottie/f;)V

    return-void
.end method

.method public static synthetic lambda$0fUENJD4iCrP6JVJ0V4THkzx_3E(Ldef/bki;Ljava/io/FileInputStream;Lcom/airbnb/lottie/f;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/bki;->a(Ljava/io/FileInputStream;Lcom/airbnb/lottie/f;)V

    return-void
.end method

.method public static synthetic lambda$b3XJ3m4hmUbBpsggyFWUeiCQ8dg(Ldef/bki;Lcom/airbnb/lottie/f;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bki;->j(Lcom/airbnb/lottie/f;)V

    return-void
.end method

.method public static synthetic lambda$r3UOtxU54bjFzTxGliTWu_QHQNw(Ldef/bki;Lcom/airbnb/lottie/f;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bki;->i(Lcom/airbnb/lottie/f;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;)V
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 136
    iget-object p2, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-eqz p2, :cond_4

    if-nez p1, :cond_0

    goto :goto_1

    .line 139
    :cond_0
    iget-boolean p2, p0, Ldef/bki;->dbh:Z

    if-nez p2, :cond_1

    return-void

    .line 143
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result p2

    .line 144
    iput-object p1, p0, Ldef/bki;->dbe:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    const p1, 0x186a1

    if-eq p2, p1, :cond_3

    const p1, 0x186a0

    if-ne p2, p1, :cond_2

    goto :goto_0

    :cond_2
    return-void

    .line 147
    :cond_3
    :goto_0
    iget-object p1, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast p1, Ldef/bkf$a;

    iget-object p2, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast p2, Ldef/bkf$a;

    invoke-interface {p2}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Ldef/bki;->daB:Ljava/lang/String;

    invoke-static {p2, v0}, Ldef/bkm;->ai(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-interface {p1, p2, v1, v1, v0}, Ldef/bkf$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method public bridge synthetic a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;)V
    .locals 0

    .line 52
    check-cast p1, Ldef/bkf$a;

    invoke-virtual {p0, p1}, Ldef/bki;->a(Ldef/bkf$a;)V

    return-void
.end method

.method public a(Ldef/bkf$a;)V
    .locals 2

    .line 94
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/c;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;)V

    .line 95
    invoke-interface {p1}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 96
    invoke-interface {p1}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 97
    iget-boolean v0, p0, Ldef/bki;->dbd:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 98
    iput-boolean v1, p0, Ldef/bki;->dbd:Z

    .line 99
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    .line 101
    :cond_0
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/bki;->iN(Ljava/lang/String;)V

    .line 102
    invoke-direct {p0}, Ldef/bki;->isMute()Z

    move-result v0

    invoke-interface {p1, v0}, Ldef/bkf$a;->eQ(Z)V

    .line 103
    invoke-virtual {p0, v1}, Ldef/bki;->eW(Z)V

    return-void
.end method

.method protected synthetic aV(Ljava/lang/Object;)V
    .locals 0

    .line 52
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Ldef/bki;->bj(Ljava/util/List;)V

    return-void
.end method

.method public synthetic ar(Ljava/lang/Object;)V
    .locals 0

    .line 52
    check-cast p1, Ldef/bkf$a;

    invoke-virtual {p0, p1}, Ldef/bki;->a(Ldef/bkf$a;)V

    return-void
.end method

.method protected avZ()Ljava/lang/String;
    .locals 1

    const-string v0, "yyyy\u5e74MM\u6708dd\u65e5"

    return-object v0
.end method

.method protected awa()I
    .locals 1

    .line 198
    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$q;->weather_station:I

    return v0
.end method

.method public awe()V
    .locals 2

    .line 242
    iget-object v0, p0, Ldef/bki;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-eqz v0, :cond_0

    .line 243
    iget-object v0, p0, Ldef/bki;->cgI:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-direct {p0}, Ldef/bki;->isMute()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->setMute(Z)V

    :cond_0
    return-void
.end method

.method public awf()V
    .locals 5

    .line 252
    iget-object v0, p0, Ldef/bki;->dbe:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-nez v0, :cond_0

    goto :goto_0

    .line 256
    :cond_0
    iget-boolean v0, p0, Ldef/bki;->dbf:Z

    if-eqz v0, :cond_1

    .line 257
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    const-wide/16 v1, 0xbb8

    iget-object v3, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v3, Ldef/bkf$a;

    .line 258
    invoke-interface {v3}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->weather_servant_sleep_voice:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 257
    invoke-interface {v0, v1, v2, v3}, Ldef/bkf$a;->e(JLjava/lang/String;)V

    return-void

    .line 261
    :cond_1
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ldef/bki;->dbe:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result v1

    invoke-static {v0, v1}, Ldef/bkm;->O(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 262
    invoke-virtual {p0, v0}, Ldef/bki;->iM(Ljava/lang/String;)V

    return-void

    :cond_2
    :goto_0
    const-string v0, "StationBoardWeatherTime"

    const-string v1, "doPlaySound mWeatherItem == null || mView == null"

    .line 253
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public awg()V
    .locals 1

    const-string v0, "birthday"

    .line 267
    invoke-virtual {p0, v0}, Ldef/bki;->iM(Ljava/lang/String;)V

    return-void
.end method

.method public awh()V
    .locals 1

    const/4 v0, 0x1

    .line 293
    invoke-direct {p0, v0}, Ldef/bki;->eX(Z)V

    return-void
.end method

.method public awi()Z
    .locals 2

    .line 303
    iget-boolean v0, p0, Ldef/bki;->daA:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/bki;->dbe:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bki;->dbe:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    .line 304
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result v0

    const v1, 0x186a1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Ldef/bki;->dbe:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    .line 305
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result v0

    const v1, 0x186a0

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public awj()Z
    .locals 1

    .line 311
    iget-boolean v0, p0, Ldef/bki;->dbh:Z

    return v0
.end method

.method protected bj(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_8

    .line 160
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 163
    :cond_0
    iput-object p1, p0, Ldef/bki;->dbg:Ljava/util/List;

    .line 164
    iget-boolean v0, p0, Ldef/bki;->dbh:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 167
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_7

    .line 168
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;

    .line 169
    iget-object v3, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v3, Ldef/bkf$a;

    invoke-interface {v3}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->weather_temperature:I

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    .line 170
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->getTemp()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v0

    invoke-virtual {v3, v4, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 171
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->getWeather()Ljava/lang/String;

    move-result-object v4

    .line 172
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->getImg()I

    move-result v2

    invoke-virtual {p0, v2}, Ldef/bki;->op(I)Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    move-result-object v2

    if-nez v1, :cond_2

    .line 175
    iput-object v2, p0, Ldef/bki;->dbe:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    .line 176
    iget-object v2, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v2, Ldef/bkf$a;

    iget-object v5, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v5, Ldef/bkf$a;

    invoke-interface {v5}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Ldef/bki;->daB:Ljava/lang/String;

    invoke-static {v5, v6}, Ldef/bkm;->ai(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5, v3, v4, v0}, Ldef/bkf$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_1

    :cond_2
    const/4 v4, -0x1

    if-ne v1, v5, :cond_4

    .line 180
    iget-object v5, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v5, Ldef/bkf$a;

    if-eqz v2, :cond_3

    .line 181
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getIcon()I

    move-result v4

    .line 180
    :cond_3
    invoke-interface {v5, v3, v4}, Ldef/bkf$a;->D(Ljava/lang/String;I)V

    goto :goto_1

    :cond_4
    const/4 v5, 0x2

    if-ne v1, v5, :cond_6

    .line 184
    iget-object v5, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v5, Ldef/bkf$a;

    if-eqz v2, :cond_5

    .line 185
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getIcon()I

    move-result v4

    .line 184
    :cond_5
    invoke-interface {v5, v3, v4}, Ldef/bkf$a;->E(Ljava/lang/String;I)V

    :cond_6
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_7
    return-void

    :cond_8
    :goto_2
    return-void
.end method

.method protected c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const-string v0, "StationBoardWeatherTime"

    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onUpdateWidgetDateTime time = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " date =  week= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 122
    sget v1, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->dateformat_date_week_day:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p3, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 123
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0, p2, p1, p3}, Ldef/bkf$a;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    invoke-direct {p0}, Ldef/bki;->awl()V

    .line 125
    invoke-direct {p0}, Ldef/bki;->awm()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public d(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 2
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30022
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    if-eqz p1, :cond_3

    .line 322
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 323
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSrc()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v1, Ldef/bkf$a;

    invoke-interface {v1}, Ldef/bkf$a;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 324
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldef/bki;->hO(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 327
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundStr()Ljava/lang/String;

    move-result-object v0

    .line 328
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->isSoundExist()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 332
    :cond_1
    invoke-direct {p0, p1}, Ldef/bki;->c(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    return-void

    .line 329
    :cond_2
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyServantTease invalide sound "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bjm;->d(Ljava/lang/String;)V

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public eW(Z)V
    .locals 3
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30007
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 378
    invoke-static {}, Lcom/mimikko/common/b;->Xo()Z

    move-result p1

    iput-boolean p1, p0, Ldef/bki;->dbh:Z

    const-string p1, "StationBoardWeatherTime"

    .line 379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onVipStatusChanged: isVip="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mimikko/common/b;->Xo()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 380
    iget-object p1, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast p1, Ldef/bkf$a;

    iget-boolean v0, p0, Ldef/bki;->dbh:Z

    invoke-interface {p1, v0}, Ldef/bkf$a;->eR(Z)V

    .line 381
    iget-boolean p1, p0, Ldef/bki;->dbh:Z

    if-nez p1, :cond_0

    .line 382
    iget-object p1, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast p1, Ldef/bkf$a;

    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ldef/bki;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->getData()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bkm;->ai(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-interface {p1, v0, v2, v2, v1}, Ldef/bkf$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 385
    :cond_0
    iget-object p1, p0, Ldef/bki;->dbg:Ljava/util/List;

    invoke-virtual {p0, p1}, Ldef/bki;->bj(Ljava/util/List;)V

    :goto_0
    return-void
.end method

.method protected eY(Z)V
    .locals 3

    const-string v0, "StationBoardWeatherTime"

    .line 460
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onTimeChangedAction isSleep = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 461
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 465
    invoke-direct {p0, v0}, Ldef/bki;->eX(Z)V

    .line 466
    invoke-direct {p0}, Ldef/bki;->awk()V

    goto :goto_0

    .line 468
    :cond_1
    invoke-direct {p0, v0}, Ldef/bki;->eX(Z)V

    .line 469
    invoke-direct {p0}, Ldef/bki;->awk()V

    :goto_0
    return-void
.end method

.method public iM(Ljava/lang/String;)V
    .locals 4

    const-string v0, "StationBoardWeatherTime"

    .line 277
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " doPlaySound action = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-nez v0, :cond_0

    return-void

    .line 281
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Ldef/bki;->hO(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldef/bki;->dbf:Z

    if-nez v0, :cond_1

    .line 282
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    .line 283
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v1

    const/4 v2, 0x1

    iget-object v3, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v3, Ldef/bkf$a;

    .line 284
    invoke-interface {v3}, Ldef/bkf$a;->getTag()Ljava/lang/String;

    move-result-object v3

    .line 282
    invoke-static {v0, p1, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->doOrder(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;)V

    :cond_1
    return-void
.end method

.method public iN(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30023
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 342
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 345
    iget-object p1, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast p1, Ldef/bkf$a;

    invoke-interface {p1}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/bki;->cLr:Ljava/lang/String;

    const/4 p1, 0x2

    .line 346
    new-array p1, p1, [Ljava/lang/String;

    const/4 v0, 0x0

    iget-object v1, p0, Ldef/bki;->cLr:Ljava/lang/String;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->hS(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    const-string v0, "other"

    const/4 v1, 0x1

    aput-object v0, p1, v1

    invoke-static {p1}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/bki;->dbi:Ljava/lang/String;

    .line 347
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "lottie/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ldef/bki;->awp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/bki;->chq:Ljava/lang/String;

    .line 348
    invoke-direct {p0}, Ldef/bki;->awk()V

    .line 349
    invoke-direct {p0, v1}, Ldef/bki;->eX(Z)V

    return-void

    :cond_0
    return-void
.end method

.method public iO(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30027
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 354
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string p1, "StationBoardWeatherTime"

    const-string v0, "onNoWeatherItems: "

    .line 357
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 358
    new-instance p1, Ldef/bfz$a;

    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$h;->ic_prompt_download_100dp:I

    .line 359
    invoke-virtual {p1, v0}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->weather_tip_upgrade_servant_voice_data:I

    .line 360
    invoke-virtual {p1, v0}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object p1

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 361
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    const v0, 0x104000a

    new-instance v1, Ldef/bki$1;

    invoke-direct {v1, p0}, Ldef/bki$1;-><init>(Ldef/bki;)V

    .line 362
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 367
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 213
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 214
    iget-object v0, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast v0, Ldef/bkf$a;

    invoke-interface {v0}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 215
    invoke-super {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/c;->onDestroy()V

    .line 216
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 217
    iput-boolean v0, p0, Ldef/bki;->dbd:Z

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2

    const-string p1, "StationBoardWeatherTime"

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " onSharedPreferenceChanged key = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    iget-object p1, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string p1, "key_servant_mute"

    .line 226
    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 227
    iget-object p1, p0, Ldef/bki;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    check-cast p1, Ldef/bkf$a;

    invoke-direct {p0}, Ldef/bki;->isMute()Z

    move-result p2

    invoke-interface {p1, p2}, Ldef/bkf$a;->eQ(Z)V

    goto :goto_0

    :cond_1
    const-string p1, "key_birthday"

    .line 228
    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 229
    iget-object p1, p0, Ldef/bki;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    if-eqz p1, :cond_2

    .line 230
    iget-object p1, p0, Ldef/bki;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->setCheckedTime(J)V

    .line 231
    invoke-static {}, Ldef/bkl;->awr()Ldef/bkl;

    move-result-object p1

    iget-object p2, p0, Ldef/bki;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {p1, p2}, Ldef/bkl;->d(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    .line 232
    invoke-direct {p0}, Ldef/bki;->awm()V

    :cond_2
    :goto_0
    return-void
.end method
