.class public abstract Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;
.super Ljava/lang/Object;
.source "AbsWeatherPluginPresenter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$TimeUpdateReceiver;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V::",
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;",
        "T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$a<",
        "TV;>;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AbsWeatherPluginPresenter"


# instance fields
.field private AJ:Landroid/content/BroadcastReceiver;

.field private volatile cKW:Z

.field private cxG:Ljava/util/Calendar;

.field protected volatile daA:Z

.field protected daB:Ljava/lang/String;

.field private daC:Ljava/lang/String;

.field private daD:Ljava/text/SimpleDateFormat;

.field private daE:Ljava/text/SimpleDateFormat;

.field protected daF:[I

.field protected daG:Z

.field private daH:J

.field protected dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field

.field protected das:Lio/reactivex/disposables/CompositeDisposable;

.field protected dat:Ldef/bjx;

.field private dau:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "TT;>;"
        }
    .end annotation
.end field

.field private dav:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

.field private dax:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;",
            ">;"
        }
    .end annotation
.end field

.field protected volatile daz:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->das:Lio/reactivex/disposables/CompositeDisposable;

    .line 64
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dax:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 66
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daz:Z

    .line 67
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daA:Z

    .line 68
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->cKW:Z

    .line 73
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->cxG:Ljava/util/Calendar;

    .line 74
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "HH:mm"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daD:Ljava/text/SimpleDateFormat;

    .line 75
    new-instance v1, Ljava/text/SimpleDateFormat;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avZ()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daE:Ljava/text/SimpleDateFormat;

    const/4 v1, 0x7

    .line 76
    new-array v1, v1, [I

    sget v2, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->sunday:I

    aput v2, v1, v0

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->monday:I

    const/4 v2, 0x1

    aput v0, v1, v2

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->tuesday:I

    const/4 v3, 0x2

    aput v0, v1, v3

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->wednesday:I

    const/4 v3, 0x3

    aput v0, v1, v3

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->thursday:I

    const/4 v3, 0x4

    aput v0, v1, v3

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->friday:I

    const/4 v3, 0x5

    aput v0, v1, v3

    sget v0, Lcom/mimikko/mimikkoui/weather_widget_feature/b$n;->saturday:I

    const/4 v3, 0x6

    aput v0, v1, v3

    iput-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daF:[I

    .line 79
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daG:Z

    const-wide/high16 v0, -0x8000000000000000L

    .line 80
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daH:J

    .line 81
    new-instance v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$TimeUpdateReceiver;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$TimeUpdateReceiver;-><init>(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->AJ:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daC:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avP()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Landroid/content/Context;Z)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->p(Landroid/content/Context;Z)V

    return-void
.end method

.method private adY()V
    .locals 3

    const-string v0, "AbsWeatherPluginPresenter"

    const-string v1, "register"

    .line 341
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.TIME_TICK"

    .line 343
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    .line 344
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIME_SET"

    .line 345
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 346
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 347
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    const-string v1, "android.os.action.DEVICE_IDLE_MODE_CHANGED"

    .line 348
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 350
    :cond_0
    invoke-static {}, Ldef/bgp;->afV()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "com.mimikko.action.FORCE_REFRESH_WEATHER"

    .line 351
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 353
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 355
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.mimikko.action.WIDGET_RESUME_ACTION"

    .line 356
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 357
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method private avO()V
    .locals 2

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->das:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    .line 162
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daB:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->iH(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avQ()Lcom/mimikko/common/network/c;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    .line 163
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daH:J

    return-void
.end method

.method private avP()V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->das:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daC:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->iI(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avR()Lcom/mimikko/common/network/c;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    .line 176
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daH:J

    return-void
.end method

.method private avQ()Lcom/mimikko/common/network/c;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/mimikko/common/network/c<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 182
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 183
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dav:Lcom/mimikko/common/network/c;

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 184
    new-instance v1, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$1;-><init>(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dav:Lcom/mimikko/common/network/c;

    .line 214
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dav:Lcom/mimikko/common/network/c;

    return-object v0
.end method

.method private avR()Lcom/mimikko/common/network/c;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/mimikko/common/network/c<",
            "TT;>;"
        }
    .end annotation

    .line 218
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 219
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dau:Lcom/mimikko/common/network/c;

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 220
    new-instance v1, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter$2;-><init>(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dau:Lcom/mimikko/common/network/c;

    .line 263
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dau:Lcom/mimikko/common/network/c;

    return-object v0
.end method

.method private avS()V
    .locals 4

    .line 269
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dax:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "parseWeatherItem"

    .line 270
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 271
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->awa()I

    move-result v1

    invoke-static {v0, v1}, Ldef/bkm;->P(Landroid/content/Context;I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 273
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    .line 274
    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dax:Landroid/util/SparseArray;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getId()I

    move-result v3

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    const-string v0, "parseWeatherItem"

    .line 277
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private avW()V
    .locals 3

    const-string v0, "AbsWeatherPluginPresenter"

    const-string v1, "unregister"

    .line 361
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 364
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "AbsWeatherPluginPresenter"

    const-string v2, "unregisterReceiver: "

    .line 366
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private avY()Z
    .locals 3

    .line 383
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 386
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daB:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->getData()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 389
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->getData()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daB:Ljava/lang/String;

    .line 390
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daB:Ljava/lang/String;

    invoke-static {v0, v1}, Ldef/bkm;->ai(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->iK(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;)Ljava/util/Calendar;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->cxG:Ljava/util/Calendar;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;)Ljava/text/SimpleDateFormat;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daD:Ljava/text/SimpleDateFormat;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;)Ljava/text/SimpleDateFormat;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daE:Ljava/text/SimpleDateFormat;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;)J
    .locals 2

    .line 51
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daH:J

    return-wide v0
.end method

.method private final p(Landroid/content/Context;Z)V
    .locals 0

    if-eqz p2, :cond_0

    const p1, 0x186a0

    goto :goto_0

    :cond_0
    const p1, 0x186a1

    .line 376
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->op(I)Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 378
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avX()Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;)V

    :cond_1
    return-void
.end method


# virtual methods
.method protected a(Landroid/content/Context;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;)I
    .locals 0

    .line 323
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daG:Z

    if-eqz p1, :cond_0

    .line 324
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getBgDay()I

    move-result p1

    return p1

    .line 326
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getBgNight()I

    move-result p1

    if-nez p1, :cond_1

    .line 327
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getBgDay()I

    move-result p1

    :cond_1
    return p1
.end method

.method protected abstract a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;)V
    .param p1    # Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    .line 89
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    .line 90
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/bjx;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bjx;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dat:Ldef/bjx;

    .line 91
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avS()V

    .line 92
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->adY()V

    return-void
.end method

.method protected abstract aV(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method public synthetic ar(Ljava/lang/Object;)V
    .locals 0

    .line 51
    check-cast p1, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;)V

    return-void
.end method

.method public avK()Z
    .locals 3

    const-string v0, "AbsWeatherPluginPresenter"

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " is error = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daA:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " is request api = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daz:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daA:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daz:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public avL()V
    .locals 6

    .line 114
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    if-nez v0, :cond_0

    return-void

    .line 117
    :cond_0
    new-instance v0, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    .line 118
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daD:Ljava/text/SimpleDateFormat;

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 119
    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daE:Ljava/text/SimpleDateFormat;

    invoke-virtual {v2, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 120
    iget-object v3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->cxG:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 121
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->cxG:Ljava/util/Calendar;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->f(Ljava/util/Calendar;)Z

    move-result v0

    .line 122
    iget-boolean v3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daG:Z

    if-eq v0, v3, :cond_1

    .line 123
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daG:Z

    .line 124
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avM()V

    .line 126
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->cxG:Ljava/util/Calendar;

    const/4 v3, 0x7

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-gez v0, :cond_2

    const/4 v0, 0x0

    .line 130
    :cond_2
    iget-object v3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v3}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 131
    iget-object v4, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daF:[I

    aget v0, v4, v0

    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 133
    invoke-virtual {p0, v1, v2, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected avM()V
    .locals 3

    const-string v0, "AbsWeatherPluginPresenter"

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doLightDayChange: isLightDay="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daG:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public avN()V
    .locals 3

    .line 143
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avY()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "AbsWeatherPluginPresenter"

    .line 144
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doUpdateWidgetWeather, city changed cityName="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daB:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 145
    iput-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daC:Ljava/lang/String;

    .line 147
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daC:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->iJ(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dav:Lcom/mimikko/common/network/c;

    if-eqz v0, :cond_1

    .line 149
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dav:Lcom/mimikko/common/network/c;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/common/network/c;->aG(Z)V

    .line 151
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avO()V

    return-void

    .line 154
    :cond_2
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avP()V

    return-void
.end method

.method protected avT()Ljava/lang/String;
    .locals 4

    .line 295
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bkm;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 296
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avV()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daB:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 297
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "AbsWeatherPluginPresenter#getSpCityWeather"

    .line 298
    invoke-static {v1}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 299
    invoke-static {v0}, Lcom/mimikko/common/utils/a;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "AbsWeatherPluginPresenter#getSpCityWeather"

    .line 300
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "denUrl="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bhr;->af(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected avU()V
    .locals 4

    const-string v0, "AbsWeatherPluginPresenter#setSpCityWeather"

    .line 308
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 309
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daC:Ljava/lang/String;

    invoke-static {v0}, Lcom/mimikko/common/utils/a;->eE(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "AbsWeatherPluginPresenter#setSpCityWeather"

    .line 310
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "url="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daC:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bhr;->af(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ldef/bkm;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 312
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avV()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daB:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method protected abstract avV()Ljava/lang/String;
.end method

.method protected final avX()Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;
    .locals 1

    .line 371
    new-instance v0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;-><init>()V

    return-object v0
.end method

.method protected avZ()Ljava/lang/String;
    .locals 1

    const-string v0, "MM\u6708dd\u65e5"

    return-object v0
.end method

.method protected abstract awa()I
.end method

.method protected b(Landroid/content/Context;Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;)I
    .locals 0

    .line 332
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->daG:Z

    if-eqz p1, :cond_0

    .line 333
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getIcon()I

    move-result p1

    return p1

    .line 335
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getWeatherNightIcon()I

    move-result p1

    if-nez p1, :cond_1

    .line 336
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->getIcon()I

    move-result p1

    :cond_1
    return p1
.end method

.method protected abstract c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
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
.end method

.method protected f(Ljava/util/Calendar;)Z
    .locals 1

    const/16 v0, 0xb

    .line 290
    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    const/16 v0, 0x8

    if-gt v0, p1, :cond_0

    const/16 v0, 0x14

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected abstract iH(Ljava/lang/String;)Lio/reactivex/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end method

.method protected abstract iI(Ljava/lang/String;)Lio/reactivex/Observable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "TT;>;>;"
        }
    .end annotation
.end method

.method protected iJ(Ljava/lang/String;)Z
    .locals 1

    .line 286
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected iK(Ljava/lang/String;)V
    .locals 1

    .line 395
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dar:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;->setCity(Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->das:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    .line 98
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avW()V

    return-void
.end method

.method protected op(I)Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;
    .locals 1

    .line 282
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->dax:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;

    return-object p1
.end method
