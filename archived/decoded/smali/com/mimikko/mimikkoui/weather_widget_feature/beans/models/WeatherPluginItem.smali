.class public abstract Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItem;
.super Ljava/lang/Object;
.source "WeatherPluginItem.java"


# annotations
.annotation runtime Lio/requery/Entity;
.end annotation

.annotation runtime Lio/requery/aj;
    name = "WeatherPlugin"
.end annotation


# instance fields
.field checkedTime:J
    .annotation runtime Lio/requery/b;
        value = "0"
    .end annotation
.end field

.field color:I
    .annotation runtime Lio/requery/b;
        value = "0"
    .end annotation
.end field

.field data:Ljava/lang/String;

.field id:Ljava/util/UUID;
    .annotation runtime Lio/requery/c;
        value = Ldef/bqg;
    .end annotation

    .annotation runtime Lio/requery/m;
    .end annotation
.end field

.field name:Landroid/content/ComponentName;
    .annotation runtime Lio/requery/c;
        value = Ldef/bkj;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
