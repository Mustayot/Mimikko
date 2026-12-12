.class public final Ldef/arf;
.super Ljava/lang/Object;
.source "LocFilter.java"


# static fields
.field private static bEz:Ldef/arf;


# instance fields
.field private bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

.field private c:J

.field private d:J

.field private e:Z

.field private f:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldef/arf;->c:J

    iput-wide v0, p0, Ldef/arf;->d:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/arf;->e:Z

    const/4 v0, 0x0

    iput v0, p0, Ldef/arf;->f:I

    return-void
.end method

.method public static declared-synchronized Wg()Ldef/arf;
    .locals 2

    const-class v0, Ldef/arf;

    monitor-enter v0

    :try_start_0
    sget-object v1, Ldef/arf;->bEz:Ldef/arf;

    if-nez v1, :cond_0

    new-instance v1, Ldef/arf;

    invoke-direct {v1}, Ldef/arf;-><init>()V

    sput-object v1, Ldef/arf;->bEz:Ldef/arf;

    :cond_0
    sget-object v1, Ldef/arf;->bEz:Ldef/arf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private c(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 2

    invoke-static {p1}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Ldef/arf;->e:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/arz;->b(J)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fS()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fS()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_2

    :cond_0
    const/4 v0, 0x2

    goto :goto_0

    :cond_1
    iget v0, p0, Ldef/arf;->f:I

    :goto_0
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->F(I)V

    :cond_2
    return-object p1
.end method

.method public static d(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 0

    return-object p0
.end method


# virtual methods
.method public final a(Z)V
    .locals 0

    iput-boolean p1, p0, Ldef/arf;->e:Z

    return-void
.end method

.method public final declared-synchronized b(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    :try_start_0
    iget-object v2, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-static {v2}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-static/range {p1 .. p1}, Ldef/asf;->e(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getTime()J

    move-result-wide v2

    iget-object v4, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v4}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getTime()J

    move-result-wide v4

    const/high16 v6, 0x43960000    # 300.0f

    cmp-long v7, v2, v4

    if-nez v7, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getAccuracy()F

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmpg-float v2, v2, v6

    if-gez v2, :cond_1

    monitor-exit p0

    return-object v0

    :cond_1
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getProvider()Ljava/lang/String;

    move-result-object v2

    const-string v3, "gps"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    iput-wide v2, v1, Ldef/arf;->c:J

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_2
    :try_start_2
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->b()I

    move-result v2

    iget-object v3, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->b()I

    move-result v3

    if-eq v2, v3, :cond_3

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    iput-wide v2, v1, Ldef/arf;->c:J

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_3
    :try_start_3
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->gf()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->gf()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->gf()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    iput-wide v2, v1, Ldef/arf;->c:J

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_4
    :try_start_4
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->fS()I

    move-result v2

    iput v2, v1, Ldef/arf;->f:I

    iget-object v2, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-static {v0, v2}, Ldef/asf;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)F

    move-result v2

    iget-object v3, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getAccuracy()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->getAccuracy()F

    move-result v4

    sub-float v5, v4, v3

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v7

    iget-wide v9, v1, Ldef/arf;->c:J

    const/4 v11, 0x0

    sub-long v9, v7, v9

    const/high16 v11, 0x42ca0000    # 101.0f

    const-wide/16 v12, 0x7530

    const-wide/16 v14, 0x0

    const v16, 0x43958000    # 299.0f

    cmpg-float v11, v3, v11

    if-gez v11, :cond_5

    cmpl-float v11, v4, v16

    if-gtz v11, :cond_6

    :cond_5
    cmpl-float v11, v3, v16

    if-lez v11, :cond_9

    cmpl-float v11, v4, v16

    if-lez v11, :cond_9

    :cond_6
    iget-wide v2, v1, Ldef/arf;->d:J

    cmp-long v4, v2, v14

    if-nez v4, :cond_7

    iput-wide v7, v1, Ldef/arf;->d:J

    goto :goto_0

    :cond_7
    iget-wide v2, v1, Ldef/arf;->d:J

    const/4 v4, 0x0

    sub-long v2, v7, v2

    cmp-long v4, v2, v12

    if-lez v4, :cond_8

    iput-wide v7, v1, Ldef/arf;->c:J

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iput-wide v14, v1, Ldef/arf;->d:J

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_8
    :goto_0
    :try_start_5
    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-direct {v1, v0}, Ldef/arf;->c(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_9
    const/high16 v11, 0x42c80000    # 100.0f

    cmpg-float v11, v4, v11

    if-gez v11, :cond_a

    cmpl-float v11, v3, v16

    if-lez v11, :cond_a

    :try_start_6
    iput-wide v7, v1, Ldef/arf;->c:J

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iput-wide v14, v1, Ldef/arf;->d:J

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_a
    cmpg-float v11, v4, v16

    if-gtz v11, :cond_b

    :try_start_7
    iput-wide v14, v1, Ldef/arf;->d:J

    :cond_b
    const/high16 v11, 0x41200000    # 10.0f

    cmpg-float v11, v2, v11

    if-gez v11, :cond_e

    float-to-double v14, v2

    const-wide v16, 0x3fb999999999999aL    # 0.1

    cmpl-double v2, v14, v16

    if-lez v2, :cond_e

    const/high16 v2, 0x40a00000    # 5.0f

    cmpl-float v2, v4, v2

    if-lez v2, :cond_e

    const/high16 v2, -0x3c6a0000    # -300.0f

    cmpl-float v2, v5, v2

    if-ltz v2, :cond_c

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-direct {v1, v0}, Ldef/arf;->c(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_c
    div-float/2addr v3, v4

    const/high16 v2, 0x40000000    # 2.0f

    cmpl-float v2, v3, v2

    if-ltz v2, :cond_d

    :try_start_8
    iput-wide v7, v1, Ldef/arf;->c:J

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_d
    :try_start_9
    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-direct {v1, v0}, Ldef/arf;->c(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_e
    cmpl-float v2, v5, v6

    if-ltz v2, :cond_10

    cmp-long v2, v9, v12

    if-ltz v2, :cond_f

    :try_start_a
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    iput-wide v2, v1, Ldef/arf;->c:J

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_f
    :try_start_b
    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    invoke-direct {v1, v0}, Ldef/arf;->c(Lcom/autonavi/aps/amapapi/model/AMapLocationServer;)Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    move-result-object v0

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_10
    :try_start_c
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    iput-wide v2, v1, Ldef/arf;->c:J

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_11
    :goto_1
    :try_start_d
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v2

    iput-wide v2, v1, Ldef/arf;->c:J

    iput-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    iget-object v0, v1, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized b()V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Ldef/arf;->bEA:Lcom/autonavi/aps/amapapi/model/AMapLocationServer;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldef/arf;->c:J

    iput-wide v0, p0, Ldef/arf;->d:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
