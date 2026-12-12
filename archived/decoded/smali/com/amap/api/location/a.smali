.class public Lcom/amap/api/location/a;
.super Ljava/lang/Object;
.source "AMapLocationClient.java"


# instance fields
.field private a:Landroid/content/Context;

.field private oN:Lcom/amap/api/location/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/location/a;->a:Landroid/content/Context;

    iget-object p1, p0, Lcom/amap/api/location/a;->a:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/amap/api/location/a;->c(Landroid/content/Context;Landroid/content/Intent;)Lcom/amap/api/location/d;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Context\u53c2\u6570\u4e0d\u80fd\u4e3anull"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationClient"

    const-string v1, "AMapLocationClient 1"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/location/a;->a:Landroid/content/Context;

    iget-object p1, p0, Lcom/amap/api/location/a;->a:Landroid/content/Context;

    invoke-static {p1, p2}, Lcom/amap/api/location/a;->c(Landroid/content/Context;Landroid/content/Intent;)Lcom/amap/api/location/d;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Context\u53c2\u6570\u4e0d\u80fd\u4e3anull"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    const-string p2, "AMapLocationClient"

    const-string v0, "AMapLocationClient 2"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static av(Ljava/lang/String;)V
    .locals 2

    :try_start_0
    sput-object p0, Lcom/amap/api/location/AMapLocationClientOption;->a:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "AMapLocationClient"

    const-string v1, "setApiKey"

    invoke-static {p0, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static c(Landroid/content/Context;Landroid/content/Intent;)Lcom/amap/api/location/d;
    .locals 8

    :try_start_0
    const-string v0, "loc"

    invoke-static {v0}, Ldef/asj;->ej(Ljava/lang/String;)Ldef/ast;

    move-result-object v2

    invoke-static {p0, v2}, Ldef/asd;->h(Landroid/content/Context;Ldef/ast;)V

    invoke-static {p0}, Ldef/asd;->c(Landroid/content/Context;)Z

    move-result v0

    invoke-static {p0}, Ldef/asd;->a(Landroid/content/Context;)V

    if-eqz v0, :cond_0

    const-string v3, "com.amap.api.location.LocationManagerWrapper"

    const-class v4, Ldef/ash;

    const/4 v0, 0x2

    new-array v5, v0, [Ljava/lang/Class;

    const-class v1, Landroid/content/Context;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    const-class v1, Landroid/content/Intent;

    const/4 v7, 0x1

    aput-object v1, v5, v7

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v6

    aput-object p1, v0, v7

    move-object v1, p0

    move-object v6, v0

    invoke-static/range {v1 .. v6}, Ldef/aqb;->a(Landroid/content/Context;Ldef/ast;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/location/d;

    goto :goto_0

    :cond_0
    new-instance v0, Ldef/ash;

    invoke-direct {v0, p0, p1}, Ldef/ash;-><init>(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance v0, Ldef/ash;

    invoke-direct {v0, p0, p1}, Ldef/ash;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    :goto_0
    if-nez v0, :cond_1

    new-instance v0, Ldef/ash;

    invoke-direct {v0, p0, p1}, Ldef/ash;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_1
    return-object v0
.end method


# virtual methods
.method public a(Landroid/app/PendingIntent;Ljava/lang/String;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0, p1, p2}, Lcom/amap/api/location/d;->a(Landroid/app/PendingIntent;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "AMapLocationClient"

    const-string v0, "removeGeoFenceAlert 1"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 2

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0, p1}, Lcom/amap/api/location/d;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "LocationManagerOption\u53c2\u6570\u4e0d\u80fd\u4e3anull"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationClient"

    const-string v1, "setLocationOption"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/amap/api/location/b;)V
    .locals 2

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0, p1}, Lcom/amap/api/location/d;->a(Lcom/amap/api/location/b;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "listener\u53c2\u6570\u4e0d\u80fd\u4e3anull"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationClient"

    const-string v1, "setLocationListener"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;DDFJLandroid/app/PendingIntent;)V
    .locals 12

    move-object v1, p0

    :try_start_0
    iget-object v2, v1, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    move-object v3, p1

    move-wide v4, p2

    move-wide/from16 v6, p4

    move/from16 v8, p6

    move-wide/from16 v9, p7

    move-object/from16 v11, p9

    invoke-interface/range {v2 .. v11}, Lcom/amap/api/location/d;->a(Ljava/lang/String;DDFJLandroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v2, "AMapLocationClient"

    const-string v3, "addGeoFenceAlert"

    invoke-static {v0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Landroid/app/PendingIntent;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0, p1}, Lcom/amap/api/location/d;->b(Landroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationClient"

    const-string v1, "removeGeoFenceAlert 2"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/amap/api/location/b;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0, p1}, Lcom/amap/api/location/d;->b(Lcom/amap/api/location/b;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationClient"

    const-string v1, "unRegisterLocationListener"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    const-string v0, "3.2.0"

    return-object v0
.end method

.method public gi()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0}, Lcom/amap/api/location/d;->gi()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationClient"

    const-string v2, "startLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public gj()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0}, Lcom/amap/api/location/d;->gj()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationClient"

    const-string v2, "stopLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public gk()Lcom/amap/api/location/AMapLocation;
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0}, Lcom/amap/api/location/d;->gk()Lcom/amap/api/location/AMapLocation;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationClient"

    const-string v2, "getLastKnownLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public gl()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0}, Lcom/amap/api/location/d;->gl()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationClient"

    const-string v2, "startAssistantLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public gm()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0}, Lcom/amap/api/location/d;->gl()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationClient"

    const-string v2, "stopAssistantLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public isStarted()Z
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0}, Lcom/amap/api/location/d;->isStarted()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationClient"

    const-string v2, "isStarted"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onDestroy()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/a;->oN:Lcom/amap/api/location/d;

    invoke-interface {v0}, Lcom/amap/api/location/d;->onDestroy()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapLocationClient"

    const-string v2, "onDestroy"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
