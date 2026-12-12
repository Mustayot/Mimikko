.class final Ldef/asn$1;
.super Ljava/lang/Object;
.source "GPSLocation.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/asn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private synthetic bGu:Ldef/asn;


# direct methods
.method constructor <init>(Ldef/asn;)V
    .locals 0

    iput-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLocationChanged(Landroid/location/Location;)V
    .locals 13

    iget-object v0, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v0, v0, Ldef/asn;->a:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v0, v0, Ldef/asn;->a:Landroid/os/Handler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    if-nez p1, :cond_1

    return-void

    :cond_1
    :try_start_0
    new-instance v0, Lcom/amap/api/location/AMapLocation;

    invoke-direct {v0, p1}, Lcom/amap/api/location/AMapLocation;-><init>(Landroid/location/Location;)V

    invoke-virtual {p1}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    const-string v3, "satellites"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    iget-object v3, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget v3, v3, Ldef/asn;->i:I

    invoke-static {p1, v3}, Ldef/asf;->a(Landroid/location/Location;I)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v3, v3, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v3}, Lcom/amap/api/location/AMapLocationClientOption;->go()Z

    move-result v3

    if-nez v3, :cond_3

    const/16 v3, 0xf

    invoke-virtual {v0, v3}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-wide/16 v3, 0x0

    invoke-virtual {p1, v3, v4}, Landroid/location/Location;->setLatitude(D)V

    invoke-virtual {p1, v3, v4}, Landroid/location/Location;->setLongitude(D)V

    :cond_3
    iget-object v3, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v3, v3, Ldef/asn;->bGp:Ldef/asb;

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ldef/asb;->b(J)V

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v3

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ldef/asj;->i(DD)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_4

    iget-object v3, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v3, v3, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v3}, Lcom/amap/api/location/AMapLocationClientOption;->gd()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v0, v4}, Lcom/amap/api/location/AMapLocation;->F(I)V

    iget-object v3, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v3, v3, Ldef/asn;->bGq:Lcom/amap/api/location/CoordinateConverter;

    new-instance v5, Lcom/amap/api/location/DPoint;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v6

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v8

    invoke-direct {v5, v6, v7, v8, v9}, Lcom/amap/api/location/DPoint;-><init>(DD)V

    invoke-virtual {v3, v5}, Lcom/amap/api/location/CoordinateConverter;->b(Lcom/amap/api/location/DPoint;)Lcom/amap/api/location/CoordinateConverter;

    move-result-object p1

    sget-object v3, Lcom/amap/api/location/CoordinateConverter$CoordType;->GPS:Lcom/amap/api/location/CoordinateConverter$CoordType;

    invoke-virtual {p1, v3}, Lcom/amap/api/location/CoordinateConverter;->a(Lcom/amap/api/location/CoordinateConverter$CoordType;)Lcom/amap/api/location/CoordinateConverter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/location/CoordinateConverter;->gD()Lcom/amap/api/location/DPoint;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lcom/amap/api/location/AMapLocation;->setLatitude(D)V

    invoke-virtual {p1}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lcom/amap/api/location/AMapLocation;->setLongitude(D)V

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lcom/amap/api/location/AMapLocation;->setLatitude(D)V

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lcom/amap/api/location/AMapLocation;->setLongitude(D)V

    invoke-virtual {v0, v4}, Lcom/amap/api/location/AMapLocation;->F(I)V

    :goto_1
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->G(I)V

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v5

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-wide v7, p1, Ldef/asn;->h:J

    const/4 p1, 0x0

    sub-long v7, v5, v7

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v9

    const-wide/16 v11, 0xc8

    sub-long/2addr v9, v11

    cmp-long p1, v7, v9

    if-ltz p1, :cond_5

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v5

    iput-wide v5, p1, Ldef/asn;->h:J

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->a:Landroid/os/Handler;

    if-eqz p1, :cond_8

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 v0, 0x2

    iput v0, p1, Landroid/os/Message;->what:I

    iget-object v0, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v0, v0, Ldef/asn;->a:Landroid/os/Handler;

    :goto_2
    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_5

    :cond_5
    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->a:Landroid/os/Handler;

    if-eqz p1, :cond_8

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    iget-object v1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v1, v1, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v7

    const-wide/16 v9, 0x1f40

    cmp-long v1, v7, v9

    if-lez v1, :cond_6

    iget-object v1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-wide v7, v1, Ldef/asn;->h:J

    const/4 v1, 0x0

    sub-long/2addr v5, v7

    iget-object v1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v1, v1, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v7

    const/4 v1, 0x0

    sub-long/2addr v7, v9

    cmp-long v1, v5, v7

    if-lez v1, :cond_6

    :goto_3
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    goto :goto_4

    :cond_6
    iget-object v1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v1, v1, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->gp()J

    move-result-wide v5

    cmp-long v1, v5, v9

    if-gtz v1, :cond_7

    goto :goto_3

    :cond_7
    :goto_4
    const/4 v0, 0x5

    iput v0, p1, Landroid/os/Message;->what:I

    iget-object v0, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v0, v0, Ldef/asn;->a:Landroid/os/Handler;

    goto :goto_2

    :cond_8
    :goto_5
    sget-boolean p1, Ldef/asj;->j:Z

    if-nez p1, :cond_9

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->b:Landroid/content/Context;

    const-string v0, "pref"

    const-string v1, "colde"

    invoke-static {p1, v0, v1, v2}, Ldef/arz$a;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_9

    sput-boolean v4, Ldef/asj;->j:Z

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->b:Landroid/content/Context;

    const-string v0, "pref"

    const-string v1, "colde"

    invoke-static {p1, v0, v1, v4}, Ldef/arz$a;->c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->b:Landroid/content/Context;

    const-string v0, "Collertor"

    invoke-static {p1, v0}, Ldef/asc;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_9
    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    invoke-static {p1}, Ldef/asn;->a(Ldef/asn;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_a

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-boolean p1, p1, Ldef/asn;->g:Z

    if-nez p1, :cond_a

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->b:Landroid/content/Context;

    iget-object v0, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object v0, v0, Ldef/asn;->bGp:Ldef/asb;

    invoke-static {p1, v0}, Ldef/asc;->b(Landroid/content/Context;Ldef/asb;)V

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iput-boolean v4, p1, Ldef/asn;->g:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_a
    return-void

    :catch_0
    move-exception p1

    const-string v0, "GPSLocation"

    const-string v1, "onLocationChanged"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onProviderDisabled(Ljava/lang/String;)V
    .locals 2

    :try_start_0
    const-string v0, "gps"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->a:Landroid/os/Handler;

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->a:Landroid/os/Handler;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    const-string v0, "GPSLocation"

    const-string v1, "onProviderDisabled"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    :cond_0
    :try_start_0
    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->a:Landroid/os/Handler;

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/asn$1;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->a:Landroid/os/Handler;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    const-string p2, "GPSLocation"

    const-string p3, "onStatusChanged"

    invoke-static {p1, p2, p3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
