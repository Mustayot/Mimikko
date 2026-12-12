.class public final Ldef/ash$d;
.super Landroid/os/Handler;
.source "AMapLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ash;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field private synthetic bFY:Ldef/ash;


# direct methods
.method public constructor <init>(Ldef/ash;)V
    .locals 0

    iput-object p1, p0, Ldef/ash$d;->bFY:Ldef/ash;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method public constructor <init>(Ldef/ash;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Ldef/ash$d;->bFY:Ldef/ash;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x64

    if-eq v0, v1, :cond_2

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_0

    :pswitch_0
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v0, p0, Ldef/ash$d;->bFY:Ldef/ash;

    const-string v1, "ngpsAble"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-static {v0, p1}, Ldef/ash;->b(Ldef/ash;Z)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage RESULT_NGPS_ABLE"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_1
    :try_start_1
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Ldef/ash$d;->bFY:Ldef/ash;

    const-string v1, "lMaxGeoDis"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Ldef/ash;->e:I

    iget-object v0, p0, Ldef/ash$d;->bFY:Ldef/ash;

    const-string v1, "lMinGeoDis"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Ldef/ash;->f:I

    const-string v0, "locationJson"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/amap/api/location/AMapLocation;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Ldef/asj;->a(Lcom/amap/api/location/AMapLocation;Lorg/json/JSONObject;)V

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->fY()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Ldef/ash$d;->bFY:Ldef/ash;

    iput-object v0, p1, Ldef/ash;->bFX:Lcom/amap/api/location/AMapLocation;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :cond_0
    return-void

    :catch_1
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage RESULT_GPS_GEO_SUCCESS"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_2
    :try_start_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_1

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/AMapLocation;

    iget-object v0, p0, Ldef/ash$d;->bFY:Ldef/ash;

    invoke-static {v0, p1, v1}, Ldef/ash;->a(Ldef/ash;Lcom/amap/api/location/AMapLocation;Z)V

    iget-object v0, p0, Ldef/ash$d;->bFY:Ldef/ash;

    iget-object v1, p0, Ldef/ash$d;->bFY:Ldef/ash;

    iget-object v1, v1, Ldef/ash;->bFX:Lcom/amap/api/location/AMapLocation;

    invoke-static {v0, p1, v1}, Ldef/ash;->a(Ldef/ash;Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    :cond_1
    return-void

    :catch_2
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage RESULT_GPS_LOCATIONCHANGE"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_3
    iget-object p1, p0, Ldef/ash$d;->bFY:Ldef/ash;

    iput-boolean v1, p1, Ldef/ash;->d:Z

    return-void

    :pswitch_4
    :try_start_3
    iget-object v0, p0, Ldef/ash$d;->bFY:Ldef/ash;

    invoke-static {v0, p1}, Ldef/ash;->a(Ldef/ash;Landroid/os/Message;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_3

    return-void

    :catch_3
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage RESULT_GPS_LOCATIONSUCCESS"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_5
    :try_start_4
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v0, p0, Ldef/ash$d;->bFY:Ldef/ash;

    invoke-static {v0, p1}, Ldef/ash;->a(Ldef/ash;Landroid/os/Bundle;)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_4

    return-void

    :catch_4
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage RESULT_LBS_LOCATIONSUCCESS"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    :try_start_5
    iget-object p1, p0, Ldef/ash$d;->bFY:Ldef/ash;

    invoke-static {p1}, Ldef/ash;->a(Ldef/ash;)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_5

    return-void

    :catch_5
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage RESULT_FASTSKY"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x5
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method
