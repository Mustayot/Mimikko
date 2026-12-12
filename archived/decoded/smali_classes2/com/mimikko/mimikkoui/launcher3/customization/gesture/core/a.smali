.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;
.super Ljava/lang/Object;
.source "GestureScrollToController.java"

# interfaces
.implements Lcom/android/launcher3/util/ae;


# static fields
.field public static final MIN_DISTANCE_FOR_FLING:I = 0x19

.field public static final MIN_FLING_VELOCITY:I = 0x190


# instance fields
.field private anF:F

.field private anG:F

.field private final ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

.field private con:I

.field private coo:Ldef/ayp;

.field private mMinFlingVelocity:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 36
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object p1

    const/high16 v0, 0x41c80000    # 25.0f

    .line 37
    invoke-static {p1, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->con:I

    const/high16 v0, 0x43c80000    # 400.0f

    .line 38
    invoke-static {p1, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mMinFlingVelocity:I

    return-void
.end method


# virtual methods
.method public a(Ldef/ayp;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->coo:Ldef/ayp;

    return-void
.end method

.method public d(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 48
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 49
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 50
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    .line 51
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    .line 76
    :pswitch_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    return v3

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 80
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v0, 0x3e8

    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    return v2

    .line 56
    :pswitch_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v1, :cond_1

    return v3

    .line 59
    :cond_1
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->anF:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    sub-float/2addr v1, v4

    .line 60
    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->anG:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr v4, p1

    .line 61
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result p1

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/4 v0, 0x0

    .line 64
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->anF:F

    .line 65
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->anG:F

    .line 66
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget v6, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->con:I

    int-to-float v6, v6

    cmpl-float v5, v5, v6

    if-lez v5, :cond_4

    .line 67
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mMinFlingVelocity:I

    int-to-float v5, v5

    cmpl-float p1, p1, v5

    if-lez p1, :cond_4

    .line 68
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v1, v5

    cmpg-float p1, p1, v1

    if-gez p1, :cond_4

    .line 69
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->coo:Ldef/ayp;

    if-eqz p1, :cond_3

    .line 70
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->coo:Ldef/ayp;

    cmpl-float v0, v4, v0

    if-lez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x1

    :goto_0
    invoke-interface {p1, v3}, Ldef/ayp;->lx(I)V

    :cond_3
    return v2

    :cond_4
    :goto_1
    :pswitch_2
    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public e(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getCurrentPageScreenId()J

    move-result-wide v0

    const/4 v2, 0x0

    const-wide/16 v3, -0x3e9

    cmp-long v5, v0, v3

    if-nez v5, :cond_0

    return v2

    .line 96
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->coo:Ldef/ayp;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->coo:Ldef/ayp;

    invoke-interface {v0}, Ldef/ayp;->isShowing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 99
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v0

    if-eqz v0, :cond_2

    return v2

    .line 103
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 104
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    .line 105
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    .line 121
    :pswitch_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v1, :cond_3

    return v2

    .line 126
    :cond_3
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->anF:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-nez v1, :cond_4

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->anG:F

    cmpl-float v1, v1, v3

    if-nez v1, :cond_4

    return v2

    .line 130
    :cond_4
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->anF:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 131
    iget v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->anG:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 132
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v4, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 133
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v5, 0x3e8

    invoke-virtual {v4, v5}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 134
    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->con:I

    int-to-float v4, v4

    cmpl-float v4, v3, v4

    if-lez v4, :cond_6

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 135
    invoke-virtual {v4, v0}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mMinFlingVelocity:I

    int-to-float v4, v4

    cmpl-float v0, v0, v4

    if-lez v0, :cond_6

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v3, v0

    cmpg-float v0, v1, v3

    if-gez v0, :cond_6

    .line 138
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    return v0

    .line 108
    :pswitch_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_5

    .line 109
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    goto :goto_0

    .line 111
    :cond_5
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 113
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->anF:F

    .line 114
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->anG:F

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/core/a;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_6
    :goto_1
    :pswitch_2
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method
