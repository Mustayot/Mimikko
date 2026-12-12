.class public Ldef/axb;
.super Ldef/big;
.source "HomeWifiPresenter.java"

# interfaces
.implements Ldef/awx$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Ldef/awx$b;",
        ">;",
        "Ldef/awx$a;"
    }
.end annotation


# static fields
.field public static final caJ:I = 0x64

.field public static final caK:I = 0xc8

.field public static final caL:I = 0x12c

.field public static final caM:I = 0x190


# instance fields
.field private caN:Ljava/lang/String;

.field private caO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;",
            ">;"
        }
    .end annotation
.end field

.field private caP:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

.field private caQ:Landroid/net/wifi/WifiManager;

.field private caR:Landroid/database/ContentObserver;

.field private mLocationManager:Landroid/location/LocationManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Ldef/big;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/axb;->caO:Ljava/util/List;

    return-void
.end method

.method private static synthetic a(Ljava/util/List;Landroid/net/wifi/ScanResult;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 90
    iget-object v0, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 91
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    iget-object v1, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iget p1, p1, Landroid/net/wifi/ScanResult;->level:I

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private static synthetic a(Ljava/util/List;Landroid/net/wifi/WifiConfiguration;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 80
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 81
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v2, 0x1

    sub-int/2addr p1, v2

    invoke-virtual {v1, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x190

    const/4 v2, 0x0

    invoke-direct {v0, p1, v1, v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private static synthetic a(Landroid/net/wifi/ScanResult;)Z
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static synthetic a(Landroid/net/wifi/WifiConfiguration;)Z
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic a(Ldef/axb;)Z
    .locals 0

    .line 26
    invoke-direct {p0}, Ldef/axb;->aef()Z

    move-result p0

    return p0
.end method

.method private aed()V
    .locals 2

    .line 191
    iget-object v0, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v0, Ldef/awx$b;

    invoke-interface {v0}, Ldef/awx$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "location"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Ldef/axb;->mLocationManager:Landroid/location/LocationManager;

    .line 192
    invoke-direct {p0}, Ldef/axb;->aee()V

    return-void
.end method

.method private aee()V
    .locals 2

    .line 198
    new-instance v0, Ldef/axb$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ldef/axb$1;-><init>(Ldef/axb;Landroid/os/Handler;)V

    iput-object v0, p0, Ldef/axb;->caR:Landroid/database/ContentObserver;

    return-void
.end method

.method private aef()Z
    .locals 2

    .line 210
    iget-object v0, p0, Ldef/axb;->mLocationManager:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 213
    :cond_0
    iget-object v0, p0, Ldef/axb;->mLocationManager:Landroid/location/LocationManager;

    const-string v1, "gps"

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private an(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;",
            ">;)V"
        }
    .end annotation

    .line 164
    iget-object v0, p0, Ldef/axb;->caO:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 165
    iget-object v0, p0, Ldef/axb;->caO:Ljava/util/List;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    iget-object v2, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v2, Ldef/awx$b;

    invoke-interface {v2}, Ldef/awx$b;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->wifi_not_set:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/16 v4, 0x190

    invoke-direct {v1, v2, v4, v3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;-><init>(Ljava/lang/String;IZ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    .line 169
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->getWifiRssi()I

    move-result v1

    const/16 v2, -0x32

    if-gtz v1, :cond_0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->getWifiRssi()I

    move-result v1

    if-lt v1, v2, :cond_0

    const/16 v1, 0x64

    goto :goto_1

    .line 171
    :cond_0
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->getWifiRssi()I

    move-result v1

    const/16 v5, -0x46

    if-ge v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->getWifiRssi()I

    move-result v1

    if-lt v1, v5, :cond_1

    const/16 v1, 0xc8

    goto :goto_1

    .line 173
    :cond_1
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->getWifiRssi()I

    move-result v1

    if-ge v1, v5, :cond_2

    const/16 v1, 0x12c

    goto :goto_1

    :cond_2
    const/16 v1, 0x190

    .line 176
    :goto_1
    new-instance v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    invoke-direct {v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;-><init>()V

    .line 177
    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->setWifiRssi(I)V

    .line 178
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->getWifiSSID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->setWifiSSID(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 179
    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->SetSeleted(Z)V

    .line 180
    iget-object v5, p0, Ldef/axb;->caN:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->getWifiSSID()Ljava/lang/String;

    move-result-object v0

    iget-object v5, p0, Ldef/axb;->caN:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 181
    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->SetSeleted(Z)V

    .line 182
    iput-object v2, p0, Ldef/axb;->caP:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    .line 183
    iget-object v0, p0, Ldef/axb;->caO:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->SetSeleted(Z)V

    .line 185
    :cond_3
    iget-object v0, p0, Ldef/axb;->caO:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 187
    :cond_4
    iget-object p1, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast p1, Ldef/awx$b;

    iget-object v0, p0, Ldef/axb;->caO:Ljava/util/List;

    invoke-interface {p1, v0}, Ldef/awx$b;->am(Ljava/util/List;)V

    return-void
.end method

.method private c(Ljava/util/List;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;",
            ">;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;",
            ">;)V"
        }
    .end annotation

    .line 144
    invoke-interface {p2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 146
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 147
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 148
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    .line 149
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 151
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 154
    :cond_1
    invoke-direct {p0, p1}, Ldef/axb;->an(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$V0i57vW__pyXeRnx9412lA9a_TE(Landroid/net/wifi/ScanResult;)Z
    .locals 0

    invoke-static {p0}, Ldef/axb;->a(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$YigTyIF4QOF-GE1u0N1_ltqsndg(Ljava/util/List;Landroid/net/wifi/WifiConfiguration;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/axb;->a(Ljava/util/List;Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method public static synthetic lambda$hbfPvpcjEEwVrePzU-_76HruNsE(Landroid/net/wifi/WifiConfiguration;)Z
    .locals 0

    invoke-static {p0}, Ldef/axb;->a(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$zx0xgzFqB1QT_2heajNsrzQzJwQ(Ljava/util/List;Landroid/net/wifi/ScanResult;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/axb;->a(Ljava/util/List;Landroid/net/wifi/ScanResult;)V

    return-void
.end method


# virtual methods
.method public adU()V
    .locals 4

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 77
    iget-object v1, p0, Ldef/axb;->caQ:Landroid/net/wifi/WifiManager;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Ldef/ib;->d(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v1

    sget-object v2, Ldef/-$$Lambda$axb$hbfPvpcjEEwVrePzU-_76HruNsE;->INSTANCE:Ldef/-$$Lambda$axb$hbfPvpcjEEwVrePzU-_76HruNsE;

    .line 78
    invoke-virtual {v1, v2}, Ldef/ib;->e(Ldef/jr;)Ldef/ib;

    move-result-object v1

    new-instance v2, Ldef/-$$Lambda$axb$YigTyIF4QOF-GE1u0N1_ltqsndg;

    invoke-direct {v2, v0}, Ldef/-$$Lambda$axb$YigTyIF4QOF-GE1u0N1_ltqsndg;-><init>(Ljava/util/List;)V

    .line 79
    invoke-virtual {v1, v2}, Ldef/ib;->f(Ldef/ij;)V

    .line 86
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 87
    iget-object v2, p0, Ldef/axb;->caQ:Landroid/net/wifi/WifiManager;

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Ldef/ib;->d(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v2

    sget-object v3, Ldef/-$$Lambda$axb$V0i57vW__pyXeRnx9412lA9a_TE;->INSTANCE:Ldef/-$$Lambda$axb$V0i57vW__pyXeRnx9412lA9a_TE;

    .line 88
    invoke-virtual {v2, v3}, Ldef/ib;->e(Ldef/jr;)Ldef/ib;

    move-result-object v2

    new-instance v3, Ldef/-$$Lambda$axb$zx0xgzFqB1QT_2heajNsrzQzJwQ;

    invoke-direct {v3, v1}, Ldef/-$$Lambda$axb$zx0xgzFqB1QT_2heajNsrzQzJwQ;-><init>(Ljava/util/List;)V

    .line 89
    invoke-virtual {v2, v3}, Ldef/ib;->f(Ldef/ij;)V

    .line 96
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    .line 97
    invoke-direct {p0}, Ldef/axb;->aef()Z

    move-result v2

    if-nez v2, :cond_0

    .line 98
    iget-object v0, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v0, Ldef/awx$b;

    invoke-interface {v0}, Ldef/awx$b;->aea()V

    return-void

    .line 103
    :cond_0
    invoke-direct {p0, v0, v1}, Ldef/axb;->c(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public adV()V
    .locals 4

    .line 51
    iget-object v0, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v0, Ldef/awx$b;

    invoke-interface {v0}, Ldef/awx$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/HomeWifiService;->getCurrentHomeWifi(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/axb;->caN:Ljava/lang/String;

    .line 52
    invoke-direct {p0}, Ldef/axb;->aed()V

    .line 53
    iget-object v0, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v0, Ldef/awx$b;

    invoke-interface {v0}, Ldef/awx$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    iput-object v0, p0, Ldef/axb;->caQ:Landroid/net/wifi/WifiManager;

    .line 55
    iget-object v0, p0, Ldef/axb;->caQ:Landroid/net/wifi/WifiManager;

    if-nez v0, :cond_0

    return-void

    .line 59
    :cond_0
    iget-object v0, p0, Ldef/axb;->caQ:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 60
    iget-object v0, p0, Ldef/axb;->caQ:Landroid/net/wifi/WifiManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 63
    :cond_1
    iget-object v0, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v0, Ldef/awx$b;

    invoke-interface {v0}, Ldef/awx$b;->adX()V

    .line 64
    iget-object v0, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v0, Ldef/awx$b;

    invoke-interface {v0}, Ldef/awx$b;->adY()V

    .line 65
    iget-object v0, p0, Ldef/axb;->caQ:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->startScan()Z

    .line 67
    iget-object v0, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v0, Ldef/awx$b;

    invoke-interface {v0}, Ldef/awx$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "location_providers_allowed"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Ldef/axb;->caR:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method public adW()V
    .locals 3

    .line 127
    iget-object v0, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v0, Ldef/awx$b;

    invoke-interface {v0}, Ldef/awx$b;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ldef/axb;->caP:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    if-nez v1, :cond_0

    iget-object v1, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v1, Ldef/awx$b;

    invoke-interface {v1}, Ldef/awx$b;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->wifi_not_set:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Ldef/axb;->caP:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->getWifiSSID()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/HomeWifiService;->setCurrentHomeWifi(Landroid/content/Context;Ljava/lang/String;)V

    .line 128
    iget-object v0, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v0, Ldef/awx$b;

    invoke-interface {v0}, Ldef/awx$b;->aeb()V

    return-void
.end method

.method public kp(I)V
    .locals 4

    .line 109
    iget-object v0, p0, Ldef/axb;->caO:Ljava/util/List;

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/axb;->caO:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 113
    :goto_0
    iget-object v2, p0, Ldef/axb;->caO:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 114
    iget-object v2, p0, Ldef/axb;->caO:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    if-ne p1, v1, :cond_1

    .line 116
    iput-object v2, p0, Ldef/axb;->caP:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    .line 117
    iget-object v2, p0, Ldef/axb;->caP:Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->SetSeleted(Z)V

    goto :goto_1

    .line 119
    :cond_1
    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->SetSeleted(Z)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 122
    :cond_2
    iget-object p1, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast p1, Ldef/awx$b;

    invoke-interface {p1}, Ldef/awx$b;->adZ()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 133
    iget-object v0, p0, Ldef/axb;->cWJ:Ldef/bij;

    if-eqz v0, :cond_0

    .line 134
    iget-object v0, p0, Ldef/axb;->cWJ:Ldef/bij;

    check-cast v0, Ldef/awx$b;

    invoke-interface {v0}, Ldef/awx$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Ldef/axb;->caR:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 136
    :cond_0
    invoke-super {p0}, Ldef/big;->onDestroy()V

    return-void
.end method
