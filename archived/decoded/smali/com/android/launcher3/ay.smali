.class public Lcom/android/launcher3/ay;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "PinchToOverviewListener.java"

# interfaces
.implements Lcom/android/launcher3/util/ae;


# static fields
.field private static final HP:F = 0.0f

.field private static final HQ:F = 1.0f

.field private static final HR:F = 0.003f


# instance fields
.field private HS:Landroid/view/ScaleGestureDetector;

.field private HT:Z

.field private HU:F

.field private HV:F

.field private HW:J

.field private HX:J

.field private HY:Z

.field private HZ:Lcom/android/launcher3/ax;

.field private Ia:Lcom/android/launcher3/aw;

.field private mInterpolator:Landroid/animation/TimeInterpolator;

.field private pD:Lcom/android/launcher3/Launcher;

.field private zQ:Lcom/android/launcher3/Workspace;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 1

    .line 59
    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/android/launcher3/ay;->HT:Z

    .line 53
    iput-boolean v0, p0, Lcom/android/launcher3/ay;->HY:Z

    .line 60
    iput-object p1, p0, Lcom/android/launcher3/ay;->pD:Lcom/android/launcher3/Launcher;

    .line 61
    new-instance p1, Landroid/view/ScaleGestureDetector;

    iget-object v0, p0, Lcom/android/launcher3/ay;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {p1, v0, p0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p1, p0, Lcom/android/launcher3/ay;->HS:Landroid/view/ScaleGestureDetector;

    return-void
.end method

.method private e(FI)V
    .locals 3

    .line 166
    iget-boolean v0, p0, Lcom/android/launcher3/ay;->HY:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 167
    iput-boolean v0, p0, Lcom/android/launcher3/ay;->HY:Z

    .line 168
    iget-object v0, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    .line 169
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/ay;->Ia:Lcom/android/launcher3/aw;

    iget-object v2, p0, Lcom/android/launcher3/ay;->HZ:Lcom/android/launcher3/ax;

    invoke-virtual {v1, p1, v0, p2, v2}, Lcom/android/launcher3/aw;->a(FFILcom/android/launcher3/ax;)V

    const/4 p1, 0x0

    .line 171
    iput-boolean p1, p0, Lcom/android/launcher3/ay;->HT:Z

    return-void
.end method

.method private i(FF)I
    .locals 0

    .line 156
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    div-float/2addr p1, p2

    float-to-int p1, p1

    .line 158
    iget-object p2, p0, Lcom/android/launcher3/ay;->Ia:Lcom/android/launcher3/aw;

    invoke-virtual {p2}, Lcom/android/launcher3/aw;->mm()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method


# virtual methods
.method public d(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 70
    iget-boolean v0, p0, Lcom/android/launcher3/ay;->HT:Z

    if-eqz v0, :cond_1

    .line 71
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_0

    .line 73
    iget p1, p0, Lcom/android/launcher3/ay;->HU:F

    const/4 v0, -0x1

    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/ay;->e(FI)V

    goto :goto_0

    .line 75
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/ay;->HS:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public e(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/android/launcher3/ay;->HS:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 66
    iget-boolean p1, p0, Lcom/android/launcher3/ay;->HT:Z

    return p1
.end method

.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 7

    .line 176
    iget-object v0, p0, Lcom/android/launcher3/ay;->HZ:Lcom/android/launcher3/ax;

    invoke-virtual {v0}, Lcom/android/launcher3/ax;->mn()F

    move-result v0

    const/4 v1, 0x1

    const v2, 0x3f733333    # 0.95f

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    return v1

    .line 180
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/ay;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 181
    iget-object v0, p0, Lcom/android/launcher3/ay;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/b;->pk()V

    .line 184
    :cond_1
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getPreviousSpan()F

    move-result p1

    sub-float/2addr v0, p1

    const/4 p1, 0x0

    const/4 v3, 0x0

    cmpg-float v4, v0, v3

    if-gez v4, :cond_2

    .line 185
    iget-object v4, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v4}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v4

    if-nez v4, :cond_3

    :cond_2
    cmpl-float v3, v0, v3

    if-lez v3, :cond_4

    iget-object v3, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    .line 186
    invoke-virtual {v3}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v3

    if-nez v3, :cond_4

    :cond_3
    return p1

    .line 191
    :cond_4
    iget-object v3, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v3}, Lcom/android/launcher3/Workspace;->getWidth()I

    move-result v3

    .line 192
    iget-object v4, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v4}, Lcom/android/launcher3/Workspace;->getOverviewModeShrinkFactor()F

    move-result v4

    .line 193
    iget-object v5, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v5}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v5, :cond_5

    move v5, v4

    goto :goto_0

    :cond_5
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_0
    int-to-float v3, v3

    div-float/2addr v0, v3

    add-float/2addr v5, v0

    .line 196
    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float/2addr v0, v4

    sub-float/2addr v6, v4

    div-float/2addr v0, v6

    .line 200
    iget-object v3, p0, Lcom/android/launcher3/ay;->mInterpolator:Landroid/animation/TimeInterpolator;

    invoke-interface {v3, v0}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result v0

    .line 202
    iget-object v3, p0, Lcom/android/launcher3/ay;->Ia:Lcom/android/launcher3/aw;

    invoke-virtual {v3, v0}, Lcom/android/launcher3/aw;->setAnimationProgress(F)V

    .line 203
    iget-object v3, p0, Lcom/android/launcher3/ay;->HZ:Lcom/android/launcher3/ax;

    iget-object v4, p0, Lcom/android/launcher3/ay;->Ia:Lcom/android/launcher3/aw;

    invoke-virtual {v3, v0, v4}, Lcom/android/launcher3/ax;->a(FLcom/android/launcher3/aw;)F

    move-result v3

    cmpl-float v2, v3, v2

    if-nez v2, :cond_6

    return v1

    .line 209
    :cond_6
    iget v1, p0, Lcom/android/launcher3/ay;->HU:F

    sub-float v1, v0, v1

    iput v1, p0, Lcom/android/launcher3/ay;->HV:F

    .line 210
    iput v0, p0, Lcom/android/launcher3/ay;->HU:F

    .line 211
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/launcher3/ay;->HW:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/launcher3/ay;->HX:J

    .line 212
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/ay;->HW:J

    return p1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 4

    .line 83
    iget-object p1, p0, Lcom/android/launcher3/ay;->pD:Lcom/android/launcher3/Launcher;

    iget-object p1, p1, Lcom/android/launcher3/Launcher;->zH:Lcom/android/launcher3/Launcher$State;

    sget-object v0, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_9

    iget-object p1, p0, Lcom/android/launcher3/ay;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jD()Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_3

    .line 87
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/ay;->Ia:Lcom/android/launcher3/aw;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/launcher3/ay;->Ia:Lcom/android/launcher3/aw;

    invoke-virtual {p1}, Lcom/android/launcher3/aw;->isAnimating()Z

    move-result p1

    if-eqz p1, :cond_1

    return v1

    .line 91
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/ay;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jF()Z

    move-result p1

    if-eqz p1, :cond_2

    return v1

    .line 95
    :cond_2
    iget-object p1, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    if-nez p1, :cond_3

    .line 96
    iget-object p1, p0, Lcom/android/launcher3/ay;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    .line 97
    new-instance p1, Lcom/android/launcher3/ax;

    iget-object v0, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-direct {p1, v0}, Lcom/android/launcher3/ax;-><init>(Lcom/android/launcher3/Workspace;)V

    iput-object p1, p0, Lcom/android/launcher3/ay;->HZ:Lcom/android/launcher3/ax;

    .line 98
    new-instance p1, Lcom/android/launcher3/aw;

    iget-object v0, p0, Lcom/android/launcher3/ay;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {p1, v0}, Lcom/android/launcher3/aw;-><init>(Lcom/android/launcher3/Launcher;)V

    iput-object p1, p0, Lcom/android/launcher3/ay;->Ia:Lcom/android/launcher3/aw;

    .line 100
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->mV()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    iget-boolean p1, p1, Lcom/android/launcher3/Workspace;->LQ:Z

    if-eqz p1, :cond_4

    goto :goto_2

    .line 105
    :cond_4
    iget-object p1, p0, Lcom/android/launcher3/ay;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p1}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object p1

    if-eqz p1, :cond_5

    return v1

    .line 110
    :cond_5
    iget-object p1, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result p1

    if-eqz p1, :cond_6

    const/4 p1, 0x0

    goto :goto_0

    :cond_6
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_0
    iput p1, p0, Lcom/android/launcher3/ay;->HU:F

    .line 111
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/launcher3/ay;->HW:J

    .line 112
    iget-object p1, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result p1

    const/16 v0, 0x64

    if-eqz p1, :cond_7

    new-instance p1, Lcom/android/launcher3/ao;

    invoke-direct {p1, v0, v1}, Lcom/android/launcher3/ao;-><init>(II)V

    goto :goto_1

    :cond_7
    new-instance p1, Lcom/android/launcher3/an;

    invoke-direct {p1, v0, v1}, Lcom/android/launcher3/an;-><init>(II)V

    :goto_1
    iput-object p1, p0, Lcom/android/launcher3/ay;->mInterpolator:Landroid/animation/TimeInterpolator;

    const/4 p1, 0x1

    .line 114
    iput-boolean p1, p0, Lcom/android/launcher3/ay;->HT:Z

    .line 115
    iget-object v0, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->aw(Z)V

    return p1

    :cond_8
    :goto_2
    return v1

    :cond_9
    :goto_3
    return v1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 6

    .line 121
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;->onScaleEnd(Landroid/view/ScaleGestureDetector;)V

    .line 123
    iget p1, p0, Lcom/android/launcher3/ay;->HV:F

    iget-wide v0, p0, Lcom/android/launcher3/ay;->HX:J

    long-to-float v0, v0

    div-float/2addr p1, v0

    .line 124
    iget-object v0, p0, Lcom/android/launcher3/ay;->HZ:Lcom/android/launcher3/ax;

    invoke-virtual {v0}, Lcom/android/launcher3/ax;->mn()F

    move-result v0

    .line 125
    iget-object v1, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    const v1, 0x3b449ba6    # 0.003f

    cmpl-float v1, p1, v1

    if-gez v1, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    .line 126
    invoke-virtual {v1}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v1

    if-nez v1, :cond_2

    const v1, -0x44bb645a    # -0.003f

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_2

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_3

    const v1, 0x3ecccccd    # 0.4f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 131
    :goto_1
    iget v1, p0, Lcom/android/launcher3/ay;->HU:F

    .line 132
    iget-object v4, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v4}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    if-nez v4, :cond_4

    if-eqz v2, :cond_5

    .line 133
    :cond_4
    iget v1, p0, Lcom/android/launcher3/ay;->HU:F

    sub-float v1, v5, v1

    .line 135
    :cond_5
    invoke-direct {p0, v1, p1}, Lcom/android/launcher3/ay;->i(FF)I

    move-result p1

    if-eqz v2, :cond_6

    .line 137
    iget v0, p0, Lcom/android/launcher3/ay;->HU:F

    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/ay;->e(FI)V

    goto :goto_3

    :cond_6
    const v1, 0x3f733333    # 0.95f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_8

    .line 139
    iget-object v0, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->ns()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_2

    :cond_7
    const/4 v5, 0x0

    .line 141
    :goto_2
    iget-object v0, p0, Lcom/android/launcher3/ay;->Ia:Lcom/android/launcher3/aw;

    iget v1, p0, Lcom/android/launcher3/ay;->HU:F

    iget-object v2, p0, Lcom/android/launcher3/ay;->HZ:Lcom/android/launcher3/ax;

    invoke-virtual {v0, v1, v5, p1, v2}, Lcom/android/launcher3/aw;->a(FFILcom/android/launcher3/ax;)V

    goto :goto_3

    .line 144
    :cond_8
    iget-object p1, p0, Lcom/android/launcher3/ay;->HZ:Lcom/android/launcher3/ax;

    invoke-virtual {p1}, Lcom/android/launcher3/ax;->reset()V

    .line 145
    iget-object p1, p0, Lcom/android/launcher3/ay;->zQ:Lcom/android/launcher3/Workspace;

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->nu()V

    .line 147
    :goto_3
    iput-boolean v3, p0, Lcom/android/launcher3/ay;->HT:Z

    .line 148
    iput-boolean v3, p0, Lcom/android/launcher3/ay;->HY:Z

    return-void
.end method
