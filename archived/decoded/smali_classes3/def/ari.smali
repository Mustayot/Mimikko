.class public final Ldef/ari;
.super Ljava/lang/Object;
.source "GeoFenceSearchResultParser.java"


# static fields
.field private static a:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/amap/api/fence/GeoFence;",
            ">;",
            "Landroid/os/Bundle;",
            ")I"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "status"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const-string v5, "infocode"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v6, 0x1

    if-ne v3, v6, :cond_3

    :try_start_1
    const-string v3, "pois"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_3

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v3, v7, :cond_3

    new-instance v7, Lcom/amap/api/fence/GeoFence;

    invoke-direct {v7}, Lcom/amap/api/fence/GeoFence;-><init>()V

    new-instance v8, Lcom/amap/api/fence/PoiItem;

    invoke-direct {v8}, Lcom/amap/api/fence/PoiItem;-><init>()V

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "id"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/amap/api/fence/PoiItem;->ac(Ljava/lang/String;)V

    const-string v10, "name"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/amap/api/fence/PoiItem;->ah(Ljava/lang/String;)V

    const-string v10, "type"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/amap/api/fence/PoiItem;->ad(Ljava/lang/String;)V

    const-string v10, "typecode"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/amap/api/fence/PoiItem;->ae(Ljava/lang/String;)V

    const-string v10, "address"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/amap/api/fence/PoiItem;->setAddress(Ljava/lang/String;)V

    const-string v10, "location"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_0

    const-string v11, ","

    invoke-virtual {v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    aget-object v11, v10, v4

    invoke-static {v11}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v11

    invoke-virtual {v8, v11, v12}, Lcom/amap/api/fence/PoiItem;->setLongitude(D)V

    aget-object v10, v10, v6

    invoke-static {v10}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v10

    invoke-virtual {v8, v10, v11}, Lcom/amap/api/fence/PoiItem;->setLatitude(D)V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Lcom/amap/api/location/DPoint;

    invoke-virtual {v8}, Lcom/amap/api/fence/PoiItem;->getLatitude()D

    move-result-wide v13
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move v15, v5

    :try_start_2
    invoke-virtual {v8}, Lcom/amap/api/fence/PoiItem;->getLongitude()D

    move-result-wide v4

    invoke-direct {v12, v13, v14, v4, v5}, Lcom/amap/api/location/DPoint;-><init>(DD)V

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v10}, Lcom/amap/api/fence/GeoFence;->i(Ljava/util/List;)V

    invoke-virtual {v7, v12}, Lcom/amap/api/fence/GeoFence;->a(Lcom/amap/api/location/DPoint;)V

    goto :goto_1

    :cond_0
    move v15, v5

    :goto_1
    const-string v4, "tel"

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Lcom/amap/api/fence/PoiItem;->af(Ljava/lang/String;)V

    const-string v4, "pname"

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Lcom/amap/api/fence/PoiItem;->ag(Ljava/lang/String;)V

    const-string v4, "cityname"

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Lcom/amap/api/fence/PoiItem;->setCity(Ljava/lang/String;)V

    const-string v4, "adname"

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Lcom/amap/api/fence/PoiItem;->ai(Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Lcom/amap/api/fence/GeoFence;->a(Lcom/amap/api/fence/PoiItem;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ldef/ari;->a()J

    move-result-wide v8

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Lcom/amap/api/fence/GeoFence;->Y(Ljava/lang/String;)V

    if-eqz v1, :cond_1

    const-string v4, "customerId"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Lcom/amap/api/fence/GeoFence;->Z(Ljava/lang/String;)V

    const-string v4, "pendingIntentAction"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Lcom/amap/api/fence/GeoFence;->aa(Ljava/lang/String;)V

    const/4 v4, 0x2

    invoke-virtual {v7, v4}, Lcom/amap/api/fence/GeoFence;->setType(I)V

    const-string v4, "geoRadius"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v4

    invoke-virtual {v7, v4}, Lcom/amap/api/fence/GeoFence;->setRadius(F)V

    const-string v4, "expiration"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-virtual {v7, v4, v5}, Lcom/amap/api/fence/GeoFence;->setExpiration(J)V

    const-string v4, "activatesAction"

    invoke-virtual {v1, v4, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v7, v4}, Lcom/amap/api/fence/GeoFence;->C(I)V

    :cond_1
    if-eqz v0, :cond_2

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    move v5, v15

    const/4 v4, 0x0

    goto/16 :goto_0

    :catch_0
    move v15, v5

    goto :goto_2

    :cond_3
    move v15, v5

    return v15

    :catch_1
    const/4 v5, -0x1

    const/4 v15, -0x1

    :catch_2
    :goto_2
    return v15
.end method

.method private static declared-synchronized a()J
    .locals 7

    const-class v0, Ldef/ari;

    monitor-enter v0

    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    :try_start_0
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    sget-wide v4, Ldef/ari;->a:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    :try_start_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    const-wide/16 v2, 0x1

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :cond_0
    :try_start_2
    sput-wide v2, Ldef/ari;->a:J

    const/4 v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_1
    sget-wide v1, Ldef/ari;->a:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-wide v1

    :goto_1
    monitor-exit v0

    throw v1
.end method

.method public static c(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I
    .locals 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/amap/api/fence/GeoFence;",
            ">;",
            "Landroid/os/Bundle;",
            ")I"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "status"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const-string v5, "infocode"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    if-eqz v1, :cond_0

    :try_start_1
    const-string v6, "customerId"

    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v6, "pendingIntentAction"

    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "geoRadius"

    invoke-virtual {v1, v7}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v7

    const-string v8, "expiration"

    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v10

    const-string v8, "activatesAction"

    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    move-wide/from16 v33, v10

    move-object v10, v6

    move v6, v7

    move-wide/from16 v7, v33

    goto :goto_0

    :catch_0
    move/from16 v17, v5

    goto/16 :goto_7

    :cond_0
    move-object v10, v9

    const/4 v1, 0x0

    :goto_0
    const/4 v11, 0x1

    if-ne v3, v11, :cond_8

    const-string v3, "districts"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_8

    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v3, v12, :cond_8

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    new-instance v14, Lcom/amap/api/fence/GeoFence;

    invoke-direct {v14}, Lcom/amap/api/fence/GeoFence;-><init>()V

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    const-string v4, "citycode"

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v11, "adcode"

    invoke-virtual {v15, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v16, v2

    const-string v2, "name"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move/from16 v17, v5

    :try_start_2
    const-string v5, "center"

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move/from16 v18, v3

    new-instance v3, Lcom/amap/api/location/DPoint;

    invoke-direct {v3}, Lcom/amap/api/location/DPoint;-><init>()V

    if-eqz v5, :cond_1

    const-string v0, ","

    invoke-virtual {v5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x1

    aget-object v19, v0, v5

    move-object/from16 v20, v12

    move-object/from16 v21, v13

    invoke-static/range {v19 .. v19}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12

    invoke-virtual {v3, v12, v13}, Lcom/amap/api/location/DPoint;->setLatitude(D)V

    const/4 v5, 0x0

    aget-object v0, v0, v5

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12

    invoke-virtual {v3, v12, v13}, Lcom/amap/api/location/DPoint;->setLongitude(D)V

    invoke-virtual {v14, v3}, Lcom/amap/api/fence/GeoFence;->a(Lcom/amap/api/location/DPoint;)V

    goto :goto_2

    :cond_1
    move-object/from16 v20, v12

    move-object/from16 v21, v13

    :goto_2
    invoke-virtual {v14, v9}, Lcom/amap/api/fence/GeoFence;->Z(Ljava/lang/String;)V

    invoke-virtual {v14, v10}, Lcom/amap/api/fence/GeoFence;->aa(Ljava/lang/String;)V

    const/4 v0, 0x3

    invoke-virtual {v14, v0}, Lcom/amap/api/fence/GeoFence;->setType(I)V

    invoke-virtual {v14, v6}, Lcom/amap/api/fence/GeoFence;->setRadius(F)V

    invoke-virtual {v14, v7, v8}, Lcom/amap/api/fence/GeoFence;->setExpiration(J)V

    invoke-virtual {v14, v1}, Lcom/amap/api/fence/GeoFence;->C(I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ldef/ari;->a()J

    move-result-wide v12

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/amap/api/fence/GeoFence;->Y(Ljava/lang/String;)V

    const-string v0, "polyline"

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x1

    const v12, 0x7f7fffff    # Float.MAX_VALUE

    if-eqz v0, :cond_6

    const-string v13, "\\|"

    invoke-virtual {v0, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v13, v0

    const/4 v5, 0x0

    const/4 v12, 0x1

    const v15, 0x7f7fffff    # Float.MAX_VALUE

    :goto_3
    if-ge v5, v13, :cond_5

    move/from16 v22, v1

    aget-object v1, v0, v5

    move-object/from16 v23, v0

    new-instance v0, Lcom/amap/api/fence/DistrictItem;

    invoke-direct {v0}, Lcom/amap/api/fence/DistrictItem;-><init>()V

    move/from16 v24, v6

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v4}, Lcom/amap/api/fence/DistrictItem;->V(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Lcom/amap/api/fence/DistrictItem;->W(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/amap/api/fence/DistrictItem;->X(Ljava/lang/String;)V

    move-object/from16 v25, v2

    const-string v2, ";"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    move-object/from16 v26, v4

    const/4 v2, 0x0

    :goto_4
    array-length v4, v1

    if-ge v2, v4, :cond_3

    aget-object v4, v1, v2

    move-object/from16 v27, v1

    const-string v1, ","

    invoke-virtual {v4, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v4, v1

    move-wide/from16 v28, v7

    const/4 v7, 0x1

    if-le v4, v7, :cond_2

    aget-object v4, v1, v7

    const/4 v8, 0x0

    aget-object v1, v1, v8

    new-instance v7, Lcom/amap/api/location/DPoint;

    move-object/from16 v30, v9

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v8

    move-object/from16 v31, v10

    move-object/from16 v32, v11

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v10

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/amap/api/location/DPoint;-><init>(DD)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_2
    move-object/from16 v30, v9

    move-object/from16 v31, v10

    move-object/from16 v32, v11

    :goto_5
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v1, v27

    move-wide/from16 v7, v28

    move-object/from16 v9, v30

    move-object/from16 v10, v31

    move-object/from16 v11, v32

    goto :goto_4

    :cond_3
    move-wide/from16 v28, v7

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    move-object/from16 v32, v11

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_4

    invoke-static {v6, v2}, Ldef/asf;->a(Ljava/util/List;F)Ljava/util/List;

    move-result-object v6

    :cond_4
    move-object/from16 v1, v21

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v6}, Lcom/amap/api/fence/DistrictItem;->g(Ljava/util/List;)V

    move-object/from16 v2, v20

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v3, v6}, Ldef/asf;->b(Lcom/amap/api/location/DPoint;Ljava/util/List;)F

    move-result v0

    invoke-static {v12, v0}, Ljava/lang/Math;->max(FF)F

    move-result v12

    invoke-static {v3, v6}, Ldef/asf;->a(Lcom/amap/api/location/DPoint;Ljava/util/List;)F

    move-result v0

    invoke-static {v15, v0}, Ljava/lang/Math;->min(FF)F

    move-result v15

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v21, v1

    move-object/from16 v20, v2

    move/from16 v1, v22

    move-object/from16 v0, v23

    move/from16 v6, v24

    move-object/from16 v2, v25

    move-object/from16 v4, v26

    move-wide/from16 v7, v28

    move-object/from16 v9, v30

    move-object/from16 v10, v31

    move-object/from16 v11, v32

    goto/16 :goto_3

    :cond_5
    move/from16 v22, v1

    move/from16 v24, v6

    move-wide/from16 v28, v7

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    move-object/from16 v2, v20

    move-object/from16 v1, v21

    invoke-virtual {v14, v12}, Lcom/amap/api/fence/GeoFence;->k(F)V

    invoke-virtual {v14, v15}, Lcom/amap/api/fence/GeoFence;->j(F)V

    invoke-virtual {v14, v2}, Lcom/amap/api/fence/GeoFence;->h(Ljava/util/List;)V

    invoke-virtual {v14, v1}, Lcom/amap/api/fence/GeoFence;->i(Ljava/util/List;)V

    move-object/from16 v0, p1

    if-eqz v0, :cond_7

    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_6

    :cond_6
    move/from16 v22, v1

    move/from16 v24, v6

    move-wide/from16 v28, v7

    move-object/from16 v30, v9

    move-object/from16 v31, v10

    move-object/from16 v0, p1

    :cond_7
    :goto_6
    add-int/lit8 v3, v18, 0x1

    move-object/from16 v2, v16

    move/from16 v5, v17

    move/from16 v1, v22

    move/from16 v6, v24

    move-wide/from16 v7, v28

    move-object/from16 v9, v30

    move-object/from16 v10, v31

    const/4 v4, 0x0

    const/4 v11, 0x1

    goto/16 :goto_1

    :cond_8
    move/from16 v17, v5

    return v17

    :catch_1
    const/4 v5, -0x1

    const/16 v17, -0x1

    :catch_2
    :goto_7
    return v17
.end method


# virtual methods
.method public final b(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/amap/api/fence/GeoFence;",
            ">;",
            "Landroid/os/Bundle;",
            ")I"
        }
    .end annotation

    invoke-static {p1, p2, p3}, Ldef/ari;->a(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I

    move-result p1

    return p1
.end method
