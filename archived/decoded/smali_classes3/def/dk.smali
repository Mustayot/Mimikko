.class public Ldef/dk;
.super Ldef/di;
.source "LottieValueAnimator.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# instance fields
.field private eA:Lcom/airbnb/lottie/f;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private lb:F

.field private lc:Z

.field private ld:J

.field private le:F

.field private lf:F

.field private lg:F

.field protected lh:Z
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation
.end field

.field private repeatCount:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 29
    invoke-direct {p0}, Ldef/di;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 19
    iput v0, p0, Ldef/dk;->lb:F

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Ldef/dk;->lc:Z

    const-wide/16 v1, 0x0

    .line 21
    iput-wide v1, p0, Ldef/dk;->ld:J

    const/4 v1, 0x0

    .line 22
    iput v1, p0, Ldef/dk;->le:F

    .line 23
    iput v0, p0, Ldef/dk;->repeatCount:I

    const/high16 v1, -0x31000000

    .line 24
    iput v1, p0, Ldef/dk;->lf:F

    const/high16 v1, 0x4f000000

    .line 25
    iput v1, p0, Ldef/dk;->lg:F

    .line 27
    iput-boolean v0, p0, Ldef/dk;->lh:Z

    return-void
.end method

.method private cM()Z
    .locals 2

    .line 236
    invoke-virtual {p0}, Ldef/dk;->getSpeed()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private dX()F
    .locals 2

    .line 119
    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    return v0

    :cond_0
    const v0, 0x4e6e6b28    # 1.0E9f

    .line 122
    iget-object v1, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->getFrameRate()F

    move-result v1

    div-float/2addr v0, v1

    iget v1, p0, Ldef/dk;->lb:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    div-float/2addr v0, v1

    return v0
.end method

.method private dZ()V
    .locals 4

    .line 274
    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    return-void

    .line 277
    :cond_0
    iget v0, p0, Ldef/dk;->le:F

    iget v1, p0, Ldef/dk;->lf:F

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1

    iget v0, p0, Ldef/dk;->le:F

    iget v1, p0, Ldef/dk;->lg:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    return-void

    .line 278
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget v3, p0, Ldef/dk;->lf:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Ldef/dk;->lg:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    iget v3, p0, Ldef/dk;->le:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "Frame must be [%f,%f]. It is %f"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public bA()V
    .locals 1
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 208
    invoke-virtual {p0}, Ldef/dk;->dY()V

    .line 209
    invoke-direct {p0}, Ldef/dk;->cM()Z

    move-result v0

    invoke-virtual {p0, v0}, Ldef/dk;->s(Z)V

    return-void
.end method

.method public bd()V
    .locals 2
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    const/4 v0, 0x1

    .line 198
    iput-boolean v0, p0, Ldef/dk;->lh:Z

    .line 199
    invoke-direct {p0}, Ldef/dk;->cM()Z

    move-result v0

    invoke-virtual {p0, v0}, Ldef/dk;->r(Z)V

    .line 200
    invoke-direct {p0}, Ldef/dk;->cM()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ldef/dk;->getMaxFrame()F

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ldef/dk;->getMinFrame()F

    move-result v0

    :goto_0
    float-to-int v0, v0

    invoke-virtual {p0, v0}, Ldef/dk;->setFrame(I)V

    .line 201
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/dk;->ld:J

    const/4 v0, 0x0

    .line 202
    iput v0, p0, Ldef/dk;->repeatCount:I

    .line 203
    invoke-virtual {p0}, Ldef/dk;->postFrameCallback()V

    return-void
.end method

.method public be()V
    .locals 2
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    const/4 v0, 0x1

    .line 219
    iput-boolean v0, p0, Ldef/dk;->lh:Z

    .line 220
    invoke-virtual {p0}, Ldef/dk;->postFrameCallback()V

    .line 221
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/dk;->ld:J

    .line 222
    invoke-direct {p0}, Ldef/dk;->cM()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ldef/dk;->dW()F

    move-result v0

    invoke-virtual {p0}, Ldef/dk;->getMinFrame()F

    move-result v1

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 223
    invoke-virtual {p0}, Ldef/dk;->getMaxFrame()F

    move-result v0

    iput v0, p0, Ldef/dk;->le:F

    goto :goto_0

    .line 224
    :cond_0
    invoke-direct {p0}, Ldef/dk;->cM()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ldef/dk;->dW()F

    move-result v0

    invoke-virtual {p0}, Ldef/dk;->getMaxFrame()F

    move-result v1

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    .line 225
    invoke-virtual {p0}, Ldef/dk;->getMinFrame()F

    move-result v0

    iput v0, p0, Ldef/dk;->le:F

    :cond_1
    :goto_0
    return-void
