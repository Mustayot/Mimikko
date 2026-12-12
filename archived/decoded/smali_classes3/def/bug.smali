.class public Ldef/bug;
.super Ljava/lang/Object;


# static fields
.field private static final i:I = -0x1

.field private static final j:I = 0x0

.field private static final k:I = 0x1

.field private static final l:I = 0x0

.field private static final m:I = 0x1

.field private static final n:I = 0x2

.field private static final o:I = 0x4


# instance fields
.field a:F

.field b:F

.field c:F

.field d:F

.field dLQ:F

.field e:F

.field g:I

.field h:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldef/bug;->a:F

    const/4 v1, 0x0

    iput v1, p0, Ldef/bug;->b:F

    iput v1, p0, Ldef/bug;->c:F

    iput v0, p0, Ldef/bug;->d:F

    iput v1, p0, Ldef/bug;->e:F

    iput v1, p0, Ldef/bug;->dLQ:F

    const/4 v0, 0x0

    iput v0, p0, Ldef/bug;->g:I

    iput v0, p0, Ldef/bug;->h:I

    return-void
.end method

.method public constructor <init>(FFFFFF)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldef/bug;->a:F

    const/4 v1, 0x0

    iput v1, p0, Ldef/bug;->b:F

    iput v1, p0, Ldef/bug;->c:F

    iput v0, p0, Ldef/bug;->d:F

    iput v1, p0, Ldef/bug;->e:F

    iput v1, p0, Ldef/bug;->dLQ:F

    const/4 v0, 0x0

    iput v0, p0, Ldef/bug;->g:I

    iput v0, p0, Ldef/bug;->h:I

    iput p1, p0, Ldef/bug;->a:F

    iput p2, p0, Ldef/bug;->b:F

    iput p3, p0, Ldef/bug;->c:F

    iput p4, p0, Ldef/bug;->d:F

    iput p5, p0, Ldef/bug;->e:F

    iput p6, p0, Ldef/bug;->dLQ:F

    invoke-virtual {p0}, Ldef/bug;->a()V

    return-void
.end method


# virtual methods
.method a()V
    .locals 4

    iget v0, p0, Ldef/bug;->c:F

    const/4 v1, -0x1

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_3

    iget v0, p0, Ldef/bug;->b:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_3

    iget v0, p0, Ldef/bug;->a:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v3

    if-nez v0, :cond_1

    iget v0, p0, Ldef/bug;->d:F

    cmpl-float v0, v0, v3

    if-nez v0, :cond_1

    iget v0, p0, Ldef/bug;->e:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    iget v0, p0, Ldef/bug;->dLQ:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iput v0, p0, Ldef/bug;->g:I

    iput v0, p0, Ldef/bug;->h:I

    goto :goto_2

    :cond_1
    iget v0, p0, Ldef/bug;->e:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_2

    iget v0, p0, Ldef/bug;->dLQ:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_2

    const/4 v0, 0x2

    goto :goto_1

    :cond_2
    const/4 v0, 0x3

    goto :goto_1

    :cond_3
    iget v0, p0, Ldef/bug;->a:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_5

    iget v0, p0, Ldef/bug;->d:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_5

    iget v0, p0, Ldef/bug;->e:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_4

    iget v0, p0, Ldef/bug;->dLQ:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_4

    const/4 v0, 0x4

    goto :goto_1

    :cond_4
    const/4 v0, 0x5

    goto :goto_1

    :cond_5
    iget v0, p0, Ldef/bug;->e:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_6

    iget v0, p0, Ldef/bug;->dLQ:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_6

    const/4 v0, 0x6

    goto :goto_1

    :cond_6
    const/4 v0, 0x7

    :goto_1
    iput v0, p0, Ldef/bug;->g:I

    iput v1, p0, Ldef/bug;->h:I

    :goto_2
    return-void
.end method

