.class public Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;
.super Ljava/lang/Object;
.source "Weather.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private city:Ljava/lang/String;

.field private img:I

.field private temp:I

.field private weather:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->city:Ljava/lang/String;

    .line 20
    iput-object p2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->weather:Ljava/lang/String;

    .line 21
    iput p3, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->temp:I

    .line 22
    iput p4, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->img:I

    return-void
.end method


# virtual methods
.method public getCity()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->city:Ljava/lang/String;

    return-object v0
.end method

.method public getImg()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->img:I

    return v0
.end method

.method public getTemp()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->temp:I

    return v0
.end method

.method public getWeather()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->weather:Ljava/lang/String;

    return-object v0
.end method

.method public setCity(Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->city:Ljava/lang/String;

    return-void
.end method

.method public setImg(I)V
    .locals 0

    .line 54
    iput p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->img:I

    return-void
.end method

.method public setTemp(I)V
    .locals 0

    .line 46
    iput p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->temp:I

    return-void
.end method

.method public setWeather(Ljava/lang/String;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->weather:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Weather{city=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->city:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", weather=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->weather:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", temp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->temp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", img="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/weather_widget_feature/beans/Weather;->img:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
