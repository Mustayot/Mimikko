.class public Lcom/android/launcher3/x;
.super Ljava/lang/Object;
.source "InterruptibleInOutAnimator.java"


# static fields
.field private static final IN:I = 0x1

.field private static final OUT:I = 0x2

.field private static final STOPPED:I


# instance fields
.field mDirection:I

.field private mTag:Ljava/lang/Object;

.field private yv:J

.field private yw:F

.field private yx:F

.field private yy:Landroid/animation/ValueAnimator;

.field private yz:Z


# direct methods
.method public constructor <init>(Landroid/view/View;JFF)V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 39
    iput-boolean p1, p0, Lcom/android/launcher3/x;->yz:Z

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcom/android/launcher3/x;->mTag:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/android/launcher3/x;->mDirection:I

    const/4 v1, 0x2

    .line 51
    new-array v1, v1, [F

    aput p4, v1, v0

    aput p5, v1, p1

    invoke-static {v1}, Lcom/android/launcher3/ac;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/x;->yy:Landroid/animation/ValueAnimator;

    .line 52
    iput-wide p2, p0, Lcom/android/launcher3/x;->yv:J

    .line 53
    iput p4, p0, Lcom/android/launcher3/x;->yw:F

    .line 54
    iput p5, p0, Lcom/android/launcher3/x;->yx:F

    .line 56
    iget-object p1, p0, Lcom/android/launcher3/x;->yy:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/android/launcher3/x$1;

    invoke-direct {p2, p0}, Lcom/android/launcher3/x$1;-><init>(Lcom/android/launcher3/x;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method private X(I)V
    .locals 9

    .line 65
    iget-object v0, p0, Lcom/android/launcher3/x;->yy:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getCurrentPlayTime()J

    move-result-wide v0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 66
    iget v3, p0, Lcom/android/launcher3/x;->yx:F

    goto :goto_0

    :cond_0
    iget v3, p0, Lcom/android/launcher3/x;->yw:F

    .line 67
    :goto_0
    iget-boolean v4, p0, Lcom/android/launcher3/x;->yz:Z

    if-eqz v4, :cond_1

    iget v4, p0, Lcom/android/launcher3/x;->yw:F

    goto :goto_1

    :cond_1
    iget-object v4, p0, Lcom/android/launcher3/x;->yy:Landroid/animation/ValueAnimator;

    .line 68
    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    .line 71
    :goto_1
    invoke-virtual {p0}, Lcom/android/launcher3/x;->cancel()V

    .line 75
    iput p1, p0, Lcom/android/launcher3/x;->mDirection:I

    .line 78
    iget-wide v5, p0, Lcom/android/launcher3/x;->yv:J

    sub-long/2addr v5, v0

    .line 79
    iget-object p1, p0, Lcom/android/launcher3/x;->yy:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x0

    iget-wide v7, p0, Lcom/android/launcher3/x;->yv:J

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 81
    iget-object p1, p0, Lcom/android/launcher3/x;->yy:Landroid/animation/ValueAnimator;

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput v4, v0, v1

    aput v3, v0, v2

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 82
    iget-object p1, p0, Lcom/android/launcher3/x;->yy:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 83
    iput-boolean v1, p0, Lcom/android/launcher3/x;->yz:Z

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/android/launcher3/x;->yy:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    .line 88
    iput v0, p0, Lcom/android/launcher3/x;->mDirection:I

    return-void
.end method

.method public end()V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/android/launcher3/x;->yy:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    const/4 v0, 0x0

    .line 93
    iput v0, p0, Lcom/android/launcher3/x;->mDirection:I

    return-void
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/android/launcher3/x;->mTag:Ljava/lang/Object;

    return-object v0
.end method

.method public iM()V
    .locals 1

    const/4 v0, 0x1

    .line 109
    invoke-direct {p0, v0}, Lcom/android/launcher3/x;->X(I)V

    return-void
.end method

.method public iN()V
    .locals 1

    const/4 v0, 0x2

    .line 119
    invoke-direct {p0, v0}, Lcom/android/launcher3/x;->X(I)V

    return-void
.end method

.method public iO()Landroid/animation/ValueAnimator;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/android/launcher3/x;->yy:Landroid/animation/ValueAnimator;

    return-object v0
.end method

.method public isStopped()Z
    .locals 1

    .line 100
    iget v0, p0, Lcom/android/launcher3/x;->mDirection:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setTag(Ljava/lang/Object;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/android/launcher3/x;->mTag:Ljava/lang/Object;

    return-void
.end method