.end method

.method public bf()V
    .locals 1

    .line 174
    invoke-virtual {p0}, Ldef/dk;->getSpeed()F

    move-result v0

    neg-float v0, v0

    invoke-virtual {p0, v0}, Ldef/dk;->setSpeed(F)V

    return-void
.end method

.method public bi()V
    .locals 0
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 214
    invoke-virtual {p0}, Ldef/dk;->dY()V

    return-void
.end method

.method public bj()V
    .locals 1

    const/4 v0, 0x0

    .line 126
    iput-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    const/high16 v0, -0x31000000

    .line 127
    iput v0, p0, Ldef/dk;->lf:F

    const/high16 v0, 0x4f000000

    .line 128
    iput v0, p0, Ldef/dk;->lg:F

    return-void
.end method

.method public cancel()V
    .locals 0
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 231
    invoke-virtual {p0}, Ldef/dk;->dT()V

    .line 232
    invoke-virtual {p0}, Ldef/dk;->dY()V

    return-void
.end method

.method public d(II)V
    .locals 3

    .line 166
    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    const v0, -0x800001

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->bo()F

    move-result v0

    .line 167
    :goto_0
    iget-object v1, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-nez v1, :cond_1

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    goto :goto_1

    :cond_1
    iget-object v1, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->bp()F

    move-result v1

    :goto_1
    int-to-float p1, p1

    .line 168
    invoke-static {p1, v0, v1}, Ldef/dm;->clamp(FFF)F

    move-result v2

    iput v2, p0, Ldef/dk;->lf:F

    int-to-float p2, p2

    .line 169
    invoke-static {p2, v0, v1}, Ldef/dm;->clamp(FFF)F

    move-result v0

    iput v0, p0, Ldef/dk;->lg:F

    .line 170
    iget v0, p0, Ldef/dk;->le:F

    invoke-static {v0, p1, p2}, Ldef/dm;->clamp(FFF)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Ldef/dk;->setFrame(I)V

    return-void
.end method

.method public dV()F
    .locals 3
    .annotation build Landroid/support/annotation/FloatRange;
        from = 0.0
        to = 1.0
    .end annotation

    .line 45
    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 48
    :cond_0
    iget v0, p0, Ldef/dk;->le:F

    iget-object v1, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->bo()F

    move-result v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->bp()F

    move-result v1

    iget-object v2, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v2}, Lcom/airbnb/lottie/f;->bo()F

    move-result v2

    sub-float/2addr v1, v2

    div-float/2addr v0, v1

    return v0
.end method

.method public dW()F
    .locals 1

    .line 72
    iget v0, p0, Ldef/dk;->le:F

    return v0
.end method

.method protected dY()V
    .locals 1
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    const/4 v0, 0x1

    .line 262
    invoke-virtual {p0, v0}, Ldef/dk;->t(Z)V

    return-void
.end method

