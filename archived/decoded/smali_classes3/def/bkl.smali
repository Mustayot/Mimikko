.class public Ldef/bkl;
.super Ljava/lang/Object;
.source "WeatherPluginDBHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bkl$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "WeatherPluginDBHelper"

.field private static volatile dbs:Ldef/bkl;


# instance fields
.field private context:Landroid/content/Context;

.field private dbt:Ldef/bra;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static awr()Ldef/bkl;
    .locals 2

    .line 39
    sget-object v0, Ldef/bkl;->dbs:Ldef/bkl;

    if-nez v0, :cond_1

    .line 40
    const-class v0, Ldef/bkl;

    monitor-enter v0

    .line 41
    :try_start_0
    sget-object v1, Ldef/bkl;->dbs:Ldef/bkl;

    if-nez v1, :cond_0

    .line 42
    new-instance v1, Ldef/bkl;

    invoke-direct {v1}, Ldef/bkl;-><init>()V

    sput-object v1, Ldef/bkl;->dbs:Ldef/bkl;

    .line 44
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 46
    :cond_1
    :goto_0
    sget-object v0, Ldef/bkl;->dbs:Ldef/bkl;

    return-object v0
.end method

.method private gP(Landroid/content/Context;)Ldef/bra;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Ldef/bkl;->dbt:Ldef/bra;

    if-nez v0, :cond_1

    .line 58
    new-instance v0, Ldef/bkl$a;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sget-object v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/Models;->DEFAULT:Lio/requery/meta/f;

    const-string v2, "weather_plugin"

    const/4 v3, 0x5

    invoke-direct {v0, p1, v1, v2, v3}, Ldef/bkl$a;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V

    .line 61
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    invoke-virtual {v0, p1}, Ldef/bpi;->setTableCreationMode(Lio/requery/sql/TableCreationMode;)V

    .line 62
    invoke-static {}, Ldef/bgp;->afV()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 63
    invoke-virtual {v0, p1}, Ldef/bpi;->setLoggingEnabled(Z)V

    .line 66
    :cond_0
    invoke-virtual {v0}, Ldef/bpi;->getConfiguration()Lio/requery/sql/m;

    move-result-object p1

    .line 67
    new-instance v0, Lio/requery/sql/t;

    invoke-direct {v0, p1}, Lio/requery/sql/t;-><init>(Lio/requery/sql/m;)V

    invoke-static {v0}, Ldef/bre;->a(Lio/requery/a;)Ldef/bra;

    move-result-object p1

    iput-object p1, p0, Ldef/bkl;->dbt:Ldef/bra;

    .line 69
    :cond_1
    iget-object p1, p0, Ldef/bkl;->dbt:Ldef/bra;

    return-object p1
.end method


# virtual methods
.method public c(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Ldef/bkl;->context:Landroid/content/Context;

    invoke-direct {p0, v0}, Ldef/bkl;->gP(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    .line 75
    invoke-virtual {v0, p1}, Ldef/bra;->ct(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    return-void
.end method

.method public d(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Ldef/bkl;->context:Landroid/content/Context;

    invoke-direct {p0, v0}, Ldef/bkl;->gP(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    .line 81
    invoke-virtual {v0, p1}, Ldef/bra;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    return-void
.end method

.method public e(Ljava/util/UUID;)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Ldef/bkl;->context:Landroid/content/Context;

    invoke-direct {p0, v0}, Ldef/bkl;->gP(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    .line 87
    invoke-virtual {p0, p1}, Ldef/bkl;->f(Ljava/util/UUID;)Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 89
    invoke-virtual {v0, p1}, Ldef/bra;->cw(Ljava/lang/Object;)Lio/reactivex/Completable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Completable;->blockingGet()Ljava/lang/Throwable;

    :cond_0
    return-void
.end method

.method public f(Ljava/util/UUID;)Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;
    .locals 2

    .line 94
    iget-object v0, p0, Ldef/bkl;->context:Landroid/content/Context;

    invoke-direct {p0, v0}, Ldef/bkl;->gP(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    .line 95
    const-class v1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {v0, v1, p1}, Ldef/bra;->j(Ljava/lang/Class;Ljava/lang/Object;)Lio/reactivex/Maybe;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Maybe;->blockingGet()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    return-object p1
.end method

.method public init(Landroid/content/Context;)V
    .locals 0

    .line 53
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/bkl;->context:Landroid/content/Context;

    return-void
.end method
