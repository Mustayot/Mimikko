.class public Lcom/android/launcher3/o;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FirstFrameAnimatorHelper.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "FirstFrameAnimatorHlpr"

.field private static final wF:I = 0x3e8

.field private static final wG:I = 0x10

.field private static wK:Landroid/view/ViewTreeObserver$OnDrawListener;

.field static wL:J

.field private static wM:Z


# instance fields
.field private mStartTime:J

.field private final mTarget:Landroid/view/View;

.field private wH:J

.field private wI:Z

.field private wJ:Z


# direct methods
.method public constructor <init>(Landroid/animation/ValueAnimator;Landroid/view/View;)V
    .locals 2

    .line 49
    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const-wide/16 v0, -0x1

    .line 41
    iput-wide v0, p0, Lcom/android/launcher3/o;->mStartTime:J

    .line 50
    iput-object p2, p0, Lcom/android/launcher3/o;->mTarget:Landroid/view/View;

    .line 51
    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewPropertyAnimator;Landroid/view/View;)V
    .locals 2

    .line 54
    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const-wide/16 v0, -0x1

    .line 41
    iput-wide v0, p0, Lcom/android/launcher3/o;->mStartTime:J

    .line 55
    iput-object p2, p0, Lcom/android/launcher3/o;->mTarget:Landroid/view/View;

    .line 56
    invoke-virtual {p1, p0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method public static Y(Z)V
    .locals 0

    .line 67
    sput-boolean p0, Lcom/android/launcher3/o;->wM:Z

    return-void
.end method

.method public static d(Landroid/view/View;)V
    .locals 2

    .line 71
    sget-object v0, Lcom/android/launcher3/o;->wK:Landroid/view/ViewTreeObserver$OnDrawListener;

    if-eqz v0, :cond_0

    .line 72
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    sget-object v1, Lcom/android/launcher3/o;->wK:Landroid/view/ViewTreeObserver$OnDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    .line 74
    :cond_0
    new-instance v0, Lcom/android/launcher3/o$1;

    invoke-direct {v0}, Lcom/android/launcher3/o$1;-><init>()V

    sput-object v0, Lcom/android/launcher3/o;->wK:Landroid/view/ViewTreeObserver$OnDrawListener;

    .line 85
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    sget-object v0, Lcom/android/launcher3/o;->wK:Landroid/view/ViewTreeObserver$OnDrawListener;

    invoke-virtual {p0, v0}, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    const/4 p0, 0x1

    .line 86
    sput-boolean p0, Lcom/android/launcher3/o;->wM:Z

    return-void
.end method


# virtual methods
.method public a(Landroid/animation/ValueAnimator;)V
    .locals 7

    .line 141
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getCurrentPlayTime()J

    move-result-wide v0

    long-to-float v0, v0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v1

    long-to-float v1, v1

    div-float/2addr v0, v1

    const-string v1, "FirstFrameAnimatorHlpr"

    .line 142
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-wide v3, Lcom/android/launcher3/o;->wL:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v3, Lcom/android/launcher3/o;->wL:J

    iget-wide v5, p0, Lcom/android/launcher3/o;->wH:J

    sub-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ") "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/launcher3/o;->mTarget:Landroid/view/View;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " dirty? "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/launcher3/o;->mTarget:Landroid/view/View;

    .line 144
    invoke-virtual {v3}, Landroid/view/View;->isDirty()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 142
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 61
    check-cast p1, Landroid/animation/ValueAnimator;

    .line 62
    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 63
    invoke-virtual {p0, p1}, Lcom/android/launcher3/o;->onAnimationUpdate(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    .line 90
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 91
    iget-wide v4, v0, Lcom/android/launcher3/o;->mStartTime:J

    const-wide/16 v6, -0x1

    cmp-long v8, v4, v6

    if-nez v8, :cond_0

    .line 92
    sget-wide v4, Lcom/android/launcher3/o;->wL:J

    iput-wide v4, v0, Lcom/android/launcher3/o;->wH:J

    .line 93
    iput-wide v2, v0, Lcom/android/launcher3/o;->mStartTime:J

    .line 96
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/animation/ValueAnimator;->getCurrentPlayTime()J

    move-result-wide v4

    const/high16 v6, 0x3f800000    # 1.0f

    .line 97
    invoke-virtual/range {p1 .. p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Float;->compare(FF)I

    move-result v6

    const/4 v8, 0x1

    if-nez v6, :cond_1

    const/4 v6, 0x1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    .line 99
    :goto_0
    iget-boolean v9, v0, Lcom/android/launcher3/o;->wI:Z

    if-nez v9, :cond_5

    sget-boolean v9, Lcom/android/launcher3/o;->wM:Z

    if-eqz v9, :cond_5

    .line 104
    invoke-virtual/range {p1 .. p1}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v9

    cmp-long v11, v4, v9

    if-gez v11, :cond_5

    if-nez v6, :cond_5

    .line 105
    iput-boolean v8, v0, Lcom/android/launcher3/o;->wI:Z

    .line 106
    sget-wide v9, Lcom/android/launcher3/o;->wL:J

    iget-wide v11, v0, Lcom/android/launcher3/o;->wH:J

    sub-long/2addr v9, v11

    const-wide/16 v11, 0x3e8

    const-wide/16 v13, 0x0

    cmp-long v6, v9, v13

    if-nez v6, :cond_2

    .line 110
    iget-wide v7, v0, Lcom/android/launcher3/o;->mStartTime:J

    add-long/2addr v7, v11

    cmp-long v6, v2, v7

    if-gez v6, :cond_2

    cmp-long v6, v4, v13

    if-lez v6, :cond_2

    .line 113
    iget-object v2, v0, Lcom/android/launcher3/o;->mTarget:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    .line 114
    invoke-virtual {v1, v13, v14}, Landroid/animation/ValueAnimator;->setCurrentPlayTime(J)V

    goto :goto_1

    :cond_2
    const-wide/16 v6, 0x1

    cmp-long v8, v9, v6

    if-nez v8, :cond_3

    .line 118
    iget-wide v13, v0, Lcom/android/launcher3/o;->mStartTime:J

    add-long/2addr v13, v11

    cmp-long v8, v2, v13

    if-gez v8, :cond_3

    iget-boolean v8, v0, Lcom/android/launcher3/o;->wJ:Z

    if-nez v8, :cond_3

    iget-wide v11, v0, Lcom/android/launcher3/o;->mStartTime:J

    const-wide/16 v13, 0x10

    add-long/2addr v11, v13

    cmp-long v8, v2, v11

    if-lez v8, :cond_3

    cmp-long v2, v4, v13

    if-lez v2, :cond_3

    .line 122
    invoke-virtual {v1, v13, v14}, Landroid/animation/ValueAnimator;->setCurrentPlayTime(J)V

    const/4 v1, 0x1

    .line 123
    iput-boolean v1, v0, Lcom/android/launcher3/o;->wJ:Z

    goto :goto_1

    :cond_3
    cmp-long v2, v9, v6

    if-lez v2, :cond_4

    .line 126
    iget-object v2, v0, Lcom/android/launcher3/o;->mTarget:Landroid/view/View;

    new-instance v3, Lcom/android/launcher3/o$2;

    invoke-direct {v3, p0, v1}, Lcom/android/launcher3/o$2;-><init>(Lcom/android/launcher3/o;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_1
    const/4 v1, 0x0

    .line 134
    iput-boolean v1, v0, Lcom/android/launcher3/o;->wI:Z

    :cond_5
    return-void
.end method
