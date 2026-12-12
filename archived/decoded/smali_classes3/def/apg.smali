.class public Ldef/apg;
.super Ljava/lang/Object;
.source "GeoFenceManager.java"

# interfaces
.implements Lcom/amap/api/fence/c;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/apg$c;,
        Ldef/apg$a;,
        Ldef/apg$b;
    }
.end annotation


# instance fields
.field volatile a:Z

.field private bCb:Landroid/app/PendingIntent;

.field private bCc:Lcom/amap/api/fence/b;

.field private bCd:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/fence/GeoFence;",
            ">;"
        }
    .end annotation
.end field

.field private bCe:Ldef/apg$c;

.field private bCf:Ldef/apg$a;

.field private bCg:Ldef/apg$b;

.field private bCh:Ldef/aqh;

.field private bCi:Ldef/ari;

.field private bCj:Lcom/amap/api/location/a;

.field volatile bCk:Lcom/amap/api/location/AMapLocation;

.field private bCl:Lcom/amap/api/location/AMapLocationClientOption;

.field private bCm:Lcom/amap/api/location/b;

.field c:J

.field d:I

.field private e:Landroid/content/Context;

.field private g:Ljava/lang/String;

.field private volatile i:I

.field private l:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/apg;->e:Landroid/content/Context;

    iput-object v0, p0, Ldef/apg;->bCb:Landroid/app/PendingIntent;

    iput-object v0, p0, Ldef/apg;->g:Ljava/lang/String;

    iput-object v0, p0, Ldef/apg;->bCc:Lcom/amap/api/fence/b;

    const/4 v1, 0x1

    iput v1, p0, Ldef/apg;->i:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    iput-object v0, p0, Ldef/apg;->bCe:Ldef/apg$c;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Ldef/apg;->l:Ljava/lang/Object;

    iput-object v0, p0, Ldef/apg;->bCf:Ldef/apg$a;

    iput-object v0, p0, Ldef/apg;->bCg:Ldef/apg$b;

    const/4 v1, 0x0

    iput-boolean v1, p0, Ldef/apg;->a:Z

    iput-object v0, p0, Ldef/apg;->bCh:Ldef/aqh;

    iput-object v0, p0, Ldef/apg;->bCi:Ldef/ari;

    iput-object v0, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    iput-object v0, p0, Ldef/apg;->bCk:Lcom/amap/api/location/AMapLocation;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Ldef/apg;->c:J

    iput-object v0, p0, Ldef/apg;->bCl:Lcom/amap/api/location/AMapLocationClientOption;

    iput v1, p0, Ldef/apg;->d:I

    new-instance v0, Ldef/apg$1;

    invoke-direct {v0, p0}, Ldef/apg$1;-><init>(Ldef/apg;)V

    iput-object v0, p0, Ldef/apg;->bCm:Lcom/amap/api/location/b;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/apg;->e:Landroid/content/Context;

    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-nez p1, :cond_0

    new-instance p1, Ldef/apg$c;

    iget-object v0, p0, Ldef/apg;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Ldef/apg$c;-><init>(Ldef/apg;Landroid/os/Looper;)V

    :goto_0
    iput-object p1, p0, Ldef/apg;->bCe:Ldef/apg$c;

    goto :goto_1

    :cond_0
    new-instance p1, Ldef/apg$c;

    invoke-direct {p1, p0}, Ldef/apg$c;-><init>(Ldef/apg;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "AMapLocationManager"

    const-string v1, "init 1"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    :try_start_1
    new-instance p1, Ldef/apg$b;

    const-string v0, "fenceActionThread"

    invoke-direct {p1, v0}, Ldef/apg$b;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Ldef/apg;->bCg:Ldef/apg$b;

    iget-object p1, p0, Ldef/apg;->bCg:Ldef/apg$b;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ldef/apg$b;->setPriority(I)V

    iget-object p1, p0, Ldef/apg;->bCg:Ldef/apg$b;

    invoke-virtual {p1}, Ldef/apg$b;->start()V

    new-instance p1, Ldef/apg$a;

    iget-object v0, p0, Ldef/apg;->bCg:Ldef/apg$b;

    invoke-virtual {v0}, Ldef/apg$b;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Ldef/apg$a;-><init>(Ldef/apg;Landroid/os/Looper;)V

    iput-object p1, p0, Ldef/apg;->bCf:Ldef/apg$a;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    const-string v0, "AMapLocationManager"

    const-string v1, "init 2"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    :try_start_2
    new-instance p1, Ldef/aqh;

    iget-object v0, p0, Ldef/apg;->e:Landroid/content/Context;

    invoke-direct {p1}, Ldef/aqh;-><init>()V

    iput-object p1, p0, Ldef/apg;->bCh:Ldef/aqh;

    new-instance p1, Ldef/ari;

    invoke-direct {p1}, Ldef/ari;-><init>()V

    iput-object p1, p0, Ldef/apg;->bCi:Ldef/ari;

    new-instance p1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object p1, p0, Ldef/apg;->bCl:Lcom/amap/api/location/AMapLocationClientOption;

    new-instance p1, Lcom/amap/api/location/a;

    iget-object v0, p0, Ldef/apg;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/amap/api/location/a;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    iget-object p1, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    iget-object v0, p0, Ldef/apg;->bCm:Lcom/amap/api/location/b;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/a;->a(Lcom/amap/api/location/b;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    return-void

    :catch_2
    move-exception p1

    const-string v0, "AMapLocationManager"

    const-string v1, "init 3"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/amap/api/fence/GeoFence;)I
    .locals 4

    const/16 v0, 0x8

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    if-nez v2, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    :cond_0
    iget-object v2, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v2, "GeoFenceManager"

    const-string v3, "addGeoFence2List"

    invoke-static {p1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {v2, v0, p1, v1}, Ldef/asf;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    :goto_0
    return v0
.end method

.method private a(Landroid/os/Bundle;ZLandroid/app/PendingIntent;)Lcom/amap/api/fence/GeoFence;
    .locals 5

    new-instance v0, Lcom/amap/api/fence/GeoFence;

    invoke-direct {v0}, Lcom/amap/api/fence/GeoFence;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lcom/amap/api/location/DPoint;

    invoke-direct {v2}, Lcom/amap/api/location/DPoint;-><init>()V

    if-eqz p2, :cond_1

    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setType(I)V

    const-string p2, "points"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {v1}, Ldef/asf;->af(Ljava/util/List;)Lcom/amap/api/location/DPoint;

    move-result-object v2

    :cond_0
    invoke-static {v2, v1}, Ldef/asf;->b(Lcom/amap/api/location/DPoint;Ljava/util/List;)F

    move-result p2

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->k(F)V

    invoke-static {v2, v1}, Ldef/asf;->a(Lcom/amap/api/location/DPoint;Ljava/util/List;)F

    move-result p2

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->j(F)V

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setType(I)V

    const-string p2, "point"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lcom/amap/api/location/DPoint;

    if-eqz v2, :cond_2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    const-string p2, "radius"

    const/high16 v3, 0x447a0000    # 1000.0f

    invoke-virtual {p1, p2, v3}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result p2

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setRadius(F)V

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->j(F)V

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->k(F)V

    :goto_0
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->Y(Ljava/lang/String;)V

    iget p2, p0, Ldef/apg;->i:I

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->C(I)V

    const-string p2, "customerId"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->Z(Ljava/lang/String;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->i(Ljava/util/List;)V

    invoke-virtual {v0, v2}, Lcom/amap/api/fence/GeoFence;->a(Lcom/amap/api/location/DPoint;)V

    iget-object p2, p0, Ldef/apg;->g:Ljava/lang/String;

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->aa(Ljava/lang/String;)V

    const-string p2, "expiration"

    const-wide/16 v1, -0x1

    invoke-virtual {p1, p2, v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Lcom/amap/api/fence/GeoFence;->setExpiration(J)V

    if-eqz p3, :cond_3

    invoke-virtual {v0, p3}, Lcom/amap/api/fence/GeoFence;->a(Landroid/app/PendingIntent;)V

    :cond_3
    return-object v0
.end method

.method private a(ILandroid/os/Bundle;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Ldef/apg;->bCe:Ldef/apg$c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/apg;->bCe:Ldef/apg$c;

    invoke-virtual {v0}, Ldef/apg$c;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    iput p1, v0, Landroid/os/Message;->what:I

    invoke-virtual {v0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p1, p0, Ldef/apg;->bCe:Ldef/apg$c;

    invoke-virtual {p1, v0}, Ldef/apg$c;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private ad(Ljava/util/List;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/fence/GeoFence;",
            ">;)I"
        }
    .end annotation

    const/16 v0, 0x8

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    if-nez v2, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/fence/GeoFence;

    invoke-direct {p0, v2}, Ldef/apg;->a(Lcom/amap/api/fence/GeoFence;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :catch_0
    move-exception p1

    const-string v2, "GeoFenceManager"

    const-string v3, "addGeoFenceList"

    invoke-static {p1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {v2, v0, p1, v1}, Ldef/asf;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    :goto_1
    return v0
.end method

.method private c()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/apg;->l:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v1, p0, Ldef/apg;->bCf:Ldef/apg$a;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/apg;->bCf:Ldef/apg$a;

    invoke-virtual {v1, v2}, Ldef/apg$a;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_0
    iput-object v2, p0, Ldef/apg;->bCf:Ldef/apg$a;

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0

    throw v1
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method private c(Lcom/amap/api/fence/GeoFence;)V
    .locals 2

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "geoFence"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const/16 p1, 0x3e9

    invoke-direct {p0, p1, v0}, Ldef/apg;->a(ILandroid/os/Bundle;)V

    return-void
.end method

.method private d()Z
    .locals 5

    iget-object v0, p0, Ldef/apg;->bCk:Lcom/amap/api/location/AMapLocation;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/apg;->bCk:Lcom/amap/api/location/AMapLocation;

    invoke-static {v0}, Ldef/asf;->c(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    iget-wide v2, p0, Ldef/apg;->c:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public D(I)V
    .locals 3

    const/4 v0, 0x7

    if-gt p1, v0, :cond_0

    if-gtz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "activatesAction"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 p1, 0x9

    const-wide/16 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Ldef/apg;->a(ILandroid/os/Bundle;J)V

    return-void
.end method

.method final a()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v0, :cond_2

    :try_start_1
    iget-boolean v0, p0, Ldef/apg;->a:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Ldef/apg;->a(I)V

    iget-object v0, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    invoke-virtual {v0}, Lcom/amap/api/location/a;->gj()V

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/apg;->a:Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_1
    :try_start_2
    iget-object v0, p0, Ldef/apg;->bCl:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->C(Z)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object v0, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    iget-object v1, p0, Ldef/apg;->bCl:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0, v1}, Lcom/amap/api/location/a;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-object v0, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    invoke-virtual {v0}, Lcom/amap/api/location/a;->gi()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    :cond_2
    return-void

    :catch_1
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "doStartOnceLocation"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final a(I)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Ldef/apg;->l:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v1, p0, Ldef/apg;->bCf:Ldef/apg$a;

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/apg;->bCf:Ldef/apg$a;

    invoke-virtual {v1, p1}, Ldef/apg$a;->removeMessages(I)V

    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit v0

    throw p1
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method final a(ILandroid/os/Bundle;J)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Ldef/apg;->l:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v1, p0, Ldef/apg;->bCf:Ldef/apg$a;

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/apg;->bCf:Ldef/apg$a;

    invoke-virtual {v1}, Ldef/apg$a;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    iput p1, v1, Landroid/os/Message;->what:I

    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p1, p0, Ldef/apg;->bCf:Ldef/apg$a;

    invoke-virtual {p1, v1, p3, p4}, Ldef/apg$a;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit v0

    throw p1
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method final a(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "activatesAction"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iget v0, p0, Ldef/apg;->i:I

    if-eq v0, p1, :cond_2

    iget-object v0, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/fence/GeoFence;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/amap/api/fence/GeoFence;->setStatus(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/apg;->bCf:Ldef/apg$a;

    if-eqz v0, :cond_2

    invoke-direct {p0}, Ldef/apg;->d()Z

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    :goto_1
    invoke-virtual {p0, v0, v3, v1, v2}, Ldef/apg;->a(ILandroid/os/Bundle;J)V

    goto :goto_2

    :cond_1
    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ldef/apg;->a(I)V

    goto :goto_1

    :cond_2
    :goto_2
    iput p1, p0, Ldef/apg;->i:I

    return-void
.end method

.method public a(Lcom/amap/api/fence/b;)V
    .locals 0

    iput-object p1, p0, Ldef/apg;->bCc:Lcom/amap/api/fence/b;

    return-void
.end method

.method public ab(Ljava/lang/String;)Landroid/app/PendingIntent;
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ldef/apg;->e:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ldef/apg;->bCb:Landroid/app/PendingIntent;

    iput-object p1, p0, Ldef/apg;->g:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "createPendingIntent"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    iget-object p1, p0, Ldef/apg;->bCb:Landroid/app/PendingIntent;

    return-object p1
.end method

.method final b()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Ldef/apg;->bCk:Lcom/amap/api/location/AMapLocation;

    invoke-static {v0}, Ldef/asf;->c(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ldef/apg;->bCk:Lcom/amap/api/location/AMapLocation;

    iget-object v1, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Ldef/asf;->a(Lcom/amap/api/location/AMapLocation;Ljava/util/List;)F

    move-result v0

    const/high16 v1, 0x447a0000    # 1000.0f

    const/4 v2, 0x7

    cmpg-float v3, v0, v1

    if-gez v3, :cond_1

    invoke-virtual {p0, v2}, Ldef/apg;->a(I)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "interval"

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const/16 v1, 0x8

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v0, v2, v3}, Ldef/apg;->a(ILandroid/os/Bundle;J)V

    goto :goto_0

    :cond_1
    const v3, 0x459c4000    # 5000.0f

    const/4 v4, 0x0

    cmpg-float v3, v0, v3

    if-gez v3, :cond_2

    invoke-virtual {p0, v2}, Ldef/apg;->a(I)V

    const-wide/16 v0, 0x2710

    invoke-virtual {p0, v2, v4, v0, v1}, Ldef/apg;->a(ILandroid/os/Bundle;J)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v2}, Ldef/apg;->a(I)V

    const/high16 v3, 0x457a0000    # 4000.0f

    sub-float/2addr v0, v3

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v0, v3

    mul-float v0, v0, v1

    float-to-long v0, v0

    invoke-virtual {p0, v2, v4, v0, v1}, Ldef/apg;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "doCheckLocationPolicy"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method final b(Landroid/os/Bundle;)V
    .locals 9

    if-eqz p1, :cond_4

    :try_start_0
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "point"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/location/DPoint;

    const-string v1, "customerId"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v4

    const-wide v6, 0x4056800000000000L    # 90.0

    const/4 v1, 0x0

    cmpl-double v8, v4, v6

    if-gtz v8, :cond_2

    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v4

    const-wide v6, -0x3fa9800000000000L    # -90.0

    cmpg-double v8, v4, v6

    if-ltz v8, :cond_2

    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v4

    const-wide v6, 0x4066800000000000L    # 180.0

    cmpl-double v8, v4, v6

    if-gtz v8, :cond_2

    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v4

    const-wide v6, -0x3f99800000000000L    # -180.0

    cmpg-double v8, v4, v6

    if-gez v8, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Ldef/apg;->bCb:Landroid/app/PendingIntent;

    invoke-direct {p0, p1, v1, v0}, Ldef/apg;->a(Landroid/os/Bundle;ZLandroid/app/PendingIntent;)Lcom/amap/api/fence/GeoFence;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/apg;->a(Lcom/amap/api/fence/GeoFence;)I

    move-result v3

    goto :goto_1

    :cond_2
    :goto_0
    const-string p1, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u7ecf\u7eac\u5ea6\u9519\u8bef\uff0c\u4f20\u5165\u7684\u7eac\u5ea6\uff1a"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v5, "\u4f20\u5165\u7684\u7ecf\u5ea6:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {p1, v3, v0, v1}, Ldef/asf;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    :cond_3
    :goto_1
    const-string p1, "errorCode"

    invoke-virtual {v2, p1, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 p1, 0x3e8

    invoke-direct {p0, p1, v2}, Ldef/apg;->a(ILandroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doAddGeoFence_round"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-void
.end method

.method final b(Lcom/amap/api/fence/GeoFence;)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Ldef/apg;->e:Landroid/content/Context;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/apg;->bCb:Landroid/app/PendingIntent;

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->fA()Landroid/app/PendingIntent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "fenceid"

    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->fx()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "customId"

    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->fy()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "event"

    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "fence"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->fA()Landroid/app/PendingIntent;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->fA()Landroid/app/PendingIntent;

    move-result-object p1

    iget-object v1, p0, Ldef/apg;->e:Landroid/content/Context;

    invoke-virtual {p1, v1, v2, v0}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Ldef/apg;->bCb:Landroid/app/PendingIntent;

    iget-object v1, p0, Ldef/apg;->e:Landroid/content/Context;

    invoke-virtual {p1, v1, v2, v0}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "resultTriggerGeoFence"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method final b(Lcom/amap/api/location/AMapLocation;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    if-eqz v0, :cond_3

    iget-object v0, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/fence/GeoFence;

    invoke-static {p1, v1}, Ldef/asf;->b(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/fence/GeoFence;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget v2, p0, Ldef/apg;->i:I

    invoke-static {v1, v2}, Ldef/asf;->a(Lcom/amap/api/fence/GeoFence;I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-direct {p0, v1}, Ldef/apg;->c(Lcom/amap/api/fence/GeoFence;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :catch_0
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/fence/GeoFence;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v1, 0x4

    :try_start_1
    invoke-virtual {v0, v1}, Lcom/amap/api/fence/GeoFence;->setStatus(I)V

    invoke-direct {p0, v0}, Ldef/apg;->c(Lcom/amap/api/fence/GeoFence;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :cond_3
    :goto_2
    return-void

    :catch_1
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doCheckFence"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public b(Lcom/amap/api/location/DPoint;FLjava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_0

    const/high16 p2, 0x447a0000    # 1000.0f

    :cond_0
    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "point"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p1, "radius"

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    const-string p1, "customerId"

    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const-wide/16 p2, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Ldef/apg;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string p3, "addRoundGeoFence"

    invoke-static {p1, p2, p3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/location/DPoint;FILjava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v0, p4, v0

    if-lez v0, :cond_0

    const v0, 0x47435000    # 50000.0f

    cmpl-float v0, p4, v0

    if-lez v0, :cond_1

    :cond_0
    const p4, 0x453b8000    # 3000.0f

    :cond_1
    if-gtz p5, :cond_2

    const/16 p5, 0xa

    :cond_2
    const/16 v0, 0x19

    if-le p5, v0, :cond_3

    const/16 p5, 0x19

    :cond_3
    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "keyword"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "poiType"

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "centerPoint"

    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p1, "aroundRadius"

    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    const-string p1, "size"

    invoke-virtual {v0, p1, p5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "customerId"

    invoke-virtual {v0, p1, p6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x3

    const-wide/16 p2, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Ldef/apg;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string p3, "addNearbyGeoFence"

    invoke-static {p1, p2, p3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 2

    if-gtz p4, :cond_0

    const/16 p4, 0xa

    :cond_0
    const/16 v0, 0x19

    if-le p4, v0, :cond_1

    const/16 p4, 0x19

    :cond_1
    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "keyword"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "poiType"

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "city"

    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "size"

    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "customerId"

    invoke-virtual {v0, p1, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x2

    const-wide/16 p2, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Ldef/apg;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string p3, "addKeywordGeoFence"

    invoke-static {p1, p2, p3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/util/List;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/location/DPoint;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string p1, "points"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const-string p1, "customerId"

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    const-wide/16 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Ldef/apg;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string v0, "addPolygonGeoFence"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final e(Landroid/os/Bundle;)V
    .locals 4

    if-eqz p1, :cond_2

    :try_start_0
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "points"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const-string v1, "customerId"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x2

    if-le v0, v3, :cond_1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/apg;->bCb:Landroid/app/PendingIntent;

    invoke-direct {p0, p1, v2, v0}, Ldef/apg;->a(Landroid/os/Bundle;ZLandroid/app/PendingIntent;)Lcom/amap/api/fence/GeoFence;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/apg;->a(Lcom/amap/api/fence/GeoFence;)I

    move-result v2

    :cond_1
    :goto_0
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "errorCode"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 v0, 0x3e8

    invoke-direct {p0, v0, p1}, Ldef/apg;->a(ILandroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doAddGeoFence_polygon"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method

.method final f(Landroid/os/Bundle;)V
    .locals 12

    if-eqz p1, :cond_7

    :try_start_0
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "keyword"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "poiType"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v0, "centerPoint"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/location/DPoint;

    const-string v1, "aroundRadius"

    const v2, 0x453b8000    # 3000.0f

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v1

    const-string v2, "size"

    const/16 v3, 0xa

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "customerId"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v6, 0x1

    if-nez v3, :cond_6

    if-eqz v0, :cond_6

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v7

    const-wide v9, 0x4056800000000000L    # 90.0

    cmpl-double v3, v7, v9

    if-gtz v3, :cond_5

    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v7

    const-wide v9, -0x3fa9800000000000L    # -90.0

    cmpg-double v3, v7, v9

    if-ltz v3, :cond_5

    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v7

    const-wide v9, 0x4066800000000000L    # 180.0

    cmpl-double v3, v7, v9

    if-gtz v3, :cond_5

    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v7

    const-wide v9, -0x3f99800000000000L    # -180.0

    cmpg-double v3, v7, v9

    if-gez v3, :cond_1

    goto/16 :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v6

    invoke-static {v6, v7}, Ldef/asf;->w(D)D

    move-result-wide v6

    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v8

    invoke-static {v8, v9}, Ldef/asf;->w(D)D

    move-result-wide v8

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->intValue()I

    move-result v0

    iget-object v1, p0, Ldef/apg;->bCh:Ldef/aqh;

    iget-object v3, p0, Ldef/apg;->e:Landroid/content/Context;

    const-string v10, "http://restapi.amap.com/v3/place/around?"

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    move-object v2, v3

    move-object v3, v10

    move-object v6, v11

    invoke-virtual/range {v1 .. v9}, Ldef/aqh;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "customerId"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "pendingIntentAction"

    iget-object v3, p0, Ldef/apg;->g:Ljava/lang/String;

    invoke-virtual {v2, p1, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "expiration"

    const-wide/16 v3, -0x1

    invoke-virtual {v2, p1, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string p1, "activatesAction"

    iget v3, p0, Ldef/apg;->i:I

    invoke-virtual {v2, p1, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "geoRadius"

    const/high16 v3, 0x43480000    # 200.0f

    invoke-virtual {v2, p1, v3}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    iget-object p1, p0, Ldef/apg;->bCi:Ldef/ari;

    invoke-virtual {p1, v0, v1, v2}, Ldef/ari;->b(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I

    move-result p1

    const/16 v0, 0x2710

    if-ne p1, v0, :cond_3

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 v6, 0x10

    goto :goto_1

    :cond_2
    invoke-direct {p0, v1}, Ldef/apg;->ad(Ljava/util/List;)I

    move-result v6

    goto :goto_1

    :cond_3
    invoke-static {p1}, Ldef/asf;->c(I)I

    move-result v6

    goto :goto_1

    :cond_4
    const/4 v6, 0x4

    goto :goto_1

    :cond_5
    :goto_0
    const-string p1, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u7ecf\u7eac\u5ea6\u9519\u8bef\uff0c\u4f20\u5165\u7684\u7eac\u5ea6\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, "\u4f20\u5165\u7684\u7ecf\u5ea6:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {p1, v6, v0, v1}, Ldef/asf;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    :cond_6
    :goto_1
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "errorCode"

    invoke-virtual {p1, v0, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 v0, 0x3e8

    invoke-direct {p0, v0, p1}, Ldef/apg;->a(ILandroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doAddGeoFence_nearby"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_2
    return-void
.end method

.method public fJ()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    invoke-virtual {v0}, Lcom/amap/api/location/a;->gj()V

    iget-object v0, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    invoke-virtual {v0}, Lcom/amap/api/location/a;->onDestroy()V

    iput-object v1, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    :cond_0
    invoke-direct {p0}, Ldef/apg;->c()V

    iget-object v0, p0, Ldef/apg;->bCg:Ldef/apg$b;

    if-eqz v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x12

    if-lt v0, v2, :cond_1

    iget-object v0, p0, Ldef/apg;->bCg:Ldef/apg$b;

    invoke-virtual {v0}, Ldef/apg$b;->quitSafely()Z

    goto :goto_0

    :cond_1
    iget-object v0, p0, Ldef/apg;->bCg:Ldef/apg$b;

    invoke-virtual {v0}, Ldef/apg$b;->quit()Z

    :cond_2
    :goto_0
    iput-object v1, p0, Ldef/apg;->bCg:Ldef/apg$b;

    iget-object v0, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    if-eqz v0, :cond_3

    iget-object v0, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iput-object v1, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    :cond_3
    iput-object v1, p0, Ldef/apg;->bCh:Ldef/aqh;

    iget-object v0, p0, Ldef/apg;->bCb:Landroid/app/PendingIntent;

    if-eqz v0, :cond_4

    iget-object v0, p0, Ldef/apg;->bCb:Landroid/app/PendingIntent;

    invoke-virtual {v0}, Landroid/app/PendingIntent;->cancel()V

    :cond_4
    iput-object v1, p0, Ldef/apg;->bCb:Landroid/app/PendingIntent;

    iput-object v1, p0, Ldef/apg;->l:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "destroy"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final g(Landroid/os/Bundle;)V
    .locals 10

    if-eqz p1, :cond_5

    :try_start_0
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "keyword"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "poiType"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v1, "city"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v1, "size"

    const/16 v2, 0xa

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "customerId"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v9, Landroid/os/Bundle;

    invoke-direct {v9}, Landroid/os/Bundle;-><init>()V

    const-string v2, "customerId"

    invoke-virtual {v9, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "pendingIntentAction"

    iget-object v3, p0, Ldef/apg;->g:Ljava/lang/String;

    invoke-virtual {v9, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "expiration"

    const-wide/16 v3, -0x1

    invoke-virtual {v9, v2, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string v2, "activatesAction"

    iget v3, p0, Ldef/apg;->i:I

    invoke-virtual {v9, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "geoRadius"

    const/high16 v3, 0x447a0000    # 1000.0f

    invoke-virtual {v9, v2, v3}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    iget-object v2, p0, Ldef/apg;->bCh:Ldef/aqh;

    iget-object v3, p0, Ldef/apg;->e:Landroid/content/Context;

    const-string v4, "http://restapi.amap.com/v3/place/text?"

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v0

    move-object v5, v8

    invoke-virtual/range {v1 .. v7}, Ldef/aqh;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_3

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Ldef/apg;->bCi:Ldef/ari;

    invoke-static {v1, p1, v9}, Ldef/ari;->a(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I

    move-result v0

    const/16 v1, 0x2710

    if-ne v0, v1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 p1, 0x10

    goto :goto_1

    :cond_1
    invoke-direct {p0, p1}, Ldef/apg;->ad(Ljava/util/List;)I

    move-result p1

    goto :goto_1

    :cond_2
    invoke-static {v0}, Ldef/asf;->c(I)I

    move-result p1

    goto :goto_1

    :cond_3
    const/4 p1, 0x4

    goto :goto_1

    :cond_4
    :goto_0
    const/4 p1, 0x1

    :goto_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "errorCode"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 p1, 0x3e8

    invoke-direct {p0, p1, v0}, Ldef/apg;->a(ILandroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doAddGeoFence_Keyword"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method

.method final h(Landroid/os/Bundle;)V
    .locals 4

    if-eqz p1, :cond_5

    :try_start_0
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "keyword"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "customerId"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Ldef/apg;->bCh:Ldef/aqh;

    iget-object v2, p0, Ldef/apg;->e:Landroid/content/Context;

    const-string v3, "http://restapi.amap.com/v3/config/district?"

    invoke-virtual {v1, v2, v3, v0}, Ldef/aqh;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v2, "customerId"

    invoke-virtual {v0, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "pendingIntentAction"

    iget-object v2, p0, Ldef/apg;->g:Ljava/lang/String;

    invoke-virtual {v0, p1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "expiration"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, p1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string p1, "activatesAction"

    iget v2, p0, Ldef/apg;->i:I

    invoke-virtual {v0, p1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Ldef/apg;->bCi:Ldef/ari;

    invoke-static {v1, p1, v0}, Ldef/ari;->c(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I

    move-result v0

    const/16 v1, 0x2710

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 p1, 0x10

    goto :goto_1

    :cond_1
    invoke-direct {p0, p1}, Ldef/apg;->ad(Ljava/util/List;)I

    move-result p1

    goto :goto_1

    :cond_2
    invoke-static {v0}, Ldef/asf;->c(I)I

    move-result p1

    goto :goto_1

    :cond_3
    const/4 p1, 0x4

    goto :goto_1

    :cond_4
    :goto_0
    const/4 p1, 0x1

    :goto_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "errorCode"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 p1, 0x3e8

    invoke-direct {p0, p1, v0}, Ldef/apg;->a(ILandroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doAddGeoFence_district"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method

.method final i(Landroid/os/Bundle;)V
    .locals 6

    :try_start_0
    iget-object v0, p0, Ldef/apg;->bCc:Lcom/amap/api/fence/b;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "errorCode"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Ldef/apg;->bCc:Lcom/amap/api/fence/b;

    iget-object v2, p0, Ldef/apg;->bCd:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-interface {v1, v2, v0}, Lcom/amap/api/fence/b;->d(Ljava/util/List;I)V

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/apg;->bCf:Ldef/apg$a;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Ldef/apg;->d()Z

    move-result v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v4, "loc"

    iget-object v5, p0, Ldef/apg;->bCk:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const/4 v0, 0x6

    invoke-virtual {p0, v0, v1, v2, v3}, Ldef/apg;->a(ILandroid/os/Bundle;J)V

    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1, v2, v3}, Ldef/apg;->a(ILandroid/os/Bundle;J)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x7

    invoke-virtual {p0, p1}, Ldef/apg;->a(I)V

    invoke-virtual {p0, p1, v1, v2, v3}, Ldef/apg;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "resultAddGeoFenceFinished"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method final j(Landroid/os/Bundle;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "interval"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iget-object p1, p0, Ldef/apg;->bCl:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocationClientOption;->C(Z)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p1, p0, Ldef/apg;->bCl:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->m(J)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p1, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    iget-object v0, p0, Ldef/apg;->bCl:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/a;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-boolean p1, p0, Ldef/apg;->a:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Ldef/apg;->bCj:Lcom/amap/api/location/a;

    invoke-virtual {p1}, Lcom/amap/api/location/a;->gi()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Ldef/apg;->a:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doStartContinueLocation"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public s(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "keyword"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "customerId"

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x4

    const-wide/16 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v2}, Ldef/apg;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string v0, "addDistricetGeoFence"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
