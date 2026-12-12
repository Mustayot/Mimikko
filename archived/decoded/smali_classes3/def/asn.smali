.class public final Ldef/asn;
.super Ljava/lang/Object;
.source "GPSLocation.java"


# instance fields
.field a:Landroid/os/Handler;

.field b:Landroid/content/Context;

.field bGn:Landroid/location/LocationManager;

.field bGo:Lcom/amap/api/location/AMapLocationClientOption;

.field bGp:Ldef/asb;

.field bGq:Lcom/amap/api/location/CoordinateConverter;

.field private bGr:Landroid/location/LocationListener;

.field bGs:Landroid/location/GpsStatus;

.field private bGt:Landroid/location/GpsStatus$Listener;

.field g:Z

.field h:J

.field public i:I

.field private k:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Ldef/ash$d;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/asn;->bGp:Ldef/asb;

    iput-object v0, p0, Ldef/asn;->bGq:Lcom/amap/api/location/CoordinateConverter;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Ldef/asn;->k:J

    const/4 v3, 0x0

    iput-boolean v3, p0, Ldef/asn;->g:Z

    iput-wide v1, p0, Ldef/asn;->h:J

    new-instance v1, Ldef/asn$1;

    invoke-direct {v1, p0}, Ldef/asn$1;-><init>(Ldef/asn;)V

    iput-object v1, p0, Ldef/asn;->bGr:Landroid/location/LocationListener;

    iput v3, p0, Ldef/asn;->i:I

    iput-object v0, p0, Ldef/asn;->bGs:Landroid/location/GpsStatus;

    new-instance v0, Ldef/asn$2;

    invoke-direct {v0, p0}, Ldef/asn$2;-><init>(Ldef/asn;)V

    iput-object v0, p0, Ldef/asn;->bGt:Landroid/location/GpsStatus$Listener;

    iput-object p1, p0, Ldef/asn;->b:Landroid/content/Context;

    new-instance p1, Lcom/amap/api/location/CoordinateConverter;

    iget-object v0, p0, Ldef/asn;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/amap/api/location/CoordinateConverter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ldef/asn;->bGq:Lcom/amap/api/location/CoordinateConverter;

    iput-object p2, p0, Ldef/asn;->a:Landroid/os/Handler;

    iget-object p1, p0, Ldef/asn;->b:Landroid/content/Context;

    const-string p2, "location"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    iput-object p1, p0, Ldef/asn;->bGn:Landroid/location/LocationManager;

    new-instance p1, Ldef/asb;

    invoke-direct {p1}, Ldef/asb;-><init>()V

    iput-object p1, p0, Ldef/asn;->bGp:Ldef/asb;

    return-void
.end method

.method static synthetic a(Ldef/asn;)J
    .locals 2

    iget-wide v0, p0, Ldef/asn;->k:J

    return-wide v0
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, Ldef/asn;->bGn:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ldef/asn;->bGr:Landroid/location/LocationListener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/asn;->bGn:Landroid/location/LocationManager;

    iget-object v1, p0, Ldef/asn;->bGr:Landroid/location/LocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    :cond_1
    iget-object v0, p0, Ldef/asn;->bGt:Landroid/location/GpsStatus$Listener;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/asn;->bGn:Landroid/location/LocationManager;

    iget-object v1, p0, Ldef/asn;->bGt:Landroid/location/GpsStatus$Listener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeGpsStatusListener(Landroid/location/GpsStatus$Listener;)V

    :cond_2
    iget-object v0, p0, Ldef/asn;->a:Landroid/os/Handler;

    if-eqz v0, :cond_3

    iget-object v0, p0, Ldef/asn;->a:Landroid/os/Handler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_3
    const/4 v0, 0x0

    iput v0, p0, Ldef/asn;->i:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Ldef/asn;->k:J

    iput-boolean v0, p0, Ldef/asn;->g:Z

    return-void
.end method

.method final a(F)V
    .locals 8

    const/4 p1, 0x1

    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/asn;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    :cond_0
    move-object v7, v0

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/asn;->k:J

    iget-object v0, p0, Ldef/asn;->bGp:Ldef/asb;

    iget-wide v1, p0, Ldef/asn;->k:J

    invoke-virtual {v0, v1, v2}, Ldef/asb;->a(J)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-object v1, p0, Ldef/asn;->bGn:Landroid/location/LocationManager;

    const-string v2, "gps"

    const-string v3, "force_xtra_injection"

    invoke-virtual {v1, v2, v3, v0}, Landroid/location/LocationManager;->sendExtraCommand(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_2

    :catch_0
    :try_start_2
    iget-object v0, p0, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    const-wide/16 v1, 0x3e8

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-gez v0, :cond_1

    iget-object v0, p0, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v0

    move-wide v3, v0

    goto :goto_0

    :cond_1
    move-wide v3, v1

    :goto_0
    iget-object v1, p0, Ldef/asn;->bGn:Landroid/location/LocationManager;

    const-string v2, "gps"

    const/4 v5, 0x0

    iget-object v6, p0, Ldef/asn;->bGr:Landroid/location/LocationListener;

    invoke-virtual/range {v1 .. v7}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    iget-object v0, p0, Ldef/asn;->bGn:Landroid/location/LocationManager;

    iget-object v1, p0, Ldef/asn;->bGt:Landroid/location/GpsStatus$Listener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->addGpsStatusListener(Landroid/location/GpsStatus$Listener;)Z

    iget-object v0, p0, Ldef/asn;->a:Landroid/os/Handler;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->gu()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    if-ne v0, v1, :cond_2

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    new-instance v1, Lcom/amap/api/location/AMapLocation;

    const-string v2, ""

    invoke-direct {v1, v2}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const-string v2, "gps"

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocation;->setProvider(Ljava/lang/String;)V

    const/16 v2, 0xe

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-string v2, "no enough satellites"

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocation;->aj(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/amap/api/location/AMapLocation;->F(I)V

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 v1, 0x8

    iput v1, v0, Landroid/os/Message;->what:I

    iget-object v1, p0, Ldef/asn;->a:Landroid/os/Handler;

    iget-object v2, p0, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->gz()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    :cond_2
    return-void

    :catch_1
    move-exception p1

    const-string v0, "GPSLocation"

    const-string v1, "requestLocationUpdates part2"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_2
    move-exception v0

    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iget-object v2, p0, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->gu()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    new-instance v2, Lcom/amap/api/location/AMapLocation;

    const-string v3, ""

    invoke-direct {v2, v3}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const-string v3, "gps"

    invoke-virtual {v2, v3}, Lcom/amap/api/location/AMapLocation;->setProvider(Ljava/lang/String;)V

    const/16 v3, 0xc

    invoke-virtual {v2, v3}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/amap/api/location/AMapLocation;->aj(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Lcom/amap/api/location/AMapLocation;->F(I)V

    const/4 p1, 0x2

    iput p1, v1, Landroid/os/Message;->what:I

    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Ldef/asn;->a:Landroid/os/Handler;

    if-eqz p1, :cond_3

    iget-object p1, p0, Ldef/asn;->a:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3
    return-void
.end method
