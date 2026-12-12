.class public Lcom/android/launcher3/util/ag;
.super Ljava/lang/Object;
.source "VerticalFlingDetector.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# static fields
.field private static final anB:F = 2.2f

.field private static final anC:I = 0x3e8


# instance fields
.field private anD:F

.field private anE:F

.field private anF:F

.field private anG:F

.field private anH:Z

.field private anI:D

.field private mVelocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 39
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/android/launcher3/util/ag;->anD:F

    .line 40
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/android/launcher3/util/ag;->anE:F

    .line 41
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    const v0, 0x400ccccd    # 2.2f

    mul-float p1, p1, v0

    float-to-double v0, p1

    iput-wide v0, p0, Lcom/android/launcher3/util/ag;->anI:D

    return-void
.end method

.method private td()V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/android/launcher3/util/ag;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    return-void

    .line 85
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/util/ag;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 86
    iput-object v0, p0, Lcom/android/launcher3/util/ag;->mVelocityTracker:Landroid/view/VelocityTracker;

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 46
    iget-object p1, p0, Lcom/android/launcher3/util/ag;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez p1, :cond_0

    .line 47
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/util/ag;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 49
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/util/ag;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1, p2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 50
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 57
    :pswitch_0
    iget-boolean p1, p0, Lcom/android/launcher3/util/ag;->anH:Z

    if-eqz p1, :cond_1

    goto :goto_0

    .line 60
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/android/launcher3/util/ag;->anG:F

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-double v2, p1

    iget-wide v4, p0, Lcom/android/launcher3/util/ag;->anI:D

    cmpl-double p1, v2, v4

    if-lez p1, :cond_3

    .line 61
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/android/launcher3/util/ag;->anG:F

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    iget v2, p0, Lcom/android/launcher3/util/ag;->anF:F

    sub-float/2addr p2, v2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_3

    .line 62
    iput-boolean v0, p0, Lcom/android/launcher3/util/ag;->anH:Z

    goto :goto_0

    .line 66
    :pswitch_1
    iget-boolean p1, p0, Lcom/android/launcher3/util/ag;->anH:Z

    if-eqz p1, :cond_2

    .line 67
    iget-object p1, p0, Lcom/android/launcher3/util/ag;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 p2, 0x3e8

    iget v2, p0, Lcom/android/launcher3/util/ag;->anE:F

    invoke-virtual {p1, p2, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 69
    iget-object p1, p0, Lcom/android/launcher3/util/ag;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result p1

    iget p2, p0, Lcom/android/launcher3/util/ag;->anD:F

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2

    .line 70
    invoke-direct {p0}, Lcom/android/launcher3/util/ag;->td()V

    return v0

    .line 76
    :cond_2
    :pswitch_2
    invoke-direct {p0}, Lcom/android/launcher3/util/ag;->td()V

    goto :goto_0

    .line 52
    :pswitch_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/util/ag;->anF:F

    .line 53
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/util/ag;->anG:F

    .line 54
    iput-boolean v1, p0, Lcom/android/launcher3/util/ag;->anH:Z

    :cond_3
    :goto_0
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method
