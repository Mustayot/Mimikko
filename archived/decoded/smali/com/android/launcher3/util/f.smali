.class public Lcom/android/launcher3/util/f;
.super Ljava/lang/Object;
.source "FlingAnimation.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.implements Ljava/lang/Runnable;


# static fields
.field private static final alU:F = 0.5f

.field private static final alV:I = 0x12c


# instance fields
.field protected final UO:Lcom/android/launcher3/m$a;

.field private final WH:Lcom/android/launcher3/ButtonDropTarget;

.field protected final alW:Landroid/animation/TimeInterpolator;

.field protected final alX:F

.field protected final alY:F

.field protected alZ:Landroid/graphics/Rect;

.field protected ama:Landroid/graphics/Rect;

.field protected amb:F

.field protected amc:F

.field protected amd:F

.field protected mDuration:I

.field private final pD:Lcom/android/launcher3/Launcher;

.field protected final pI:Lcom/android/launcher3/dragndrop/DragLayer;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/m$a;Landroid/graphics/PointF;Lcom/android/launcher3/ButtonDropTarget;Lcom/android/launcher3/Launcher;)V
    .locals 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/android/launcher3/util/f;->alW:Landroid/animation/TimeInterpolator;

    .line 41
    iput-object p3, p0, Lcom/android/launcher3/util/f;->WH:Lcom/android/launcher3/ButtonDropTarget;

    .line 42
    iput-object p4, p0, Lcom/android/launcher3/util/f;->pD:Lcom/android/launcher3/Launcher;

    .line 43
    iput-object p1, p0, Lcom/android/launcher3/util/f;->UO:Lcom/android/launcher3/m$a;

    .line 44
    iget p1, p2, Landroid/graphics/PointF;->x:F

    const/high16 p3, 0x447a0000    # 1000.0f

    div-float/2addr p1, p3

    iput p1, p0, Lcom/android/launcher3/util/f;->alX:F

    .line 45
    iget p1, p2, Landroid/graphics/PointF;->y:F

    div-float/2addr p1, p3

    iput p1, p0, Lcom/android/launcher3/util/f;->alY:F

    .line 46
    iget-object p1, p0, Lcom/android/launcher3/util/f;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/util/f;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/util/f;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/launcher3/util/f;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method static synthetic b(Lcom/android/launcher3/util/f;)Lcom/android/launcher3/ButtonDropTarget;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/android/launcher3/util/f;->WH:Lcom/android/launcher3/ButtonDropTarget;

    return-object p0
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    .line 165
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 166
    iget v0, p0, Lcom/android/launcher3/util/f;->amb:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    .line 169
    :cond_0
    iget v0, p0, Lcom/android/launcher3/util/f;->amb:F

    div-float/2addr p1, v0

    .line 171
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/util/f;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getAnimatedView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/dragndrop/DragView;

    .line 172
    iget v2, p0, Lcom/android/launcher3/util/f;->mDuration:I

    int-to-float v2, v2

    mul-float v2, v2, p1

    .line 173
    iget v3, p0, Lcom/android/launcher3/util/f;->alX:F

    mul-float v3, v3, v2

    iget-object v4, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget v4, p0, Lcom/android/launcher3/util/f;->amc:F

    mul-float v4, v4, v2

    mul-float v4, v4, v2

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-virtual {v0, v3}, Lcom/android/launcher3/dragndrop/DragView;->setTranslationX(F)V

    .line 174
    iget v3, p0, Lcom/android/launcher3/util/f;->alY:F

    mul-float v3, v3, v2

    iget-object v4, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget v4, p0, Lcom/android/launcher3/util/f;->amd:F

    mul-float v4, v4, v2

    mul-float v4, v4, v2

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    invoke-virtual {v0, v3}, Lcom/android/launcher3/dragndrop/DragView;->setTranslationY(F)V

    .line 175
    iget-object v2, p0, Lcom/android/launcher3/util/f;->alW:Landroid/animation/TimeInterpolator;

    invoke-interface {v2, p1}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result p1

    sub-float/2addr v1, p1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragView;->setAlpha(F)V

    return-void
.end method

