.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/service/HomeWifiService;
.super Ljava/lang/Object;
.source "HomeWifiService.java"


# static fields
.field private static final HOME_WIFI_KEY:Ljava/lang/String; = "home_wifi_ssid"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCurrentHomeWifi(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "home_wifi_ssid"

    const-string v1, "\u672a\u8bbe\u7f6e"

    .line 21
    invoke-static {p0, v0, v1}, Lcom/mimikko/common/utils/h;->f(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setCurrentHomeWifi(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const-string v0, "home_wifi_ssid"

    .line 17
    invoke-static {p0, v0, p1}, Lcom/mimikko/common/utils/h;->g(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