.method public doFrame(J)V
    .locals 4

    .line 80
    invoke-virtual {p0}, Ldef/dk;->postFrameCallback()V

    .line 81
    iget-object p1, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Ldef/dk;->isRunning()Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 85
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    .line 86
    iget-wide v0, p0, Ldef/dk;->ld:J

    sub-long v0, p1, v0

    .line 87
    invoke-direct {p0}, Ldef/dk;->dX()F

    move-result v2

    long-to-float v0, v0

    div-float/2addr v0, v2

    .line 90
    iget v1, p0, Ldef/dk;->le:F

    invoke-direct {p0}, Ldef/dk;->cM()Z

    move-result v2

    if-eqz v2, :cond_1

    neg-float v0, v0

    :cond_1
    add-float/2addr v1, v0

    iput v1, p0, Ldef/dk;->le:F

    .line 91
    iget v0, p0, Ldef/dk;->le:F

    invoke-virtual {p0}, Ldef/dk;->getMinFrame()F

    move-result v1

    invoke-virtual {p0}, Ldef/dk;->getMaxFrame()F

    move-result v2

    invoke-static {v0, v1, v2}, Ldef/dm;->a(FFF)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 92
    iget v1, p0, Ldef/dk;->le:F

    invoke-virtual {p0}, Ldef/dk;->getMinFrame()F

    move-result v2

    invoke-virtual {p0}, Ldef/dk;->getMaxFrame()F

    move-result v3

    invoke-static {v1, v2, v3}, Ldef/dm;->clamp(FFF)F

    move-result v1

    iput v1, p0, Ldef/dk;->le:F

    .line 94
    iput-wide p1, p0, Ldef/dk;->ld:J

    .line 96
    invoke-virtual {p0}, Ldef/dk;->dU()V

    if-eqz v0, :cond_5

    .line 98
    invoke-virtual {p0}, Ldef/dk;->getRepeatCount()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    iget v0, p0, Ldef/dk;->repeatCount:I

    invoke-virtual {p0}, Ldef/dk;->getRepeatCount()I

    move-result v1

    if-lt v0, v1, :cond_2

    .line 99
    invoke-virtual {p0}, Ldef/dk;->getMaxFrame()F

    move-result p1

    iput p1, p0, Ldef/dk;->le:F

    .line 100
    invoke-virtual {p0}, Ldef/dk;->dY()V

    .line 101
    invoke-direct {p0}, Ldef/dk;->cM()Z

    move-result p1

    invoke-virtual {p0, p1}, Ldef/dk;->s(Z)V

    goto :goto_2

    .line 103
    :cond_2
    invoke-virtual {p0}, Ldef/dk;->dS()V

    .line 104
    iget v0, p0, Ldef/dk;->repeatCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/dk;->repeatCount:I

    .line 105
    invoke-virtual {p0}, Ldef/dk;->getRepeatMode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 106
    iget-boolean v0, p0, Ldef/dk;->lc:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Ldef/dk;->lc:Z

    .line 107
    invoke-virtual {p0}, Ldef/dk;->bf()V

    goto :goto_1

    .line 109
    :cond_3
    invoke-direct {p0}, Ldef/dk;->cM()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Ldef/dk;->getMaxFrame()F

    move-result v0

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Ldef/dk;->getMinFrame()F

    move-result v0

    :goto_0
    iput v0, p0, Ldef/dk;->le:F

    .line 111
    :goto_1
    iput-wide p1, p0, Ldef/dk;->ld:J

    .line 115
    :cond_5
    :goto_2
    invoke-direct {p0}, Ldef/dk;->dZ()V

    return-void

    :cond_6
    :goto_3
    return-void
.end method

.method public getAnimatedFraction()F
    .locals 3
    .annotation build Landroid/support/annotation/FloatRange;
        from = 0.0
        to = 1.0
    .end annotation

    .line 57
    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 60
    :cond_0
    invoke-direct {p0}, Ldef/dk;->cM()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 61
    invoke-virtual {p0}, Ldef/dk;->getMaxFrame()F

    move-result v0

    iget v1, p0, Ldef/dk;->le:F

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Ldef/dk;->getMaxFrame()F

    move-result v1

    invoke-virtual {p0}, Ldef/dk;->getMinFrame()F

    move-result v2

    sub-float/2addr v1, v2

    div-float/2addr v0, v1

    return v0

    .line 63
    :cond_1
    iget v0, p0, Ldef/dk;->le:F

    invoke-virtual {p0}, Ldef/dk;->getMinFrame()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Ldef/dk;->getMaxFrame()F

    move-result v1

    invoke-virtual {p0}, Ldef/dk;->getMinFrame()F

    move-result v2

    sub-float/2addr v1, v2

    div-float/2addr v0, v1

    return v0
.end method

.method public getAnimatedValue()Ljava/lang/Object;
    .locals 1

    .line 37
    invoke-virtual {p0}, Ldef/dk;->dV()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0
.end method

.method public getDuration()J
    .locals 2

    .line 68
    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->bn()F

    move-result v0

    float-to-long v0, v0

    :goto_0
    return-wide v0
.end method

