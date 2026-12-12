.class public final Ldef/ash$a;
.super Landroid/os/Handler;
.source "AMapLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ash;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field private synthetic bFY:Ldef/ash;


# direct methods
.method public constructor <init>(Ldef/ash;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 4

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_1

    :pswitch_1
    :try_start_0
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-virtual {p1}, Ldef/ash;->d()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage ACTION_SAVE_GPSINFO"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_2
    :try_start_1
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-virtual {p1}, Ldef/ash;->c()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage ACTION_STOP_SENSOR"

    :goto_0
    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_3
    :try_start_2
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-virtual {p1}, Ldef/ash;->b()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    return-void

    :catch_2
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage ACTION_GET_PRESSURE"

    goto :goto_0

    :pswitch_4
    :try_start_3
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-virtual {p1}, Ldef/ash;->a()V

    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    const/16 v0, 0x3fc

    const-wide/16 v2, 0x2710

    invoke-static {p1, v0, v1, v2, v3}, Ldef/ash;->a(Ldef/ash;ILjava/lang/Object;J)V

    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    const/16 v0, 0x3fd

    invoke-static {p1, v0, v1, v2, v3}, Ldef/ash;->a(Ldef/ash;ILjava/lang/Object;J)V

    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    const/16 v0, 0x3fe

    const-wide/16 v2, 0x7530

    invoke-static {p1, v0, v1, v2, v3}, Ldef/ash;->a(Ldef/ash;ILjava/lang/Object;J)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_3

    return-void

    :catch_3
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage ACTION_START_SENSOR"

    goto :goto_0

    :pswitch_5
    :try_start_4
    iget-object v0, p0, Ldef/ash$a;->bFY:Ldef/ash;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/AMapLocationClientOption;

    iput-object p1, v0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    iget-object p1, p1, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-static {p1}, Ldef/ash;->h(Ldef/ash;)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_4

    :cond_0
    return-void

    :catch_4
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage SET_OPTION"

    goto :goto_0

    :pswitch_6
    :try_start_5
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    iget-object p1, p1, Ldef/ash;->bFB:Ldef/asn;

    invoke-virtual {p1}, Ldef/asn;->a()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_5

    return-void

    :catch_5
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage STOP_GPS_LOCATION"

    goto :goto_0

    :pswitch_7
    :try_start_6
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-static {p1}, Ldef/ash;->f(Ldef/ash;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    iget-boolean p1, p1, Ldef/ash;->d:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    const/16 v0, 0x3f8

    const-wide/16 v2, 0x3e8

    invoke-static {p1, v0, v1, v2, v3}, Ldef/ash;->a(Ldef/ash;ILjava/lang/Object;J)V

    return-void

    :cond_1
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-static {p1}, Ldef/ash;->g(Ldef/ash;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_6

    return-void

    :catch_6
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage START_LBS_LOCATION"

    goto/16 :goto_0

    :pswitch_8
    :try_start_7
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    iget-object p1, p1, Ldef/ash;->bFB:Ldef/asn;

    iget-object v0, p0, Ldef/ash$a;->bFY:Ldef/ash;

    iget-object v0, v0, Ldef/ash;->bFz:Lcom/amap/api/location/AMapLocationClientOption;

    iput-object v0, p1, Ldef/asn;->bGo:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ldef/asn;->a(F)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_7

    return-void

    :catch_7
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage START_GPS_LOCATION"

    goto/16 :goto_0

    :pswitch_9
    return-void

    :pswitch_a
    :try_start_8
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-static {p1}, Ldef/ash;->e(Ldef/ash;)V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_8

    return-void

    :catch_8
    move-exception p1

    const-string v0, "AMapLocationManager$MHandler"

    const-string v1, "handleMessage DESTROY"

    goto/16 :goto_0

    :pswitch_b
    :try_start_9
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/fence/GeoFence;

    iget-object v0, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-static {v0, p1}, Ldef/ash;->b(Ldef/ash;Lcom/amap/api/fence/GeoFence;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_9

    return-void

    :catch_9
    move-exception p1

    const-string v0, "AMapLocationManager$MHandler"

    const-string v1, "handleMessage REMOVE_GEOFENCE_ONE"

    goto/16 :goto_0

    :pswitch_c
    :try_start_a
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-static {p1}, Ldef/ash;->j(Ldef/ash;)V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_a} :catch_a

    return-void

    :catch_a
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage STOP_SOCKET"

    goto/16 :goto_0

    :pswitch_d
    :try_start_b
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-static {p1}, Ldef/ash;->i(Ldef/ash;)V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_b

    return-void

    :catch_b
    move-exception p1

    const-string v0, "AMapLocationManager$ActionHandler"

    const-string v1, "handleMessage START_SOCKET"

    goto/16 :goto_0

    :pswitch_e
    :try_start_c
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/app/PendingIntent;

    iget-object v0, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-static {v0, p1}, Ldef/ash;->a(Ldef/ash;Landroid/app/PendingIntent;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_c} :catch_c

    return-void

    :catch_c
    move-exception p1

    const-string v0, "AMapLocationManager$MHandler"

    const-string v1, "handleMessage REMOVE_GEOFENCE"

    goto/16 :goto_0

    :pswitch_f
    :try_start_d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/fence/GeoFence;

    iget-object v0, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-static {v0, p1}, Ldef/ash;->a(Ldef/ash;Lcom/amap/api/fence/GeoFence;)V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_d} :catch_d

    return-void

    :catch_d
    move-exception p1

    const-string v0, "AMapLocationManager$MHandler"

    const-string v1, "handleMessage ADD_GEOFENCE"

    goto/16 :goto_0

    :pswitch_10
    :try_start_e
    iget-object v0, p0, Ldef/ash$a;->bFY:Ldef/ash;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/b;

    invoke-static {v0, p1}, Ldef/ash;->b(Ldef/ash;Lcom/amap/api/location/b;)V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_e} :catch_e

    return-void

    :catch_e
    move-exception p1

    const-string v0, "AMapLocationManager$MHandler"

    const-string v1, "handleMessage REMOVE_LISTENER"

    goto/16 :goto_0

    :pswitch_11
    :try_start_f
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-static {p1}, Ldef/ash;->d(Ldef/ash;)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_f} :catch_f

    return-void

    :catch_f
    move-exception p1

    const-string v0, "AMapLocationManager$MHandler"

    const-string v1, "handleMessage STOP_LOCATION"

    goto/16 :goto_0

    :pswitch_12
    :try_start_10
    iget-object p1, p0, Ldef/ash$a;->bFY:Ldef/ash;

    invoke-static {p1}, Ldef/ash;->c(Ldef/ash;)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_10} :catch_10

    return-void

    :catch_10
    move-exception p1

    const-string v0, "AMapLocationManager$MHandler"

    const-string v1, "handleMessage START_LOCATION"

    goto/16 :goto_0

    :pswitch_13
    :try_start_11
    iget-object v0, p0, Ldef/ash$a;->bFY:Ldef/ash;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/b;

    invoke-static {v0, p1}, Ldef/ash;->a(Ldef/ash;Lcom/amap/api/location/b;)V
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_11} :catch_11

    return-void

    :catch_11
    move-exception p1

    const-string v0, "AMapLocationManage$MHandlerr"

    const-string v1, "handleMessage SET_LISTENER"

    goto/16 :goto_0

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x3ea
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_0
        :pswitch_0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