.method public run()V
    .locals 9

    .line 51
    iget-object v0, p0, Lcom/android/launcher3/util/f;->WH:Lcom/android/launcher3/ButtonDropTarget;

    iget-object v1, p0, Lcom/android/launcher3/util/f;->UO:Lcom/android/launcher3/m$a;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ButtonDropTarget;->g(Lcom/android/launcher3/m$a;)Landroid/graphics/Rect;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/util/f;->alZ:Landroid/graphics/Rect;

    .line 54
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    .line 55
    iget-object v0, p0, Lcom/android/launcher3/util/f;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v1, p0, Lcom/android/launcher3/util/f;->UO:Lcom/android/launcher3/m$a;

    iget-object v1, v1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    iget-object v2, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 56
    iget-object v0, p0, Lcom/android/launcher3/util/f;->UO:Lcom/android/launcher3/m$a;

    iget-object v0, v0, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragView;->getScaleX()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    .line 57
    iget-object v1, p0, Lcom/android/launcher3/util/f;->UO:Lcom/android/launcher3/m$a;

    iget-object v1, v1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v1}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 58
    iget-object v3, p0, Lcom/android/launcher3/util/f;->UO:Lcom/android/launcher3/m$a;

    iget-object v3, v3, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v3}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v0, v0, v3

    div-float/2addr v0, v2

    .line 59
    iget-object v2, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    iget v3, v2, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    add-float/2addr v3, v1

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 60
    iget-object v2, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    iget v3, v2, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    sub-float/2addr v3, v1

    float-to-int v1, v3

    iput v1, v2, Landroid/graphics/Rect;->right:I

    .line 61
    iget-object v1, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    add-float/2addr v2, v0

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 62
    iget-object v1, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    sub-float/2addr v2, v0

    float-to-int v0, v2

    iput v0, v1, Landroid/graphics/Rect;->bottom:I

    .line 63
    iget v0, p0, Lcom/android/launcher3/util/f;->alY:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/android/launcher3/util/f;->alX:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/util/f;->sQ()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/util/f;->sR()I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/android/launcher3/util/f;->mDuration:I

    .line 65
    iget v0, p0, Lcom/android/launcher3/util/f;->mDuration:I

    int-to-float v0, v0

    iget v1, p0, Lcom/android/launcher3/util/f;->mDuration:I

    add-int/lit16 v1, v1, 0x12c

    int-to-float v1, v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/android/launcher3/util/f;->amb:F

    .line 68
    iget-object v0, p0, Lcom/android/launcher3/util/f;->UO:Lcom/android/launcher3/m$a;

    iget-object v0, v0, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragView;->setColor(I)V

    .line 70
    iget v0, p0, Lcom/android/launcher3/util/f;->mDuration:I

    add-int/lit16 v4, v0, 0x12c

    .line 71
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    .line 78
    new-instance v5, Lcom/android/launcher3/util/f$1;

    invoke-direct {v5, p0, v0, v1, v4}, Lcom/android/launcher3/util/f$1;-><init>(Lcom/android/launcher3/util/f;JI)V

    .line 95
    new-instance v6, Lcom/android/launcher3/util/f$2;

    invoke-direct {v6, p0}, Lcom/android/launcher3/util/f$2;-><init>(Lcom/android/launcher3/util/f;)V

    .line 103
    iget-object v1, p0, Lcom/android/launcher3/util/f;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v0, p0, Lcom/android/launcher3/util/f;->UO:Lcom/android/launcher3/m$a;

    iget-object v2, v0, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    invoke-virtual/range {v1 .. v8}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/animation/ValueAnimator$AnimatorUpdateListener;ILandroid/animation/TimeInterpolator;Ljava/lang/Runnable;ILandroid/view/View;)V

    return-void
.end method

.method protected sQ()I
    .locals 6

    .line 115
    iget-object v0, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    neg-int v0, v0

    int-to-float v0, v0

    .line 117
    iget v1, p0, Lcom/android/launcher3/util/f;->alY:F

    iget v2, p0, Lcom/android/launcher3/util/f;->alY:F

    mul-float v1, v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v3, v0, v2

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v3, v3, v4

    add-float/2addr v1, v3

    const/4 v3, 0x0

    cmpl-float v5, v1, v3

    if-ltz v5, :cond_0

    .line 120
    iput v4, p0, Lcom/android/launcher3/util/f;->amd:F

    goto :goto_0

    .line 124
    :cond_0
    iget v1, p0, Lcom/android/launcher3/util/f;->alY:F

    iget v4, p0, Lcom/android/launcher3/util/f;->alY:F

    mul-float v1, v1, v4

    neg-float v0, v0

    mul-float v0, v0, v2

    div-float/2addr v1, v0

    iput v1, p0, Lcom/android/launcher3/util/f;->amd:F

    const/4 v1, 0x0

    .line 126
    :goto_0
    iget v0, p0, Lcom/android/launcher3/util/f;->alY:F

    neg-float v0, v0

    float-to-double v2, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v2, v0

    iget v0, p0, Lcom/android/launcher3/util/f;->amd:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v0

    .line 128
    iget-object v0, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v0

    neg-float v0, v0

    iget-object v1, p0, Lcom/android/launcher3/util/f;->alZ:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    .line 131
    iget v4, p0, Lcom/android/launcher3/util/f;->alX:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double v0, v0, v4

    mul-double v4, v2, v2

    div-double/2addr v0, v4

    double-to-float v0, v0

    iput v0, p0, Lcom/android/launcher3/util/f;->amc:F

    .line 132
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method protected sR()I
    .locals 6

    .line 143
    iget-object v0, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    neg-int v0, v0

    int-to-float v0, v0

    .line 145
    iget v1, p0, Lcom/android/launcher3/util/f;->alX:F

    iget v2, p0, Lcom/android/launcher3/util/f;->alX:F

    mul-float v1, v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v3, v0, v2

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v3, v3, v4

    add-float/2addr v1, v3

    const/4 v3, 0x0

    cmpl-float v5, v1, v3

    if-ltz v5, :cond_0

    .line 148
    iput v4, p0, Lcom/android/launcher3/util/f;->amc:F

    goto :goto_0

    .line 152
    :cond_0
    iget v1, p0, Lcom/android/launcher3/util/f;->alX:F

    iget v4, p0, Lcom/android/launcher3/util/f;->alX:F

    mul-float v1, v1, v4

    neg-float v0, v0

    mul-float v0, v0, v2

    div-float/2addr v1, v0

    iput v1, p0, Lcom/android/launcher3/util/f;->amc:F

    const/4 v1, 0x0

    .line 154
    :goto_0
    iget v0, p0, Lcom/android/launcher3/util/f;->alX:F

    neg-float v0, v0

    float-to-double v2, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v2, v0

    iget v0, p0, Lcom/android/launcher3/util/f;->amc:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v0

    .line 156
    iget-object v0, p0, Lcom/android/launcher3/util/f;->ama:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    neg-float v0, v0

    iget-object v1, p0, Lcom/android/launcher3/util/f;->alZ:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    .line 159
    iget v4, p0, Lcom/android/launcher3/util/f;->alY:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double v0, v0, v4

    mul-double v4, v2, v2

    div-double/2addr v0, v4

    double-to-float v0, v0

    iput v0, p0, Lcom/android/launcher3/util/f;->amd:F

    .line 160
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method
