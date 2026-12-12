.class public Lcom/amap/api/location/APSService;
.super Landroid/app/Service;
.source "APSService.java"


# instance fields
.field private oS:Lcom/amap/api/location/c;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method


# virtual methods
.method public I(Landroid/content/Context;)V
    .locals 7

    :try_start_0
    invoke-static {p1}, Ldef/asd;->bR(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "loc"

    invoke-static {v0}, Ldef/asj;->ej(Ljava/lang/String;)Ldef/ast;

    move-result-object v2

    const-string v3, "com.amap.api.location.APSServiceWrapper"

    const-class v4, Ldef/asi;

    const/4 v0, 0x1

    new-array v5, v0, [Ljava/lang/Class;

    const-class v1, Landroid/content/Context;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v6

    move-object v1, p1

    move-object v6, v0

    invoke-static/range {v1 .. v6}, Ldef/aqb;->a(Landroid/content/Context;Ldef/ast;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/location/c;

    :goto_0
    iput-object p1, p0, Lcom/amap/api/location/APSService;->oS:Lcom/amap/api/location/c;

    goto :goto_1

    :cond_0
    iget-object p1, p0, Lcom/amap/api/location/APSService;->oS:Lcom/amap/api/location/c;

    if-nez p1, :cond_1

    new-instance p1, Ldef/asi;

    invoke-direct {p1, p0}, Ldef/asi;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_1
    :goto_1
    :try_start_1
    iget-object p1, p0, Lcom/amap/api/location/APSService;->oS:Lcom/amap/api/location/c;

    if-nez p1, :cond_2

    new-instance p1, Ldef/asi;

    invoke-direct {p1, p0}, Ldef/asi;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/location/APSService;->oS:Lcom/amap/api/location/c;

    :cond_2
    iget-object p1, p0, Lcom/amap/api/location/APSService;->oS:Lcom/amap/api/location/c;

    invoke-interface {p1}, Lcom/amap/api/location/c;->onCreate()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    const-string v0, "APSService"

    const-string v1, "onCreate"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/APSService;->oS:Lcom/amap/api/location/c;

    invoke-interface {v0, p1}, Lcom/amap/api/location/c;->onBind(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string v0, "APSService"

    const-string v1, "onBind"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 0

    invoke-virtual {p0, p0}, Lcom/amap/api/location/APSService;->I(Landroid/content/Context;)V

    return-void
.end method

.method public onDestroy()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/APSService;->oS:Lcom/amap/api/location/c;

    invoke-interface {v0}, Lcom/amap/api/location/c;->onDestroy()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "APSService"

    const-string v2, "onDestroy"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/location/APSService;->oS:Lcom/amap/api/location/c;

    invoke-interface {v0, p1, p2, p3}, Lcom/amap/api/location/c;->onStartCommand(Landroid/content/Intent;II)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "APSService"

    const-string v2, "onStartCommand"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method
