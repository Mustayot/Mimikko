.class public Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;
.super Ljava/lang/Object;
.source "WeatherItem.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private bgNightResId:I

.field private bgResId:I

.field private emojiResId:I

.field private iconNightResId:I

.field private iconResId:I

.field private id:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIIIII)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->id:I

    .line 24
    iput p2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->emojiResId:I

    .line 25
    iput p3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->iconResId:I

    .line 26
    iput p4, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->iconNightResId:I

    .line 27
    iput p5, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->bgResId:I

    .line 28
    iput p6, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->bgNightResId:I

    return-void
.end method


# virtual methods
.method public getBgDay()I
    .locals 1
    .annotation build Landroid/support/annotation/DrawableRes;
    .end annotation

    .line 46
    iget v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->bgResId:I

    return v0
.end method

.method public getBgNight()I
    .locals 1
    .annotation build Landroid/support/annotation/DrawableRes;
    .end annotation

    .line 51
    iget v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->bgNightResId:I

    return v0
.end method

.method public getEmojiIcon()I
    .locals 1
    .annotation build Landroid/support/annotation/DrawableRes;
    .end annotation

    .line 56
    iget v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->emojiResId:I

    return v0
.end method

.method public getIcon()I
    .locals 1
    .annotation build Landroid/support/annotation/DrawableRes;
    .end annotation

    .line 41
    iget v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->iconResId:I

    return v0
.end method

.method public getId()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->id:I

    return v0
.end method

.method public getWeatherNightIcon()I
    .locals 1
    .annotation build Landroid/support/annotation/DrawableRes;
    .end annotation

    .line 61
    iget v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->iconNightResId:I

    return v0
.end method

.method public setId(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->id:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WeatherItem{id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", iconResId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->iconResId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", iconNightResId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->iconNightResId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bgResId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->bgResId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bgNightResId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/WeatherItem;->bgNightResId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
