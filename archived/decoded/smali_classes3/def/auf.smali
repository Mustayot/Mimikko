.class public Ldef/auf;
.super Ljava/lang/Object;
.source "AccelHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/auf$b;,
        Ldef/auf$a;
    }
.end annotation


# static fields
.field private static bPA:F = 0.0f

.field private static bPB:F = 0.0f

.field private static bPC:F = 0.0f

.field private static bPD:F = 0.0f

.field private static bPE:J = -0x1L

.field private static bPF:F

.field private static bPv:F

.field private static bPw:F

.field private static bPx:F

.field private static bPy:F

.field private static bPz:F


# instance fields
.field private bPG:Ldef/auf$b;

.field private bPH:Landroid/hardware/SensorManager;

.field private bPI:[F

.field private bPJ:[F

.field private bPK:Z

.field private final bPL:Landroid/content/Context;

.field private final bPM:Landroid/hardware/Sensor;

.field private final bPN:Landroid/hardware/Sensor;

.field private bPO:[F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 46
    new-array v1, v0, [F

    iput-object v1, p0, Ldef/auf;->bPI:[F

    .line 47
    new-array v1, v0, [F

    iput-object v1, p0, Ldef/auf;->bPJ:[F

    .line 53
    new-array v0, v0, [F

    iput-object v0, p0, Ldef/auf;->bPO:[F

    .line 56
    new-instance v0, Ldef/auf$b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ldef/auf$b;-><init>(Ldef/auf;Ldef/auf$1;)V

    iput-object v0, p0, Ldef/auf;->bPG:Ldef/auf$b;

    const-string v0, "sensor"

    .line 57
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Ldef/auf;->bPH:Landroid/hardware/SensorManager;

    .line 59
    iput-object p1, p0, Ldef/auf;->bPL:Landroid/content/Context;

    .line 60
    iget-object p1, p0, Ldef/auf;->bPH:Landroid/hardware/SensorManager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Ldef/auf;->bPH:Landroid/hardware/SensorManager;

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 61
    iget-object p1, p0, Ldef/auf;->bPH:Landroid/hardware/SensorManager;

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/Sensor;

    iput-object p1, p0, Ldef/auf;->bPM:Landroid/hardware/Sensor;

    .line 62
    iget-object p1, p0, Ldef/auf;->bPH:Landroid/hardware/SensorManager;

    invoke-virtual {p1, v2}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/Sensor;

    iput-object p1, p0, Ldef/auf;->bPN:Landroid/hardware/Sensor;

    goto :goto_0

    .line 64
    :cond_0
    iput-object v1, p0, Ldef/auf;->bPM:Landroid/hardware/Sensor;

    .line 65
    iput-object v1, p0, Ldef/auf;->bPN:Landroid/hardware/Sensor;

    .line 67
    :goto_0
    invoke-virtual {p0}, Ldef/auf;->start()V

    return-void
.end method

.method static synthetic a(Ldef/auf;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Ldef/auf;->bPK:Z

    return p1
.end method

.method static synthetic a(Ldef/auf;)[F
    .locals 0

    .line 27
    iget-object p0, p0, Ldef/auf;->bPJ:[F

    return-object p0
.end method

.method static synthetic a(Ldef/auf;[F)[F
    .locals 0

    .line 27
    iput-object p1, p0, Ldef/auf;->bPI:[F

    return-object p1
.end method

.method private aS(F)F
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    neg-float p1, p1

    :goto_0
    return p1
.end method

.method static synthetic b(Ldef/auf;)[F
    .locals 0

    .line 27
    iget-object p0, p0, Ldef/auf;->bPI:[F

    return-object p0
.end method

.method static synthetic b(Ldef/auf;[F)[F
    .locals 0

    .line 27
    iput-object p1, p0, Ldef/auf;->bPJ:[F

    return-object p1
.end method

.method static synthetic c(Ldef/auf;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Ldef/auf;->bPK:Z

    return p0
.end method

.method private static cx(Landroid/content/Context;)I
    .locals 1

    const-string v0, "window"

    .line 119
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 120
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 121
    invoke-static {}, Ldef/auf$a;->YB()Ldef/auf$a$c;

    move-result-object v0

    invoke-interface {v0, p0}, Ldef/auf$a$c;->a(Landroid/view/Display;)I

    move-result p0

    return p0
.end method

.method static synthetic cy(Landroid/content/Context;)I
    .locals 0

    .line 27
    invoke-static {p0}, Ldef/auf;->cx(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static synthetic d(Ldef/auf;)Landroid/content/Context;
    .locals 0

    .line 27
    iget-object p0, p0, Ldef/auf;->bPL:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public Yv()F
    .locals 1

    .line 76
    sget v0, Ldef/auf;->bPF:F

    return v0
.end method

.method public Yw()V
    .locals 1

    const/4 v0, 0x0

    .line 83
    sput v0, Ldef/auf;->bPF:F

    return-void
.end method

.method public Yx()F
    .locals 2

    .line 201
    iget-object v0, p0, Ldef/auf;->bPO:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public Yy()F
    .locals 2

    .line 210
    iget-object v0, p0, Ldef/auf;->bPO:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public Yz()F
    .locals 2

    .line 219
    iget-object v0, p0, Ldef/auf;->bPO:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method public k(FFF)V
    .locals 0

    .line 128
    sput p1, Ldef/auf;->bPy:F

    .line 129
    sput p2, Ldef/auf;->bPz:F

    .line 130
    sput p3, Ldef/auf;->bPA:F

    .line 133
    sget p1, Ldef/auf;->bPy:F

    sget p2, Ldef/auf;->bPB:F

    sub-float/2addr p1, p2

    invoke-direct {p0, p1}, Ldef/auf;->aS(F)F

    move-result p1

    sget p2, Ldef/auf;->bPz:F

    sget p3, Ldef/auf;->bPC:F

    sub-float/2addr p2, p3

    invoke-direct {p0, p2}, Ldef/auf;->aS(F)F

    move-result p2

    add-float/2addr p1, p2

    sget p2, Ldef/auf;->bPA:F

    sget p3, Ldef/auf;->bPD:F

    sub-float/2addr p2, p3

    invoke-direct {p0, p2}, Ldef/auf;->aS(F)F

    move-result p2

    add-float/2addr p1, p2

    .line 134
    sget p2, Ldef/auf;->bPF:F

    const p3, 0x3f333333    # 0.7f

    mul-float p2, p2, p3

    const p3, 0x3e99999a    # 0.3f

    mul-float p1, p1, p3

    add-float/2addr p2, p1

    sput p2, Ldef/auf;->bPF:F

    .line 136
    sget p1, Ldef/auf;->bPy:F

    sput p1, Ldef/auf;->bPB:F

    .line 137
    sget p1, Ldef/auf;->bPz:F

    sput p1, Ldef/auf;->bPC:F

    .line 138
    sget p1, Ldef/auf;->bPA:F

    sput p1, Ldef/auf;->bPD:F

    return-void
.end method

.method public start()V
    .locals 4

    .line 91
    :try_start_0
    iget-object v0, p0, Ldef/auf;->bPM:Landroid/hardware/Sensor;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/auf;->bPN:Landroid/hardware/Sensor;

    if-nez v0, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    iget-object v0, p0, Ldef/auf;->bPH:Landroid/hardware/SensorManager;

    iget-object v1, p0, Ldef/auf;->bPG:Ldef/auf$b;

    iget-object v2, p0, Ldef/auf;->bPN:Landroid/hardware/Sensor;

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 94
    iget-object v0, p0, Ldef/auf;->bPH:Landroid/hardware/SensorManager;

    iget-object v1, p0, Ldef/auf;->bPG:Ldef/auf$b;

    iget-object v2, p0, Ldef/auf;->bPM:Landroid/hardware/Sensor;

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    :catch_0
    move-exception v0

    .line 96
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public stop()V
    .locals 2

    .line 105
    :try_start_0
    iget-object v0, p0, Ldef/auf;->bPH:Landroid/hardware/SensorManager;

    iget-object v1, p0, Ldef/auf;->bPG:Ldef/auf$b;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 107
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public update()V
    .locals 6

    .line 146
    sget v0, Ldef/auf;->bPy:F

    sget v1, Ldef/auf;->bPv:F

    sub-float/2addr v0, v1

    .line 147
    sget v1, Ldef/auf;->bPz:F

    sget v2, Ldef/auf;->bPw:F

    sub-float/2addr v1, v2

    .line 148
    sget v2, Ldef/auf;->bPA:F

    sget v3, Ldef/auf;->bPx:F

    sub-float/2addr v2, v3

    const v3, 0x3d23d70a    # 0.04f

    cmpl-float v4, v0, v3

    if-lez v4, :cond_0

    const v0, 0x3d23d70a    # 0.04f

    :cond_0
    const v4, -0x42dc28f6    # -0.04f

    cmpg-float v5, v0, v4

    if-gez v5, :cond_1

    const v0, -0x42dc28f6    # -0.04f

    :cond_1
    cmpl-float v5, v1, v3

    if-lez v5, :cond_2

    const v1, 0x3d23d70a    # 0.04f

    :cond_2
    cmpg-float v5, v1, v4

    if-gez v5, :cond_3

    const v1, -0x42dc28f6    # -0.04f

    :cond_3
    cmpl-float v5, v2, v3

    if-lez v5, :cond_4

    const v2, 0x3d23d70a    # 0.04f

    :cond_4
    cmpg-float v3, v2, v4

    if-gez v3, :cond_5

    const v2, -0x42dc28f6    # -0.04f

    .line 165
    :cond_5
    sget v3, Ldef/auf;->bPv:F

    add-float/2addr v3, v0

    sput v3, Ldef/auf;->bPv:F

    .line 166
    sget v0, Ldef/auf;->bPw:F

    add-float/2addr v0, v1

    sput v0, Ldef/auf;->bPw:F

    .line 167
    sget v0, Ldef/auf;->bPx:F

    add-float/2addr v0, v2

    sput v0, Ldef/auf;->bPx:F

    .line 169
    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v0

    .line 170
    sget-wide v2, Ldef/auf;->bPE:J

    sub-long v2, v0, v2

    .line 172
    sput-wide v0, Ldef/auf;->bPE:J

    const v0, 0x3e4ccccd    # 0.2f

    long-to-float v1, v2

    mul-float v1, v1, v0

    const/high16 v0, 0x42700000    # 60.0f

    mul-float v1, v1, v0

    const/high16 v0, 0x447a0000    # 1000.0f

    div-float/2addr v1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v2, v1, v0

    if-lez v2, :cond_6

    goto :goto_0

    :cond_6
    move v0, v1

    .line 179
    :goto_0
    iget-object v1, p0, Ldef/auf;->bPO:[F

    sget v2, Ldef/auf;->bPv:F

    mul-float v2, v2, v0

    iget-object v3, p0, Ldef/auf;->bPO:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v0

    mul-float v3, v3, v5

    add-float/2addr v2, v3

    aput v2, v1, v4

    .line 180
    iget-object v1, p0, Ldef/auf;->bPO:[F

    sget v2, Ldef/auf;->bPw:F

    mul-float v2, v2, v0

    iget-object v3, p0, Ldef/auf;->bPO:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    mul-float v3, v3, v5

    add-float/2addr v2, v3

    aput v2, v1, v4

    .line 181
    iget-object v1, p0, Ldef/auf;->bPO:[F

    sget v2, Ldef/auf;->bPx:F

    mul-float v2, v2, v0

    iget-object v0, p0, Ldef/auf;->bPO:[F

    const/4 v3, 0x2

    aget v0, v0, v3

    mul-float v0, v0, v5

    add-float/2addr v2, v0

    aput v2, v1, v3

    return-void
.end method