.method a(Ldef/bug;Ldef/bug;FLdef/bug;)V
    .locals 5

    const/4 v0, 0x6

    new-array v1, v0, [F

    new-array v2, v0, [F

    invoke-virtual {p1, v1}, Ldef/bug;->i([F)V

    invoke-virtual {p2, v2}, Ldef/bug;->i([F)V

    new-array p1, v0, [F

    const/4 p2, 0x0

    aget v0, v1, p2

    aget v3, v2, p2

    aget v4, v1, p2

    sub-float/2addr v3, v4

    mul-float v3, v3, p3

    add-float/2addr v0, v3

    aput v0, p1, p2

    const/4 p2, 0x1

    aget v0, v1, p2

    aget v3, v2, p2

    aget v4, v1, p2

    sub-float/2addr v3, v4

    mul-float v3, v3, p3

    add-float/2addr v0, v3

    aput v0, p1, p2

    const/4 p2, 0x2

    aget v0, v1, p2

    aget v3, v2, p2

    aget v4, v1, p2

    sub-float/2addr v3, v4

    mul-float v3, v3, p3

    add-float/2addr v0, v3

    aput v0, p1, p2

    const/4 p2, 0x3

    aget v0, v1, p2

    aget v3, v2, p2

    aget v4, v1, p2

    sub-float/2addr v3, v4

    mul-float v3, v3, p3

    add-float/2addr v0, v3

    aput v0, p1, p2

    const/4 p2, 0x4

    aget v0, v1, p2

    aget v3, v2, p2

    aget v4, v1, p2

    sub-float/2addr v3, v4

    mul-float v3, v3, p3

    add-float/2addr v0, v3

    aput v0, p1, p2

    const/4 p2, 0x5

    aget v0, v1, p2

    aget v2, v2, p2

    aget v1, v1, p2

    sub-float/2addr v2, v1

    mul-float v2, v2, p3

    add-float/2addr v0, v2

    aput v0, p1, p2

    invoke-virtual {p4, p1}, Ldef/bug;->j([F)V

    return-void
.end method

.method public a([F[FI)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v0, Ldef/bug;->g:I

    const/4 v4, 0x0

    packed-switch v3, :pswitch_data_0

    return-void

    :pswitch_0
    iget v3, v0, Ldef/bug;->a:F

    iget v5, v0, Ldef/bug;->c:F

    iget v6, v0, Ldef/bug;->e:F

    iget v7, v0, Ldef/bug;->b:F

    iget v8, v0, Ldef/bug;->d:F

    iget v9, v0, Ldef/bug;->dLQ:F

    move/from16 v4, p3

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_0
    add-int/lit8 v4, v4, -0x1

    if-gez v4, :cond_0

    return-void

    :cond_0
    add-int/lit8 v12, v10, 0x1

    aget v10, v1, v10

    add-int/lit8 v13, v12, 0x1

    aget v12, v1, v12

    add-int/lit8 v14, v11, 0x1

    mul-float v15, v3, v10

    mul-float v16, v5, v12

    add-float v15, v15, v16

    add-float/2addr v15, v6

    aput v15, v2, v11

    add-int/lit8 v11, v14, 0x1

    mul-float v10, v10, v7

    mul-float v12, v12, v8

    add-float/2addr v10, v12

    add-float/2addr v10, v9

    aput v10, v2, v14

    move v10, v13

    goto :goto_0

    :pswitch_1
    iget v3, v0, Ldef/bug;->a:F

    iget v5, v0, Ldef/bug;->c:F

    iget v6, v0, Ldef/bug;->b:F

    iget v7, v0, Ldef/bug;->d:F

    move/from16 v4, p3

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1
    add-int/lit8 v4, v4, -0x1

    if-gez v4, :cond_1

    return-void

    :cond_1
    add-int/lit8 v10, v8, 0x1

    aget v8, v1, v8

    add-int/lit8 v11, v10, 0x1

    aget v10, v1, v10

    add-int/lit8 v12, v9, 0x1

    mul-float v13, v3, v8

    mul-float v14, v5, v10

    add-float/2addr v13, v14

    aput v13, v2, v9

    add-int/lit8 v9, v12, 0x1

    mul-float v8, v8, v6

    mul-float v10, v10, v7

    add-float/2addr v8, v10

    aput v8, v2, v12

    move v8, v11

    goto :goto_1

    :pswitch_2
    iget v3, v0, Ldef/bug;->c:F

    iget v5, v0, Ldef/bug;->e:F

    iget v6, v0, Ldef/bug;->b:F

    iget v7, v0, Ldef/bug;->dLQ:F

    move/from16 v4, p3

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_2
    add-int/lit8 v4, v4, -0x1

    if-gez v4, :cond_2

    return-void

    :cond_2
    add-int/lit8 v10, v8, 0x1

    aget v8, v1, v8

    add-int/lit8 v11, v9, 0x1

    add-int/lit8 v12, v10, 0x1

    aget v10, v1, v10

    mul-float v10, v10, v3

    add-float/2addr v10, v5

    aput v10, v2, v9

    add-int/lit8 v9, v11, 0x1

    mul-float v8, v8, v6

    add-float/2addr v8, v7

    aput v8, v2, v11

    move v8, v12

    goto :goto_2

    :pswitch_3
    iget v3, v0, Ldef/bug;->c:F

    iget v5, v0, Ldef/bug;->b:F

    move/from16 v4, p3

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_3
    add-int/lit8 v4, v4, -0x1

    if-gez v4, :cond_3

    return-void

    :cond_3
    add-int/lit8 v8, v6, 0x1

    aget v6, v1, v6

    add-int/lit8 v9, v7, 0x1

    add-int/lit8 v10, v8, 0x1

    aget v8, v1, v8

    mul-float v8, v8, v3

    aput v8, v2, v7

    add-int/lit8 v7, v9, 0x1

    mul-float v6, v6, v5

    aput v6, v2, v9

    move v6, v10

    goto :goto_3

    :pswitch_4
    iget v3, v0, Ldef/bug;->a:F

    iget v5, v0, Ldef/bug;->e:F

    iget v6, v0, Ldef/bug;->d:F

    iget v7, v0, Ldef/bug;->dLQ:F

    move/from16 v4, p3

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_4
    add-int/lit8 v4, v4, -0x1

    if-gez v4, :cond_4

    return-void

    :cond_4
    add-int/lit8 v10, v8, 0x1

    add-int/lit8 v11, v9, 0x1

    aget v9, v1, v9

    mul-float v9, v9, v3

    add-float/2addr v9, v5

    aput v9, v2, v8

    add-int/lit8 v8, v10, 0x1

    add-int/lit8 v9, v11, 0x1

    aget v11, v1, v11

    mul-float v11, v11, v6

    add-float/2addr v11, v7

    aput v11, v2, v10

    goto :goto_4

    :pswitch_5
    iget v3, v0, Ldef/bug;->a:F

    iget v5, v0, Ldef/bug;->d:F

    move/from16 v4, p3

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_5
    add-int/lit8 v4, v4, -0x1

    if-gez v4, :cond_5

    return-void

    :cond_5
    add-int/lit8 v8, v6, 0x1

    add-int/lit8 v9, v7, 0x1

    aget v7, v1, v7

    mul-float v7, v7, v3

    aput v7, v2, v6

    add-int/lit8 v6, v8, 0x1

    add-int/lit8 v7, v9, 0x1

    aget v9, v1, v9

    mul-float v9, v9, v5

    aput v9, v2, v8

    goto :goto_5

    :pswitch_6
    iget v3, v0, Ldef/bug;->e:F

    iget v5, v0, Ldef/bug;->dLQ:F

    move/from16 v4, p3

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_6
    add-int/lit8 v4, v4, -0x1

    if-gez v4, :cond_6

    return-void

    :cond_6
    add-int/lit8 v8, v6, 0x1

    add-int/lit8 v9, v7, 0x1

    aget v7, v1, v7

    add-float/2addr v7, v3

    aput v7, v2, v6

    add-int/lit8 v6, v8, 0x1

    add-int/lit8 v7, v9, 0x1

    aget v9, v1, v9

    add-float/2addr v9, v5

    aput v9, v2, v8

    goto :goto_6

    :pswitch_7
    if-ne v1, v2, :cond_7

    goto :goto_7

    :cond_7
    mul-int/lit8 v3, p3, 0x2

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public i([F)V
    .locals 11

    invoke-virtual {p0, p1}, Ldef/bug;->k([F)V

    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v2, 0x2

    aget v3, p1, v2

    const/4 v4, 0x1

    aget v5, p1, v4

    const/4 v6, 0x3

    aget v7, p1, v6

    mul-float v8, v1, v1

    mul-float v9, v5, v5

    add-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float v9, v1, v7

    mul-float v10, v3, v5

    sub-float/2addr v9, v10

    const/4 v10, 0x0

    cmpl-float v10, v8, v10

    if-nez v10, :cond_0

    sget-boolean p1, Ljp/live2d/Live2D;->dLw:Z

    if-eqz p1, :cond_1

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "-----------------------------"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, " factorize() / rt==0"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "-----------------------------"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1, v0}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    goto :goto_0

    :cond_0
    aput v8, p1, v0

    div-float v0, v9, v8

    aput v0, p1, v4

    mul-float v7, v7, v5

    mul-float v3, v3, v1

    add-float/2addr v7, v3

    div-float/2addr v7, v9

    aput v7, p1, v2

    float-to-double v2, v5

    float-to-double v0, v1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    double-to-float v0, v0

    aput v0, p1, v6

    :cond_1
    :goto_0
    return-void
.end method

.method public j([F)V
    .locals 6

    const/4 v0, 0x3

    aget v1, p1, v0

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    aget v0, p1, v0

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v0, v2

    const/4 v2, 0x0

    aget v3, p1, v2

    mul-float v3, v3, v1

    iput v3, p0, Ldef/bug;->a:F

    aget v2, p1, v2

    mul-float v2, v2, v0

    iput v2, p0, Ldef/bug;->b:F

    const/4 v2, 0x1

    aget v3, p1, v2

    const/4 v4, 0x2

    aget v5, p1, v4

    mul-float v5, v5, v1

    sub-float/2addr v5, v0

    mul-float v3, v3, v5

    iput v3, p0, Ldef/bug;->c:F

    aget v2, p1, v2

    aget v3, p1, v4

    mul-float v3, v3, v0

    add-float/2addr v3, v1

    mul-float v2, v2, v3

    iput v2, p0, Ldef/bug;->d:F

    const/4 v0, 0x4

    aget v0, p1, v0

    iput v0, p0, Ldef/bug;->e:F

    const/4 v0, 0x5

    aget p1, p1, v0

    iput p1, p0, Ldef/bug;->dLQ:F

    invoke-virtual {p0}, Ldef/bug;->a()V

    return-void
.end method

.method k([F)V
    .locals 2

    iget v0, p0, Ldef/bug;->a:F

    const/4 v1, 0x0

    aput v0, p1, v1

    iget v0, p0, Ldef/bug;->b:F

    const/4 v1, 0x1

    aput v0, p1, v1

    iget v0, p0, Ldef/bug;->c:F

    const/4 v1, 0x2

    aput v0, p1, v1

    iget v0, p0, Ldef/bug;->d:F

    const/4 v1, 0x3

    aput v0, p1, v1

    iget v0, p0, Ldef/bug;->e:F

    const/4 v1, 0x4

    aput v0, p1, v1

    iget v0, p0, Ldef/bug;->dLQ:F

    const/4 v1, 0x5

    aput v0, p1, v1

    return-void
.end method