.method public getMaxFrame()F
    .locals 2

    .line 247
    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 250
    :cond_0
    iget v0, p0, Ldef/dk;->lg:F

    const/high16 v1, 0x4f000000

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->bp()F

    move-result v0

    goto :goto_0

    :cond_1
    iget v0, p0, Ldef/dk;->lg:F

    :goto_0
    return v0
.end method

.method public getMinFrame()F
    .locals 2

    .line 240
    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 243
    :cond_0
    iget v0, p0, Ldef/dk;->lf:F

    const/high16 v1, -0x31000000

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->bo()F

    move-result v0

    goto :goto_0

    :cond_1
    iget v0, p0, Ldef/dk;->lf:F

    :goto_0
    return v0
.end method

.method public getSpeed()F
    .locals 1

    .line 185
    iget v0, p0, Ldef/dk;->lb:F

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 76
    iget-boolean v0, p0, Ldef/dk;->lh:Z

    return v0
.end method

.method protected postFrameCallback()V
    .locals 1

    .line 254
    invoke-virtual {p0}, Ldef/dk;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 255
    invoke-virtual {p0, v0}, Ldef/dk;->t(Z)V

    .line 256
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_0
    return-void
.end method

.method public setComposition(Lcom/airbnb/lottie/f;)V
    .locals 2

    .line 133
    iget-object v0, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 134
    :goto_0
    iput-object p1, p0, Ldef/dk;->eA:Lcom/airbnb/lottie/f;

    if-eqz v0, :cond_1

    .line 137
    iget v0, p0, Ldef/dk;->lf:F

    .line 138
    invoke-virtual {p1}, Lcom/airbnb/lottie/f;->bo()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-int v0, v0

    iget v1, p0, Ldef/dk;->lg:F

    .line 139
    invoke-virtual {p1}, Lcom/airbnb/lottie/f;->bp()F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    float-to-int p1, p1

    .line 137
    invoke-virtual {p0, v0, p1}, Ldef/dk;->d(II)V

    goto :goto_1

    .line 142
    :cond_1
    invoke-virtual {p1}, Lcom/airbnb/lottie/f;->bo()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Lcom/airbnb/lottie/f;->bp()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v0, p1}, Ldef/dk;->d(II)V

    .line 144
    :goto_1
    iget p1, p0, Ldef/dk;->le:F

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Ldef/dk;->setFrame(I)V

    .line 145
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/dk;->ld:J

    return-void
.end method

.method public setFrame(I)V
    .locals 2

    .line 149
    iget v0, p0, Ldef/dk;->le:F

    int-to-float p1, p1

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    return-void

    .line 152
    :cond_0
    invoke-virtual {p0}, Ldef/dk;->getMinFrame()F

    move-result v0

    invoke-virtual {p0}, Ldef/dk;->getMaxFrame()F

    move-result v1

    invoke-static {p1, v0, v1}, Ldef/dm;->clamp(FFF)F

    move-result p1

    iput p1, p0, Ldef/dk;->le:F

    .line 153
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/dk;->ld:J

    .line 154
    invoke-virtual {p0}, Ldef/dk;->dU()V

    return-void
.end method

.method public setMaxFrame(I)V
    .locals 1

    .line 162
    iget v0, p0, Ldef/dk;->lf:F

    float-to-int v0, v0

    invoke-virtual {p0, v0, p1}, Ldef/dk;->d(II)V

    return-void
.end method

.method public setMinFrame(I)V
    .locals 1

    .line 158
    iget v0, p0, Ldef/dk;->lg:F

    float-to-int v0, v0

    invoke-virtual {p0, p1, v0}, Ldef/dk;->d(II)V

    return-void
.end method

.method public setRepeatMode(I)V
    .locals 1

    .line 189
    invoke-super {p0, p1}, Ldef/di;->setRepeatMode(I)V

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 190
    iget-boolean p1, p0, Ldef/dk;->lc:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 191
    iput-boolean p1, p0, Ldef/dk;->lc:Z

    .line 192
    invoke-virtual {p0}, Ldef/dk;->bf()V

    :cond_0
    return-void
.end method

.method public setSpeed(F)V
    .locals 0

    .line 178
    iput p1, p0, Ldef/dk;->lb:F

    return-void
.end method

.method protected t(Z)V
    .locals 1
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 267
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 269
    iput-boolean p1, p0, Ldef/dk;->lh:Z

    :cond_0
    return-void
.end method
