.class public Lcom/android/launcher3/dragndrop/e;
.super Ljava/lang/Object;
.source "FlingToDeleteHelper.java"


# static fields
.field private static final WF:F = 35.0f


# instance fields
.field private final WG:I

.field private WH:Lcom/android/launcher3/ButtonDropTarget;

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private final pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/e;->pD:Lcom/android/launcher3/Launcher;

    .line 47
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$g;->drag_flingToDeleteMinVelocity:I

    .line 48
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/dragndrop/e;->WG:I

    return-void
.end method

.method private b(Landroid/graphics/PointF;Landroid/graphics/PointF;)F
    .locals 3

    .line 133
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p2, Landroid/graphics/PointF;->x:F

    mul-float v0, v0, v1

    iget v1, p1, Landroid/graphics/PointF;->y:F

    iget v2, p2, Landroid/graphics/PointF;->y:F

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    .line 134
    invoke-virtual {p1}, Landroid/graphics/PointF;->length()F

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/PointF;->length()F

    move-result p2

    mul-float p1, p1, p2

    div-float/2addr v0, p1

    float-to-double p1, v0

    .line 133
    invoke-static {p1, p2}, Ljava/lang/Math;->acos(D)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method private pC()Landroid/graphics/PointF;
    .locals 7

    .line 108
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/e;->WH:Lcom/android/launcher3/ButtonDropTarget;

    if-nez v0, :cond_0

    .line 109
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/e;->pD:Lcom/android/launcher3/Launcher;

    sget v1, Lcom/android/launcher3/ba$j;->delete_target_text:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/ButtonDropTarget;

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/e;->WH:Lcom/android/launcher3/ButtonDropTarget;

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/e;->WH:Lcom/android/launcher3/ButtonDropTarget;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/e;->WH:Lcom/android/launcher3/ButtonDropTarget;

    invoke-virtual {v0}, Lcom/android/launcher3/ButtonDropTarget;->hj()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 112
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/e;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 113
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/e;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v3, 0x3e8

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v2, v3, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 114
    new-instance v0, Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/e;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v2

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/e;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    const/high16 v2, 0x42100000    # 36.0f

    .line 116
    iget-object v3, p0, Lcom/android/launcher3/dragndrop/e;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v3

    iget v4, p0, Lcom/android/launcher3/dragndrop/e;->WG:I

    int-to-float v4, v4

    const/high16 v5, -0x40800000    # -1.0f

    const/4 v6, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_2

    .line 118
    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, v6, v5}, Landroid/graphics/PointF;-><init>(FF)V

    .line 119
    invoke-direct {p0, v0, v2}, Lcom/android/launcher3/dragndrop/e;->b(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v2

    goto :goto_0

    .line 120
    :cond_2
    iget-object v3, p0, Lcom/android/launcher3/dragndrop/e;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/launcher3/k;->ih()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/e;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 121
    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v3

    iget v4, p0, Lcom/android/launcher3/dragndrop/e;->WG:I

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_3

    .line 123
    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    .line 124
    invoke-direct {p0, v0, v2}, Lcom/android/launcher3/dragndrop/e;->b(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v2

    :cond_3
    :goto_0
    float-to-double v2, v2

    const-wide v4, 0x4041800000000000L    # 35.0

    .line 126
    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    cmpg-double v6, v2, v4

    if-gtz v6, :cond_4

    return-object v0

    :cond_4
    return-object v1

    :cond_5
    :goto_1
    return-object v1
.end method


# virtual methods
.method public b(JLandroid/view/DragEvent;)V
    .locals 9

    .line 64
    invoke-virtual {p3}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    return-void

    :pswitch_0
    const/4 v0, 0x2

    const/4 v5, 0x2

    goto :goto_0

    :pswitch_1
    const/4 v0, 0x0

    const/4 v5, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    const/4 v5, 0x1

    .line 77
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 78
    invoke-virtual {p3}, Landroid/view/DragEvent;->getX()F

    move-result v6

    invoke-virtual {p3}, Landroid/view/DragEvent;->getY()F

    move-result v7

    const/4 v8, 0x0

    move-wide v1, p1

    .line 77
    invoke-static/range {v1 .. v8}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p1

    .line 79
    invoke-virtual {p0, p1}, Lcom/android/launcher3/dragndrop/e;->s(Landroid/view/MotionEvent;)V

    .line 80
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public j(Lcom/android/launcher3/m$a;)Ljava/lang/Runnable;
    .locals 4

    .line 95
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/e;->pC()Landroid/graphics/PointF;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 99
    :cond_0
    new-instance v1, Lcom/android/launcher3/util/f;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/e;->WH:Lcom/android/launcher3/ButtonDropTarget;

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/e;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {v1, p1, v0, v2, v3}, Lcom/android/launcher3/util/f;-><init>(Lcom/android/launcher3/m$a;Landroid/graphics/PointF;Lcom/android/launcher3/ButtonDropTarget;Lcom/android/launcher3/Launcher;)V

    return-object v1
.end method

.method public pB()Lcom/android/launcher3/m;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/e;->WH:Lcom/android/launcher3/ButtonDropTarget;

    return-object v0
.end method

.method public releaseVelocityTracker()V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/e;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/e;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 86
    iput-object v0, p0, Lcom/android/launcher3/dragndrop/e;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method public s(Landroid/view/MotionEvent;)V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/e;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 53
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/e;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 55
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/e;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    return-void
.end method
