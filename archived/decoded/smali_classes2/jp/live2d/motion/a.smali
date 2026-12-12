.class public abstract Ljp/live2d/motion/a;
.super Ljava/lang/Object;


# static fields
.field static final synthetic d:Z


# instance fields
.field a:I

.field b:I

.field c:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Ljp/live2d/motion/a;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Ljp/live2d/motion/a;->d:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3e8

    iput v0, p0, Ljp/live2d/motion/a;->a:I

    iput v0, p0, Ljp/live2d/motion/a;->b:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ljp/live2d/motion/a;->c:F

    invoke-virtual {p0}, Ljp/live2d/motion/a;->aLQ()V

    return-void
.end method

.method public static p(FFF)F
    .locals 7

    div-float/2addr p0, p1

    div-float/2addr p2, p1

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float v0, p1, p2

    mul-float v1, v0, v0

    sub-float v1, p1, v1

    const v2, 0x3eaaaaab

    mul-float v3, v0, v2

    mul-float v4, v3, v1

    const v5, 0x3f2aaaab

    mul-float v6, p2, v5

    add-float/2addr v6, v3

    sub-float v3, p1, v1

    mul-float v6, v6, v3

    add-float/2addr v4, v6

    mul-float v0, v0, v5

    add-float v5, p2, v0

    mul-float v5, v5, v1

    mul-float p2, p2, v2

    add-float/2addr p2, v0

    mul-float p2, p2, v3

    add-float/2addr v5, p2

    const/high16 p2, 0x40400000    # 3.0f

    mul-float v5, v5, p2

    sub-float v0, p1, v5

    mul-float p2, p2, v4

    add-float/2addr v0, p2

    const/4 v1, 0x0

    sub-float/2addr v0, v1

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float v4, v4, v2

    sub-float/2addr v5, v4

    add-float/2addr v5, v1

    sub-float/2addr p2, v1

    cmpg-float v2, p0, v1

    if-gtz v2, :cond_0

    return v1

    :cond_0
    cmpl-float v2, p0, p1

    if-ltz v2, :cond_1

    return p1

    :cond_1
    mul-float p1, p0, p0

    mul-float v2, p0, p1

    mul-float v0, v0, v2

    mul-float v5, v5, p1

    add-float/2addr v0, v5

    mul-float p2, p2, p0

    add-float/2addr v0, p2

    add-float/2addr v0, v1

    return v0
.end method


# virtual methods
.method public abstract a(Ljp/live2d/ALive2DModel;JFLjp/live2d/motion/d$a;)V
.end method

.method public a(Ljp/live2d/ALive2DModel;Ljp/live2d/motion/d$a;)V
    .locals 11

    iget-boolean v0, p2, Ljp/live2d/motion/d$a;->b:Z

    if-eqz v0, :cond_8

    iget-boolean v0, p2, Ljp/live2d/motion/d$a;->c:Z

    if-eqz v0, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v7

    iget-wide v0, p2, Ljp/live2d/motion/d$a;->d:J

    const-wide/16 v9, 0x0

    cmp-long v2, v0, v9

    if-gez v2, :cond_2

    iput-wide v7, p2, Ljp/live2d/motion/d$a;->d:J

    iput-wide v7, p2, Ljp/live2d/motion/d$a;->e:J

    invoke-virtual {p0}, Ljp/live2d/motion/a;->aLU()I

    move-result v0

    iget-wide v1, p2, Ljp/live2d/motion/d$a;->f:J

    cmp-long v3, v1, v9

    if-gez v3, :cond_2

    if-gtz v0, :cond_1

    const-wide/16 v0, -0x1

    goto :goto_0

    :cond_1
    iget-wide v1, p2, Ljp/live2d/motion/d$a;->d:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    move-wide v0, v1

    :goto_0
    iput-wide v0, p2, Ljp/live2d/motion/d$a;->f:J

    :cond_2
    iget v0, p0, Ljp/live2d/motion/a;->c:F

    iget v1, p0, Ljp/live2d/motion/a;->a:I

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v1, :cond_3

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_3
    iget-wide v3, p2, Ljp/live2d/motion/d$a;->e:J

    sub-long v3, v7, v3

    long-to-float v1, v3

    iget v3, p0, Ljp/live2d/motion/a;->a:I

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {v1}, Ldef/bvo;->au(F)F

    move-result v1

    :goto_1
    iget v3, p0, Ljp/live2d/motion/a;->b:I

    if-eqz v3, :cond_5

    iget-wide v3, p2, Ljp/live2d/motion/d$a;->f:J

    cmp-long v5, v3, v9

    if-gez v5, :cond_4

    goto :goto_2

    :cond_4
    iget-wide v3, p2, Ljp/live2d/motion/d$a;->f:J

    sub-long/2addr v3, v7

    long-to-float v3, v3

    iget v4, p0, Ljp/live2d/motion/a;->b:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v3}, Ldef/bvo;->au(F)F

    move-result v3

    goto :goto_3

    :cond_5
    :goto_2
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_3
    mul-float v0, v0, v1

    mul-float v5, v0, v3

    sget-boolean v0, Ljp/live2d/motion/a;->d:Z

    if-nez v0, :cond_7

    const/4 v0, 0x0

    cmpg-float v0, v0, v5

    if-gtz v0, :cond_6

    cmpg-float v0, v5, v2

    if-gtz v0, :cond_6

    goto :goto_4

    :cond_6
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    :cond_7
    :goto_4
    move-object v1, p0

    move-object v2, p1

    move-wide v3, v7

    move-object v6, p2

    invoke-virtual/range {v1 .. v6}, Ljp/live2d/motion/a;->a(Ljp/live2d/ALive2DModel;JFLjp/live2d/motion/d$a;)V

    iget-wide v0, p2, Ljp/live2d/motion/d$a;->f:J

    cmp-long p1, v0, v9

    if-lez p1, :cond_8

    iget-wide v0, p2, Ljp/live2d/motion/d$a;->f:J

    cmp-long p1, v0, v7

    if-gez p1, :cond_8

    const/4 p1, 0x1

    iput-boolean p1, p2, Ljp/live2d/motion/d$a;->c:Z

    :cond_8
    :goto_5
    return-void
.end method

.method public aLQ()V
    .locals 0

    return-void
.end method

.method public aLR()I
    .locals 1

    iget v0, p0, Ljp/live2d/motion/a;->b:I

    return v0
.end method

.method public aLS()I
    .locals 1

    iget v0, p0, Ljp/live2d/motion/a;->b:I

    return v0
.end method

.method public aLT()F
    .locals 1

    iget v0, p0, Ljp/live2d/motion/a;->c:F

    return v0
.end method

.method public aLU()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public aLV()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public bB(F)V
    .locals 0

    iput p1, p0, Ljp/live2d/motion/a;->c:F

    return-void
.end method

.method public rh(I)V
    .locals 0

    iput p1, p0, Ljp/live2d/motion/a;->a:I

    return-void
.end method

.method public ri(I)V
    .locals 0

    iput p1, p0, Ljp/live2d/motion/a;->b:I

    return-void
.end method
