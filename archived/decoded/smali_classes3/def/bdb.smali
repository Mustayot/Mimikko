.class public Ldef/bdb;
.super Ljava/lang/Object;
.source "CupcakeGestureDetector.java"

# interfaces
.implements Ldef/bde;


# instance fields
.field aSe:F

.field private final aSf:F

.field private final akt:F

.field aoq:F

.field private aor:Z

.field protected cHm:Ldef/bdf;

.field private mVelocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 38
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Ldef/bdb;->aSf:F

    .line 39
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldef/bdb;->akt:F

    return-void
.end method


# virtual methods
.method public GL()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public a(Ldef/bdf;)V
    .locals 0

    .line 33
    iput-object p1, p0, Ldef/bdb;->cHm:Ldef/bdf;

    return-void
.end method

.method public isDragging()Z
    .locals 1

    .line 60
    iget-boolean v0, p0, Ldef/bdb;->aor:Z

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 11

    .line 65
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 103
    :pswitch_0
    iget-object p1, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_4

    .line 104
    iget-object p1, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    .line 105
    iput-object v1, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    goto/16 :goto_0

    .line 79
    :pswitch_1
    invoke-virtual {p0, p1}, Ldef/bdb;->v(Landroid/view/MotionEvent;)F

    move-result v0

    .line 80
    invoke-virtual {p0, p1}, Ldef/bdb;->w(Landroid/view/MotionEvent;)F

    move-result v1

    .line 81
    iget v4, p0, Ldef/bdb;->aSe:F

    sub-float v4, v0, v4

    iget v5, p0, Ldef/bdb;->aoq:F

    sub-float v5, v1, v5

    .line 83
    iget-boolean v6, p0, Ldef/bdb;->aor:Z

    if-nez v6, :cond_1

    mul-float v6, v4, v4

    mul-float v7, v5, v5

    add-float/2addr v6, v7

    float-to-double v6, v6

    .line 86
    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    iget v8, p0, Ldef/bdb;->akt:F

    float-to-double v8, v8

    cmpl-double v10, v6, v8

    if-ltz v10, :cond_0

    const/4 v2, 0x1

    :cond_0
    iput-boolean v2, p0, Ldef/bdb;->aor:Z

    .line 89
    :cond_1
    iget-boolean v2, p0, Ldef/bdb;->aor:Z

    if-eqz v2, :cond_4

    .line 90
    iget-object v2, p0, Ldef/bdb;->cHm:Ldef/bdf;

    invoke-interface {v2, v4, v5}, Ldef/bdf;->r(FF)V

    .line 91
    iput v0, p0, Ldef/bdb;->aSe:F

    .line 92
    iput v1, p0, Ldef/bdb;->aoq:F

    .line 94
    iget-object v0, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_4

    .line 95
    iget-object v0, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 111
    :pswitch_2
    iget-boolean v0, p0, Ldef/bdb;->aor:Z

    if-eqz v0, :cond_2

    .line 112
    iget-object v0, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_2

    .line 113
    invoke-virtual {p0, p1}, Ldef/bdb;->v(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Ldef/bdb;->aSe:F

    .line 114
    invoke-virtual {p0, p1}, Ldef/bdb;->w(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Ldef/bdb;->aoq:F

    .line 117
    iget-object v0, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 118
    iget-object p1, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v0, 0x3e8

    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 120
    iget-object p1, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result p1

    iget-object v0, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 121
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    .line 125
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget v4, p0, Ldef/bdb;->aSf:F

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_2

    .line 126
    iget-object v2, p0, Ldef/bdb;->cHm:Ldef/bdf;

    iget v4, p0, Ldef/bdb;->aSe:F

    iget v5, p0, Ldef/bdb;->aoq:F

    neg-float p1, p1

    neg-float v0, v0

    invoke-interface {v2, v4, v5, p1, v0}, Ldef/bdf;->c(FFFF)V

    .line 133
    :cond_2
    iget-object p1, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_4

    .line 134
    iget-object p1, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    .line 135
    iput-object v1, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    goto :goto_0

    .line 67
    :pswitch_3
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 68
    iget-object v0, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_3

    .line 69
    iget-object v0, p0, Ldef/bdb;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 72
    :cond_3
    invoke-virtual {p0, p1}, Ldef/bdb;->v(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Ldef/bdb;->aSe:F

    .line 73
    invoke-virtual {p0, p1}, Ldef/bdb;->w(Landroid/view/MotionEvent;)F

    move-result p1

    iput p1, p0, Ldef/bdb;->aoq:F

    .line 74
    iput-boolean v2, p0, Ldef/bdb;->aor:Z

    :cond_4
    :goto_0
    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method v(Landroid/view/MotionEvent;)F
    .locals 0

    .line 46
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    return p1
.end method

.method w(Landroid/view/MotionEvent;)F
    .locals 0

    .line 50
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    return p1
.end method
