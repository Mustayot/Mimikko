.class public Ljp/live2d/motion/EyeBlinkMotion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;
    }
.end annotation


# static fields
.field private static synthetic dMF:[I


# instance fields
.field a:J

.field b:J

.field c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

.field d:Z

.field e:Ljava/lang/String;

.field f:Ljava/lang/String;

.field g:I

.field h:I

.field i:I

.field j:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->a:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    iput-object v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    const/16 v0, 0xfa0

    iput v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->g:I

    const/16 v0, 0x64

    iput v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->h:I

    const/16 v0, 0x32

    iput v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->i:I

    const/16 v0, 0x96

    iput v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->j:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->d:Z

    const-string v0, "PARAM_EYE_L_OPEN"

    iput-object v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->e:Ljava/lang/String;

    const-string v0, "PARAM_EYE_R_OPEN"

    iput-object v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->f:Ljava/lang/String;

    return-void
.end method

.method static synthetic aLW()[I
    .locals 3

    sget-object v0, Ljp/live2d/motion/EyeBlinkMotion;->dMF:[I

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-static {}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->values()[Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->d:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    invoke-virtual {v1}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v1, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    invoke-virtual {v1}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v1, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->a:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    invoke-virtual {v1}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v1, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->b:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    invoke-virtual {v1}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v1, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->e:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    invoke-virtual {v1}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    sput-object v0, Ljp/live2d/motion/EyeBlinkMotion;->dMF:[I

    return-object v0
.end method


# virtual methods
.method public Yd()J
    .locals 6

    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    long-to-double v0, v0

    iget v4, p0, Ljp/live2d/motion/EyeBlinkMotion;->g:I

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, -0x1

    int-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v2

    double-to-long v0, v0

    return-wide v0
.end method

.method public e(Ljp/live2d/ALive2DModel;)V
    .locals 6

    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v0

    invoke-static {}, Ljp/live2d/motion/EyeBlinkMotion;->aLW()[I

    move-result-object v2

    iget-object v3, p0, Ljp/live2d/motion/EyeBlinkMotion;->c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    invoke-virtual {v3}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    packed-switch v2, :pswitch_data_0

    :goto_0
    sget-object v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->b:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    iput-object v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    invoke-virtual {p0}, Ljp/live2d/motion/EyeBlinkMotion;->Yd()J

    move-result-wide v0

    iput-wide v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->a:J

    goto :goto_1

    :pswitch_0
    iget-wide v4, p0, Ljp/live2d/motion/EyeBlinkMotion;->b:J

    sub-long/2addr v0, v4

    long-to-float v0, v0

    iget v1, p0, Ljp/live2d/motion/EyeBlinkMotion;->j:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    cmpl-float v1, v0, v3

    if-ltz v1, :cond_0

    goto :goto_0

    :cond_0
    move v3, v0

    goto :goto_1

    :pswitch_1
    iget-wide v4, p0, Ljp/live2d/motion/EyeBlinkMotion;->b:J

    sub-long v4, v0, v4

    long-to-float v2, v4

    iget v4, p0, Ljp/live2d/motion/EyeBlinkMotion;->i:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_1

    sget-object v2, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->e:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    iput-object v2, p0, Ljp/live2d/motion/EyeBlinkMotion;->c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    iput-wide v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->b:J

    :cond_1
    const/4 v3, 0x0

    goto :goto_1

    :pswitch_2
    iget-wide v4, p0, Ljp/live2d/motion/EyeBlinkMotion;->b:J

    sub-long v4, v0, v4

    long-to-float v2, v4

    iget v4, p0, Ljp/live2d/motion/EyeBlinkMotion;->h:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    cmpl-float v4, v2, v3

    if-ltz v4, :cond_2

    sget-object v2, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->d:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    iput-object v2, p0, Ljp/live2d/motion/EyeBlinkMotion;->c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    iput-wide v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->b:J

    const/high16 v2, 0x3f800000    # 1.0f

    :cond_2
    sub-float/2addr v3, v2

    goto :goto_1

    :pswitch_3
    iget-wide v4, p0, Ljp/live2d/motion/EyeBlinkMotion;->a:J

    cmp-long v2, v4, v0

    if-gez v2, :cond_3

    sget-object v2, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    iput-object v2, p0, Ljp/live2d/motion/EyeBlinkMotion;->c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    iput-wide v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->b:J

    :cond_3
    :goto_1
    iget-boolean v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->d:Z

    if-nez v0, :cond_4

    neg-float v3, v3

    :cond_4
    iget-object v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->e:Ljava/lang/String;

    invoke-virtual {p1, v0, v3}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;F)V

    iget-object v0, p0, Ljp/live2d/motion/EyeBlinkMotion;->f:Ljava/lang/String;

    invoke-virtual {p1, v0, v3}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;F)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public jr(I)V
    .locals 0

    iput p1, p0, Ljp/live2d/motion/EyeBlinkMotion;->g:I

    return-void
.end method

.method public o(III)V
    .locals 0

    iput p1, p0, Ljp/live2d/motion/EyeBlinkMotion;->h:I

    iput p2, p0, Ljp/live2d/motion/EyeBlinkMotion;->i:I

    iput p3, p0, Ljp/live2d/motion/EyeBlinkMotion;->j:I

    return-void
.end method
