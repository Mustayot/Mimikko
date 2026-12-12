.class public final Ldef/aso;
.super Ljava/lang/Object;
.source "LastLocationManager.java"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private bGv:Ldef/ars;

.field private bGw:Ldef/ars;

.field private bGx:Ldef/apn;

.field private f:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/aso;->b:Ljava/lang/String;

    iput-object v0, p0, Ldef/aso;->bGv:Ldef/ars;

    iput-object v0, p0, Ldef/aso;->bGw:Ldef/ars;

    iput-object v0, p0, Ldef/aso;->bGx:Ldef/apn;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldef/aso;->f:J

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ldef/aso;->a:Landroid/content/Context;

    :try_start_0
    const-string v0, "MD5"

    iget-object v1, p0, Ldef/aso;->a:Landroid/content/Context;

    invoke-static {v1}, Ldef/asv;->q(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/arn;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/aso;->b:Ljava/lang/String;

    const-class v0, Ldef/art;

    invoke-static {v0}, Ldef/apn;->V(Ljava/lang/Class;)Ldef/apm;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Ldef/apn;

    invoke-static {}, Ldef/asf;->j()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v0, v2}, Ldef/apn;-><init>(Landroid/content/Context;Ldef/apm;Ljava/lang/String;)V

    iput-object v1, p0, Ldef/aso;->bGx:Ldef/apn;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    const-string v0, "LastLocationManager"

    const-string v1, "<init>:DBOperation"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized WJ()Ldef/ars;
    .locals 6

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ldef/aso;->a:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    monitor-exit p0

    return-object v1

    :cond_0
    :try_start_1
    iget-object v0, p0, Ldef/aso;->bGx:Ldef/apn;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    monitor-exit p0

    return-object v1

    :cond_1
    :try_start_2
    iget-object v0, p0, Ldef/aso;->bGx:Ldef/apn;

    const-string v2, "_id=1"

    const-class v3, Ldef/ars;

    invoke-virtual {v0, v2, v3}, Ldef/apn;->g(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_4

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/ars;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v0}, Ldef/ars;->c()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldef/asw;->b(Ljava/lang/String;)[B

    move-result-object v2

    if-eqz v2, :cond_2

    array-length v3, v2

    if-lez v3, :cond_2

    iget-object v3, p0, Ldef/aso;->b:Ljava/lang/String;

    invoke-static {v2, v3}, Ldef/arn;->e([BLjava/lang/String;)[B

    move-result-object v2

    if-eqz v2, :cond_2

    array-length v3, v2

    if-lez v3, :cond_2

    new-instance v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v3, v1

    :goto_0
    invoke-virtual {v0}, Ldef/ars;->b()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldef/asw;->b(Ljava/lang/String;)[B

    move-result-object v2

    if-eqz v2, :cond_3

    array-length v4, v2

    if-lez v4, :cond_3

    iget-object v4, p0, Ldef/aso;->b:Ljava/lang/String;

    invoke-static {v2, v4}, Ldef/arn;->e([BLjava/lang/String;)[B

    move-result-object v2

    if-eqz v2, :cond_3

    array-length v4, v2

    if-lez v4, :cond_3

    new-instance v1, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v1, v2, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    :cond_3
    invoke-virtual {v0, v1}, Ldef/ars;->a(Ljava/lang/String;)V

    move-object v1, v3

    goto :goto_1

    :cond_4
    move-object v0, v1

    :goto_1
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    new-instance v2, Lcom/amap/api/location/AMapLocation;

    const-string v3, ""

    invoke-direct {v2, v3}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v3}, Ldef/asj;->a(Lcom/amap/api/location/AMapLocation;Lorg/json/JSONObject;)V

    invoke-static {v2}, Ldef/asf;->d(Lcom/amap/api/location/AMapLocation;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0, v2}, Ldef/ars;->b(Lcom/amap/api/location/AMapLocation;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :catch_0
    move-exception v1

    goto :goto_2

    :catch_1
    move-exception v0

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    :goto_2
    :try_start_4
    const-string v2, "LastLocationManager"

    const-string v3, "readLastFix"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_5
    :goto_3
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized b(Ldef/ars;)V
    .locals 5

    monitor-enter p0

    if-eqz p1, :cond_4

    :try_start_0
    invoke-virtual {p1}, Ldef/ars;->Wv()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    invoke-static {v0}, Ldef/asf;->c(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Ldef/aso;->bGx:Ldef/apn;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p1}, Ldef/ars;->Wv()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->gh()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ldef/ars;->b()Ljava/lang/String;

    move-result-object v1

    iput-object p1, p0, Ldef/aso;->bGw:Ldef/ars;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v2, 0x0

    if-nez p1, :cond_1

    const-string p1, "UTF-8"

    invoke-virtual {v0, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    iget-object v0, p0, Ldef/aso;->b:Ljava/lang/String;

    invoke-static {p1, v0}, Ldef/arn;->d([BLjava/lang/String;)[B

    move-result-object p1

    invoke-static {p1}, Ldef/asw;->a([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "UTF-8"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    iget-object v1, p0, Ldef/aso;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Ldef/arn;->d([BLjava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Ldef/asw;->a([B)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object p1, v2

    :cond_2
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    new-instance v0, Ldef/ars;

    invoke-direct {v0}, Ldef/ars;-><init>()V

    invoke-virtual {v0, p1}, Ldef/ars;->b(Ljava/lang/String;)V

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ldef/ars;->a(J)V

    invoke-virtual {v0, v2}, Ldef/ars;->a(Ljava/lang/String;)V

    iget-object p1, p0, Ldef/aso;->bGx:Ldef/apn;

    const-string v1, "_id=1"

    invoke-virtual {p1, v0, v1}, Ldef/apn;->a(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/aso;->f:J
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_1
    const-string v0, "LastLocationManager"

    const-string v1, "saveLastFix"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw p1

    :cond_4
    :goto_2
    monitor-exit p0

    return-void
.end method


# virtual methods
.method public final declared-synchronized Wv()Lcom/amap/api/location/AMapLocation;
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ldef/aso;->bGv:Ldef/ars;

    if-nez v0, :cond_0

    invoke-direct {p0}, Ldef/aso;->WJ()Ldef/ars;

    move-result-object v0

    iput-object v0, p0, Ldef/aso;->bGv:Ldef/ars;

    :cond_0
    iget-object v0, p0, Ldef/aso;->bGv:Ldef/ars;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    monitor-exit p0

    return-object v1

    :cond_1
    :try_start_1
    iget-object v0, p0, Ldef/aso;->bGv:Ldef/ars;

    invoke-virtual {v0}, Ldef/ars;->Wv()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    invoke-static {v0}, Ldef/asf;->c(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_2

    monitor-exit p0

    return-object v1

    :cond_2
    :try_start_2
    iget-object v0, p0, Ldef/aso;->bGv:Ldef/ars;

    invoke-virtual {v0}, Ldef/ars;->Wv()Lcom/amap/api/location/AMapLocation;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized a(Ldef/ars;)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ldef/aso;->a:Landroid/content/Context;

    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ldef/ars;->Wv()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    invoke-static {v0}, Ldef/asf;->c(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Ldef/ars;->Wv()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->fS()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_1
    iput-object p1, p0, Ldef/aso;->bGv:Ldef/ars;

    iget-object v0, p0, Ldef/aso;->bGw:Ldef/ars;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/aso;->bGw:Ldef/ars;

    invoke-virtual {v0}, Ldef/ars;->Wv()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    invoke-virtual {p1}, Ldef/ars;->Wv()Lcom/amap/api/location/AMapLocation;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/asf;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)F

    move-result v0
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/high16 v1, 0x42480000    # 50.0f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    :try_start_2
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    iget-wide v2, p0, Ldef/aso;->f:J

    const/4 v4, 0x0

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    invoke-direct {p0, p1}, Ldef/aso;->b(Ldef/ars;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    monitor-exit p0

    return-void

    :catch_0
    move-exception p1

    :try_start_3
    const-string v0, "LastLocationManager"

    const-string v1, "setLastFix"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    :cond_3
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized b()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ldef/aso;->bGv:Ldef/ars;

    invoke-direct {p0, v0}, Ldef/aso;->b(Ldef/ars;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldef/aso;->f:J
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_1
    const-string v1, "LastLocationManager"

    const-string v2, "destroy"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :goto_0
    monitor-exit p0

    throw v0
.end method

.method public final ek(Ljava/lang/String;)Lcom/amap/api/location/AMapLocation;
    .locals 7

    iget-object v0, p0, Ldef/aso;->bGv:Ldef/ars;

    if-nez v0, :cond_0

    invoke-direct {p0}, Ldef/aso;->WJ()Ldef/ars;

    move-result-object v0

    iput-object v0, p0, Ldef/aso;->bGv:Ldef/ars;

    :cond_0
    iget-object v0, p0, Ldef/aso;->bGv:Ldef/ars;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Ldef/aso;->bGv:Ldef/ars;

    invoke-virtual {v0}, Ldef/ars;->Wv()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x4

    if-eqz v0, :cond_2

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v3

    iget-object p1, p0, Ldef/aso;->bGv:Ldef/ars;

    invoke-virtual {p1}, Ldef/ars;->d()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x7530

    cmp-long p1, v3, v5

    if-gtz p1, :cond_3

    :goto_0
    iget-object p1, p0, Ldef/aso;->bGv:Ldef/ars;

    invoke-virtual {p1}, Ldef/ars;->Wv()Lcom/amap/api/location/AMapLocation;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocation;->F(I)V

    goto :goto_1

    :cond_2
    invoke-static {}, Ldef/aro;->Ws()Ldef/aro;

    iget-object v0, p0, Ldef/aso;->bGv:Ldef/ars;

    invoke-virtual {v0}, Ldef/ars;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/aro;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    :goto_1
    return-object v1
.end method
