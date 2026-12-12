.class public final Ldef/arh;
.super Ljava/lang/Object;
.source "AMapSensorManager.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field private a:Landroid/content/Context;

.field private bEC:Landroid/hardware/SensorManager;

.field private bED:Landroid/hardware/Sensor;

.field private bEE:Landroid/hardware/Sensor;

.field private bEF:Landroid/hardware/Sensor;

.field private bEG:F

.field private bEH:D

.field private bEI:D

.field private bEJ:D

.field private bEK:D

.field private bEL:[D

.field private volatile bEM:D

.field private f:Z

.field private g:D

.field private h:F

.field private od:F

.field private q:J

.field private r:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/arh;->a:Landroid/content/Context;

    iput-object v0, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    iput-object v0, p0, Ldef/arh;->bED:Landroid/hardware/Sensor;

    iput-object v0, p0, Ldef/arh;->bEE:Landroid/hardware/Sensor;

    iput-object v0, p0, Ldef/arh;->bEF:Landroid/hardware/Sensor;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/arh;->f:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldef/arh;->g:D

    const/4 v2, 0x0

    iput v2, p0, Ldef/arh;->h:F

    const v3, 0x447d5000    # 1013.25f

    iput v3, p0, Ldef/arh;->od:F

    iput v2, p0, Ldef/arh;->bEG:F

    iput-wide v0, p0, Ldef/arh;->bEH:D

    iput-wide v0, p0, Ldef/arh;->bEI:D

    iput-wide v0, p0, Ldef/arh;->bEJ:D

    iput-wide v0, p0, Ldef/arh;->bEK:D

    const/4 v2, 0x3

    new-array v2, v2, [D

    iput-object v2, p0, Ldef/arh;->bEL:[D

    iput-wide v0, p0, Ldef/arh;->bEM:D

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldef/arh;->q:J

    iput-wide v0, p0, Ldef/arh;->r:J

    :try_start_0
    iput-object p1, p0, Ldef/arh;->a:Landroid/content/Context;

    iget-object p1, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    if-nez p1, :cond_0

    iget-object p1, p0, Ldef/arh;->a:Landroid/content/Context;

    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_3

    :cond_0
    :try_start_1
    iget-object p1, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Ldef/arh;->bED:Landroid/hardware/Sensor;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :try_start_2
    iget-object p1, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    const/16 v0, 0xb

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Ldef/arh;->bEE:Landroid/hardware/Sensor;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :try_start_3
    iget-object p1, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Ldef/arh;->bEF:Landroid/hardware/Sensor;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_0

    :catch_2
    return-void

    :catch_3
    move-exception p1

    const-string v0, "AMapSensorManager"

    const-string v1, "<init>"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public final Wh()F
    .locals 1

    iget v0, p0, Ldef/arh;->h:F

    return v0
.end method

.method public final Wi()F
    .locals 1

    iget v0, p0, Ldef/arh;->bEG:F

    return v0
.end method

.method public final Wj()D
    .locals 2

    iget-wide v0, p0, Ldef/arh;->bEK:D

    return-wide v0
.end method

.method public final a()V
    .locals 5

    iget-object v0, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Ldef/arh;->f:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/arh;->f:Z

    const/4 v1, 0x3

    :try_start_0
    iget-object v2, p0, Ldef/arh;->bED:Landroid/hardware/Sensor;

    if-eqz v2, :cond_0

    iget-object v2, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    iget-object v3, p0, Ldef/arh;->bED:Landroid/hardware/Sensor;

    invoke-virtual {v2, p0, v3, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    const-string v3, "AMapSensorManager"

    const-string v4, "registerListener mPressure"

    invoke-static {v2, v3, v4}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    :try_start_1
    iget-object v2, p0, Ldef/arh;->bEE:Landroid/hardware/Sensor;

    if-eqz v2, :cond_1

    iget-object v2, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    iget-object v3, p0, Ldef/arh;->bEE:Landroid/hardware/Sensor;

    invoke-virtual {v2, p0, v3, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    const-string v2, "AMapSensorManager"

    const-string v3, "registerListener mRotationVector"

    invoke-static {v1, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    :try_start_2
    iget-object v1, p0, Ldef/arh;->bEF:Landroid/hardware/Sensor;

    if-eqz v1, :cond_2

    iget-object v1, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    iget-object v2, p0, Ldef/arh;->bEF:Landroid/hardware/Sensor;

    invoke-virtual {v1, p0, v2, v0}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    :cond_2
    return-void

    :catch_2
    move-exception v0

    const-string v1, "AMapSensorManager"

    const-string v2, "registerListener mAcceleroMeterVector"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final a(F)V
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    const p1, 0x447d5000    # 1013.25f

    iput p1, p0, Ldef/arh;->od:F

    return-void

    :cond_0
    iput p1, p0, Ldef/arh;->od:F

    return-void
.end method

.method public final b(D)D
    .locals 2

    iget-wide v0, p0, Ldef/arh;->g:D

    add-double/2addr p1, v0

    return-wide p1
.end method

.method public final c()V
    .locals 2

    iget-object v0, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Ldef/arh;->f:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/arh;->f:Z

    :try_start_0
    iget-object v0, p0, Ldef/arh;->bED:Landroid/hardware/Sensor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    iget-object v1, p0, Ldef/arh;->bED:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    :try_start_1
    iget-object v0, p0, Ldef/arh;->bEE:Landroid/hardware/Sensor;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    iget-object v1, p0, Ldef/arh;->bEE:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    :try_start_2
    iget-object v0, p0, Ldef/arh;->bEF:Landroid/hardware/Sensor;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    iget-object v1, p0, Ldef/arh;->bEF:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_2
    return-void
.end method

.method public final f()V
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Ldef/arh;->c()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/arh;->bED:Landroid/hardware/Sensor;

    iput-object v0, p0, Ldef/arh;->bEE:Landroid/hardware/Sensor;

    iput-object v0, p0, Ldef/arh;->bEC:Landroid/hardware/SensorManager;

    iput-object v0, p0, Ldef/arh;->bEF:Landroid/hardware/Sensor;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/arh;->f:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "AMapSensorManager"

    const-string v2, "destroy"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 11

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_7

    const/4 v1, 0x6

    if-eq v0, v1, :cond_4

    const/16 v1, 0xb

    if-eq v0, v1, :cond_1

    goto/16 :goto_3

    :cond_1
    :try_start_0
    iget-object v0, p0, Ldef/arh;->bEE:Landroid/hardware/Sensor;

    if-eqz v0, :cond_3

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    if-eqz p1, :cond_3

    const/16 v0, 0x9

    new-array v0, v0, [F

    invoke-static {v0, p1}, Landroid/hardware/SensorManager;->getRotationMatrixFromVector([F[F)V

    const/4 p1, 0x3

    new-array p1, p1, [F

    invoke-static {v0, p1}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    aget p1, p1, v2

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float p1, v0

    iput p1, p0, Ldef/arh;->bEG:F

    iget p1, p0, Ldef/arh;->bEG:F

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    iget p1, p0, Ldef/arh;->bEG:F

    :goto_0
    float-to-double v0, p1

    goto :goto_1

    :cond_2
    iget p1, p0, Ldef/arh;->bEG:F

    const/high16 v0, 0x43b40000    # 360.0f

    add-float/2addr p1, v0

    goto :goto_0

    :goto_1
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-float p1, v0

    iput p1, p0, Ldef/arh;->bEG:F
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return-void

    :catch_0
    move-exception p1

    const-string v0, "AMapSensorManager"

    const-string v1, "doComputeBearing"

    :goto_2
    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    :try_start_1
    iget-object v0, p0, Ldef/arh;->bED:Landroid/hardware/Sensor;

    if-eqz v0, :cond_6

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    if-eqz p1, :cond_5

    aget v0, p1, v2

    iput v0, p0, Ldef/arh;->h:F

    :cond_5
    if-eqz p1, :cond_6

    iget v0, p0, Ldef/arh;->od:F

    aget p1, p1, v2

    invoke-static {v0, p1}, Landroid/hardware/SensorManager;->getAltitude(FF)F

    move-result p1

    invoke-static {p1}, Ldef/asf;->au(F)F

    move-result p1

    float-to-double v0, p1

    iput-wide v0, p0, Ldef/arh;->g:D
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :cond_6
    return-void

    :catch_1
    move-exception p1

    const-string v0, "AMapSensorManager"

    const-string v1, "doComputeAltitude"

    goto :goto_2

    :cond_7
    :try_start_2
    iget-object v0, p0, Ldef/arh;->bEF:Landroid/hardware/Sensor;

    if-eqz v0, :cond_8

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    iget-object v0, p0, Ldef/arh;->bEL:[D

    iget-object v3, p0, Ldef/arh;->bEL:[D

    aget-wide v4, v3, v2

    const-wide v6, 0x3fe99999a0000000L    # 0.800000011920929

    mul-double v4, v4, v6

    aget v3, p1, v2
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    const v8, 0x3e4ccccc    # 0.19999999f

    mul-float v3, v3, v8

    float-to-double v9, v3

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    const/4 v3, 0x0

    add-double/2addr v4, v9

    :try_start_3
    aput-wide v4, v0, v2

    iget-object v0, p0, Ldef/arh;->bEL:[D

    iget-object v3, p0, Ldef/arh;->bEL:[D

    aget-wide v4, v3, v1

    mul-double v4, v4, v6

    aget v3, p1, v1
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    mul-float v3, v3, v8

    float-to-double v9, v3

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    const/4 v3, 0x0

    add-double/2addr v4, v9

    :try_start_4
    aput-wide v4, v0, v1

    iget-object v0, p0, Ldef/arh;->bEL:[D

    iget-object v3, p0, Ldef/arh;->bEL:[D

    const/4 v4, 0x2

    aget-wide v9, v3, v4

    mul-double v9, v9, v6

    aget v3, p1, v4
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_2

    mul-float v3, v3, v8

    float-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    const/4 v3, 0x0

    add-double/2addr v9, v5

    :try_start_5
    aput-wide v9, v0, v4

    aget v0, p1, v2

    float-to-double v5, v0

    iget-object v0, p0, Ldef/arh;->bEL:[D

    aget-wide v2, v0, v2
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_2

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    const/4 v0, 0x0

    sub-double/2addr v5, v2

    :try_start_6
    iput-wide v5, p0, Ldef/arh;->bEH:D

    aget v0, p1, v1

    float-to-double v2, v0

    iget-object v0, p0, Ldef/arh;->bEL:[D

    aget-wide v5, v0, v1
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    const/4 v0, 0x0

    sub-double/2addr v2, v5

    :try_start_7
    iput-wide v2, p0, Ldef/arh;->bEI:D

    aget p1, p1, v4

    float-to-double v0, p1

    iget-object p1, p0, Ldef/arh;->bEL:[D

    aget-wide v2, p1, v4
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    const/4 p1, 0x0

    sub-double/2addr v0, v2

    :try_start_8
    iput-wide v0, p0, Ldef/arh;->bEJ:D

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ldef/arh;->q:J

    const/4 p1, 0x0

    sub-long v2, v0, v2

    const-wide/16 v4, 0x64

    cmp-long p1, v2, v4

    if-ltz p1, :cond_8

    iget-wide v2, p0, Ldef/arh;->bEH:D

    iget-wide v4, p0, Ldef/arh;->bEH:D

    mul-double v2, v2, v4

    iget-wide v4, p0, Ldef/arh;->bEI:D

    iget-wide v6, p0, Ldef/arh;->bEI:D

    mul-double v4, v4, v6

    const/4 p1, 0x0

    add-double/2addr v2, v4

    iget-wide v4, p0, Ldef/arh;->bEJ:D

    iget-wide v6, p0, Ldef/arh;->bEJ:D

    mul-double v4, v4, v6

    const/4 p1, 0x0

    add-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    iget-wide v4, p0, Ldef/arh;->r:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    iput-wide v4, p0, Ldef/arh;->r:J

    iput-wide v0, p0, Ldef/arh;->q:J

    iget-wide v0, p0, Ldef/arh;->bEM:D

    const/4 p1, 0x0

    add-double/2addr v0, v2

    iput-wide v0, p0, Ldef/arh;->bEM:D

    iget-wide v0, p0, Ldef/arh;->r:J

    const-wide/16 v2, 0x1e

    cmp-long p1, v0, v2

    if-ltz p1, :cond_8

    iget-wide v0, p0, Ldef/arh;->bEM:D

    iget-wide v2, p0, Ldef/arh;->r:J
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_2

    long-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    :try_start_9
    iput-wide v0, p0, Ldef/arh;->bEK:D

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldef/arh;->bEM:D

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldef/arh;->r:J
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_2

    :cond_8
    return-void

    :catch_2
    move-exception p1

    const-string v0, "AMapSensorManager"

    const-string v1, "accelerometer"

    invoke-static {p1, v0, v1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    return-void
.end method
