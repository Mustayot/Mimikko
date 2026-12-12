.class final Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$8;
.super Ljava/lang/Object;
.source "WeatherPluginItemEntity.java"

# interfaces
.implements Lio/requery/proxy/q;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/proxy/q<",
        "Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)Ljava/lang/Long;
    .locals 2

    .line 142
    iget-wide v0, p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->checkedTime:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 139
    check-cast p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$8;->get(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public getLong(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)J
    .locals 2

    .line 154
    iget-wide v0, p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->checkedTime:J

    return-wide v0
.end method

.method public bridge synthetic getLong(Ljava/lang/Object;)J
    .locals 2

    .line 139
    check-cast p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$8;->getLong(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;)J

    move-result-wide v0

    return-wide v0
.end method

.method public set(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;Ljava/lang/Long;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 148
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->checkedTime:J

    :cond_0
    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 139
    check-cast p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$8;->set(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;Ljava/lang/Long;)V

    return-void
.end method

.method public setLong(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;J)V
    .locals 0

    .line 159
    iput-wide p2, p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;->checkedTime:J

    return-void
.end method

.method public bridge synthetic setLong(Ljava/lang/Object;J)V
    .locals 0

    .line 139
    check-cast p1, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity$8;->setLong(Lcom/mimikko/mimikkoui/weather_widget_feature/beans/models/WeatherPluginItemEntity;J)V

    return-void
.end method
