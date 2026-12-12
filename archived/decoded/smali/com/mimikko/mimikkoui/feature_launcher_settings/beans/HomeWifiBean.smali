.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;
.super Ljava/lang/Object;
.source "HomeWifiBean.java"


# instance fields
.field private isSeleted:Z

.field private wifiRssi:I

.field private wifiSSID:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->wifiSSID:Ljava/lang/String;

    .line 18
    iput p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->wifiRssi:I

    .line 19
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->isSeleted:Z

    return-void
.end method


# virtual methods
.method public SetSeleted(Z)V
    .locals 0

    .line 43
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->isSeleted:Z

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p0, p1, :cond_1

    return v1

    .line 55
    :cond_1
    instance-of v2, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    if-eqz v2, :cond_2

    .line 56
    check-cast p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    .line 57
    iget-object p1, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->wifiSSID:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->wifiSSID:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public getWifiRssi()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->wifiRssi:I

    return v0
.end method

.method public getWifiSSID()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->wifiSSID:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->wifiSSID:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    return v0
.end method

.method public isSeleted()Z
    .locals 1

    .line 31
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->isSeleted:Z

    return v0
.end method

.method public setWifiRssi(I)V
    .locals 0

    .line 39
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->wifiRssi:I

    return-void
.end method

.method public setWifiSSID(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->wifiSSID:Ljava/lang/String;

    return-void
.end method
