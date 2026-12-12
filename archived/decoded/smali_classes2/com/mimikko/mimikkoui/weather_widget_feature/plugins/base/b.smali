.class public abstract Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;
.super Ljava/lang/Object;
.source "LauncherBasePlugin.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P:",
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/view/View$OnAttachStateChangeListener;",
        "Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;"
    }
.end annotation


# static fields
.field public static final EXTRA_ID:Ljava/lang/String; = "config"

.field public static final daJ:Ljava/lang/String; = "config_name"

.field public static final daK:I = 0x2018

.field public static final daL:I = 0x2019


# instance fields
.field protected context:Landroid/content/Context;

.field protected daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

.field protected daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TP;"
        }
    .end annotation
.end field

.field protected daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

.field protected itemView:Landroid/view/View;

.field protected mLayoutInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->context:Landroid/content/Context;

    .line 42
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 43
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->avD()Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    return-void
.end method

.method private static synthetic ck(Landroid/view/View;)Lio/reactivex/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 111
    invoke-static {p0}, Ldef/ahz;->af(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object p0

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1f4

    .line 112
    invoke-virtual {p0, v1, v2, v0}, Lio/reactivex/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic cl(Landroid/view/View;)Z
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

.method public static synthetic lambda$YMJRr-y2ibZcI-O1GahqPhGQK6M(Landroid/view/View;)Lio/reactivex/ObservableSource;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->ck(Landroid/view/View;)Lio/reactivex/ObservableSource;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$egDE6g5rt676kVKj7DAW8rmMNFs(Landroid/view/View;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->cl(Landroid/view/View;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public aX(Landroid/view/View;)Lio/reactivex/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 109
    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/-$$Lambda$b$egDE6g5rt676kVKj7DAW8rmMNFs;->INSTANCE:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/-$$Lambda$b$egDE6g5rt676kVKj7DAW8rmMNFs;

    .line 110
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/-$$Lambda$b$YMJRr-y2ibZcI-O1GahqPhGQK6M;->INSTANCE:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/-$$Lambda$b$YMJRr-y2ibZcI-O1GahqPhGQK6M;

    .line 111
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public abY()V
    .locals 0

    return-void
.end method

.method protected abstract avD()Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation
.end method

.method public awb()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public awc()Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    return-object v0
.end method

.method public awd()Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    return-object v0
.end method

.method public b(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V
    .locals 1

    .line 97
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    if-eqz v0, :cond_0

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V

    :cond_0
    return-void
.end method

.method protected abstract bG(Landroid/view/View;)V
.end method

.method public c(Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daM:Lcom/mimikko/mimikkoui/weather_widget_feature/provider/WeatherPluginProvider;

    return-void
.end method

.method public fB(Ljava/lang/String;)V
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->context:Landroid/content/Context;

    invoke-static {v0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getId()Ljava/util/UUID;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/UUID;

    return-object v0
.end method

.method protected abstract getLayoutId()I
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 77
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->getId()Ljava/util/UUID;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->getId()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->itemView:Landroid/view/View;

    return-object v0
.end method

.method public onFinish()V
    .locals 0

    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    const-string p1, "LauncherBasePlugin"

    const-string v0, "onViewAttachedToWindow: "

    .line 133
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->a(Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;)V

    .line 135
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->refresh()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    const-string p1, "LauncherBasePlugin"

    const-string v0, "onViewDetachedFromWindow: "

    .line 140
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    iget-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->onDestroy()V

    return-void
.end method

.method public refresh()V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    if-eqz v0, :cond_0

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avL()V

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daN:Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/AbsWeatherPluginPresenter;->avN()V

    :cond_0
    return-void
.end method

.method public t(Landroid/view/ViewGroup;)V
    .locals 3

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->mLayoutInflater:Landroid/view/LayoutInflater;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->getLayoutId()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 53
    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 54
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->itemView:Landroid/view/View;

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->getId()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 56
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->bG(Landroid/view/View;)V

    .line 57
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->aca()V

    .line 58
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->acf()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{mEntity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/b;->daw:Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
