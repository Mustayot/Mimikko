.class public Lcom/aleaf/eleastictyview/e;
.super Ljava/lang/Object;
.source "ElasticityViewHelper.java"


# static fields
.field protected static final HORIZONTAL:I = 0x0

.field protected static final INVALID_POINTER:I = -0x1

.field private static final TAG:Ljava/lang/String; = "ElasticityViewHelper"

.field protected static final VERTICAL:I = 0x1

.field private static final lH:Z = true

.field protected static final lI:I = 0x12c

.field protected static final lJ:F = 1.1f

.field protected static final lK:I = 0x0

.field protected static final lL:I = 0x1

.field protected static final lM:I = 0x2

.field protected static final lN:I = 0x3

.field protected static final lO:I = 0x4

.field protected static final lP:I = 0xfa

.field protected static final lQ:I = 0xfa


# instance fields
.field protected lR:I

.field protected lS:I

.field protected lT:F

.field protected lU:I

.field protected lV:F

.field protected lW:F

.field protected lX:Z

.field protected lY:Z

.field private lZ:Landroid/view/animation/Interpolator;

.field protected mActivePointerId:I

.field protected mFrom:F

.field protected mMaximumVelocity:I

.field protected mOffset:F

.field protected mOrientation:I

.field protected mState:I

.field protected mTouchSlop:I

.field protected mView:Landroid/view/View;

.field private ma:Landroid/view/animation/Animation;

.field private mb:Landroid/view/animation/Interpolator;

.field private mc:Landroid/view/animation/Interpolator;

.field protected md:Lcom/aleaf/eleastictyview/d;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lcom/aleaf/eleastictyview/e;->mState:I

    const/4 v0, 0x1

    .line 56
    iput v0, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    const/4 v1, -0x1

    .line 72
    iput v1, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    .line 74
    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/e;->lX:Z

    .line 75
    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/e;->lY:Z

    .line 87
    iput-object p1, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    .line 88
    instance-of v0, p1, Lcom/aleaf/eleastictyview/d;

    if-eqz v0, :cond_0

    .line 91
    check-cast p1, Lcom/aleaf/eleastictyview/d;

    iput-object p1, p0, Lcom/aleaf/eleastictyview/e;->md:Lcom/aleaf/eleastictyview/d;

    return-void

    .line 89
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "ElasticityViewHelper init view must implement ElasticityScrollable"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic a(Lcom/aleaf/eleastictyview/e;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/e;->invalidate()V

    return-void
.end method

.method public static b(Landroid/content/Context;F)I
    .locals 1

    .line 615
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    .line 614
    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private ev()V
    .locals 1

    .line 519
    new-instance v0, Lcom/aleaf/eleastictyview/e$1;

    invoke-direct {v0, p0}, Lcom/aleaf/eleastictyview/e$1;-><init>(Lcom/aleaf/eleastictyview/e;)V

    iput-object v0, p0, Lcom/aleaf/eleastictyview/e;->ma:Landroid/view/animation/Animation;

    .line 534
    new-instance v0, Lcom/aleaf/eleastictyview/e$2;

    invoke-direct {v0, p0}, Lcom/aleaf/eleastictyview/e$2;-><init>(Lcom/aleaf/eleastictyview/e;)V

    iput-object v0, p0, Lcom/aleaf/eleastictyview/e;->mb:Landroid/view/animation/Interpolator;

    .line 541
    new-instance v0, Lcom/aleaf/eleastictyview/e$3;

    invoke-direct {v0, p0}, Lcom/aleaf/eleastictyview/e$3;-><init>(Lcom/aleaf/eleastictyview/e;)V

    iput-object v0, p0, Lcom/aleaf/eleastictyview/e;->mc:Landroid/view/animation/Interpolator;

    .line 548
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/aleaf/eleastictyview/e;->lZ:Landroid/view/animation/Interpolator;

    return-void
.end method

.method private ew()V
    .locals 3

    .line 557
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->ma:Landroid/view/animation/Animation;

    iget v1, p0, Lcom/aleaf/eleastictyview/e;->lR:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 558
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->ma:Landroid/view/animation/Animation;

    iget-object v1, p0, Lcom/aleaf/eleastictyview/e;->mb:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 559
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    iget-object v1, p0, Lcom/aleaf/eleastictyview/e;->ma:Landroid/view/animation/Animation;

    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method private invalidate()V
    .locals 1

    .line 552
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    .locals 3

    .line 313
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 314
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 315
    iget v2, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    if-ne v1, v2, :cond_1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 319
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    :cond_1
    return-void
.end method


# virtual methods
.method public G(Ljava/lang/String;)V
    .locals 1

    const-string v0, "ElasticityViewHelper"

    .line 570
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public H(Ljava/lang/String;)V
    .locals 1

    const-string v0, "ElasticityViewHelper"

    .line 574
    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public J(Ljava/lang/String;)V
    .locals 1

    const-string v0, "ElasticityViewHelper"

    .line 578
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected a(Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 96
    iget-object p2, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setWillNotDraw(Z)V

    .line 97
    iget-object p2, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    instance-of p2, p2, Landroid/view/ViewGroup;

    if-eqz p2, :cond_0

    .line 99
    iget-object p2, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    check-cast p2, Landroid/view/ViewGroup;

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 102
    :cond_0
    iget-object p2, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 103
    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/aleaf/eleastictyview/e;->mTouchSlop:I

    .line 105
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v0

    iput v0, p0, Lcom/aleaf/eleastictyview/e;->mMaximumVelocity:I

    const/16 v0, 0xfa

    .line 107
    iput v0, p0, Lcom/aleaf/eleastictyview/e;->lR:I

    .line 108
    iput v0, p0, Lcom/aleaf/eleastictyview/e;->lS:I

    .line 109
    sget-object v0, Lcom/aleaf/eleastictyview/f$l;->ElasticityView:[I

    invoke-virtual {p2, p1, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 110
    sget v0, Lcom/aleaf/eleastictyview/f$l;->ElasticityView_ev_orientation:I

    iget v1, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    .line 111
    sget v0, Lcom/aleaf/eleastictyview/f$l;->ElasticityView_ev_enable_spring_effect_when_drag:I

    iget-boolean v1, p0, Lcom/aleaf/eleastictyview/e;->lY:Z

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/e;->lX:Z

    .line 113
    sget v0, Lcom/aleaf/eleastictyview/f$l;->ElasticityView_ev_enable_spring_effect_when_fling:I

    iget-boolean v1, p0, Lcom/aleaf/eleastictyview/e;->lY:Z

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/e;->lY:Z

    .line 115
    sget v0, Lcom/aleaf/eleastictyview/f$l;->ElasticityView_ev_max_over_scroll_offset:I

    const/high16 v1, 0x43960000    # 300.0f

    .line 116
    invoke-static {p2, v1}, Lcom/aleaf/eleastictyview/e;->b(Landroid/content/Context;F)I

    move-result p2

    .line 115
    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/aleaf/eleastictyview/e;->lU:I

    .line 117
    sget p2, Lcom/aleaf/eleastictyview/f$l;->ElasticityView_ev_max_over_scroll_offset_ratio:I

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/aleaf/eleastictyview/e;->lV:F

    .line 119
    sget p2, Lcom/aleaf/eleastictyview/f$l;->ElasticityView_ev_max_over_scroll_scale:I

    const v0, 0x3f8ccccd    # 1.1f

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/aleaf/eleastictyview/e;->lW:F

    .line 121
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 123
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/e;->ev()V

    .line 125
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "init mSlop="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/aleaf/eleastictyview/e;->mTouchSlop:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    return-void
.end method

.method protected a(ZZF)Z
    .locals 2

    .line 450
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->md:Lcom/aleaf/eleastictyview/d;

    invoke-interface {v0}, Lcom/aleaf/eleastictyview/d;->ej()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    cmpl-float p1, p3, v1

    if-lez p1, :cond_0

    return v0

    :cond_0
    if-nez p2, :cond_1

    cmpg-float p1, p3, v1

    if-gez p1, :cond_1

    return v0

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public absorbGlows(II)V
    .locals 4

    .line 467
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "absorbGlows velocityX = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", velocityY = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    .line 468
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/e;->lY:Z

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mState:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_4

    .line 469
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move p1, p2

    .line 470
    :cond_0
    iget p2, p0, Lcom/aleaf/eleastictyview/e;->mMaximumVelocity:I

    if-lez p2, :cond_1

    .line 471
    iget p2, p0, Lcom/aleaf/eleastictyview/e;->lU:I

    neg-int p2, p2

    mul-int p2, p2, p1

    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mMaximumVelocity:I

    div-int/2addr p2, v0

    int-to-float p2, p2

    iput p2, p0, Lcom/aleaf/eleastictyview/e;->mFrom:F

    goto :goto_0

    :cond_1
    neg-int p2, p1

    int-to-float p2, p2

    const v0, 0x3ccccccd    # 0.025f

    mul-float p2, p2, v0

    .line 473
    iput p2, p0, Lcom/aleaf/eleastictyview/e;->mFrom:F

    .line 474
    iget p2, p0, Lcom/aleaf/eleastictyview/e;->mFrom:F

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v0, p0, Lcom/aleaf/eleastictyview/e;->lU:I

    int-to-float v0, v0

    cmpl-float p2, p2, v0

    if-lez p2, :cond_3

    .line 475
    iget p2, p0, Lcom/aleaf/eleastictyview/e;->lU:I

    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mFrom:F

    const/4 v3, 0x0

    cmpg-float v0, v0, v3

    if-gez v0, :cond_2

    const/4 v2, -0x1

    :cond_2
    mul-int p2, p2, v2

    int-to-float p2, p2

    iput p2, p0, Lcom/aleaf/eleastictyview/e;->mFrom:F

    .line 479
    :cond_3
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "absorbGlows v = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", mMaxOverScrollOffset = "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/aleaf/eleastictyview/e;->lU:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " mMaximumVelocity = "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/aleaf/eleastictyview/e;->mMaximumVelocity:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", mFrom = "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/aleaf/eleastictyview/e;->mFrom:F

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    .line 482
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->ex()V

    .line 483
    invoke-virtual {p0, v1}, Lcom/aleaf/eleastictyview/e;->setState(I)V

    :cond_4
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 590
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mState:I

    if-nez v0, :cond_0

    .line 591
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->md:Lcom/aleaf/eleastictyview/d;

    invoke-interface {v0, p1}, Lcom/aleaf/eleastictyview/d;->c(Landroid/graphics/Canvas;)V

    goto :goto_3

    .line 593
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 596
    iget v1, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/aleaf/eleastictyview/e;->lU:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 597
    iget-object v2, p0, Lcom/aleaf/eleastictyview/e;->lZ:Landroid/view/animation/Interpolator;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/aleaf/eleastictyview/e;->lZ:Landroid/view/animation/Interpolator;

    .line 598
    invoke-interface {v2, v1}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v1

    .line 599
    :cond_1
    iget v2, p0, Lcom/aleaf/eleastictyview/e;->lW:F

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v2, v3

    mul-float v1, v1, v2

    add-float/2addr v1, v3

    .line 600
    iget v2, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v2, v4, :cond_3

    .line 601
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->getHeight()I

    move-result v2

    .line 602
    iget v4, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_2

    const/4 v2, 0x0

    goto :goto_0

    :cond_2
    iget-object v4, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getScrollY()I

    move-result v4

    add-int/2addr v2, v4

    int-to-float v2, v2

    :goto_0
    invoke-virtual {p1, v3, v1, v5, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    goto :goto_2

    .line 604
    :cond_3
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->getWidth()I

    move-result v2

    .line 605
    iget v4, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_4

    const/4 v2, 0x0

    goto :goto_1

    :cond_4
    iget-object v4, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getScrollX()I

    move-result v4

    add-int/2addr v2, v4

    int-to-float v2, v2

    :goto_1
    invoke-virtual {p1, v1, v3, v2, v5}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 608
    :goto_2
    iget-object v1, p0, Lcom/aleaf/eleastictyview/e;->md:Lcom/aleaf/eleastictyview/d;

    invoke-interface {v1, p1}, Lcom/aleaf/eleastictyview/d;->c(Landroid/graphics/Canvas;)V

    .line 609
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :goto_3
    return-void
.end method

.method protected el()Z
    .locals 3

    .line 187
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mState:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method protected em()Z
    .locals 2

    .line 191
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method protected en()Z
    .locals 2

    .line 195
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public eo()Z
    .locals 1

    .line 200
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/e;->lX:Z

    return v0
.end method

.method protected ep()V
    .locals 2

    .line 205
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->lV:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 206
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->getHeight()I

    move-result v0

    :goto_0
    int-to-float v0, v0

    iget v1, p0, Lcom/aleaf/eleastictyview/e;->lV:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/aleaf/eleastictyview/e;->lU:I

    :cond_1
    return-void
.end method

.method public eq()V
    .locals 0

    .line 216
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->ep()V

    return-void
.end method

.method protected er()Z
    .locals 2

    .line 503
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Landroid/support/v4/view/ViewCompat;->canScrollVertically(Landroid/view/View;I)Z

    move-result v0

    return v0
.end method

.method protected es()Z
    .locals 2

    .line 507
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/support/v4/view/ViewCompat;->canScrollVertically(Landroid/view/View;I)Z

    move-result v0

    return v0
.end method

.method protected et()Z
    .locals 2

    .line 511
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Landroid/support/v4/view/ViewCompat;->canScrollHorizontally(Landroid/view/View;I)Z

    move-result v0

    return v0
.end method

.method protected eu()Z
    .locals 2

    .line 515
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/support/v4/view/ViewCompat;->canScrollHorizontally(Landroid/view/View;I)Z

    move-result v0

    return v0
.end method

.method protected ex()V
    .locals 3

    .line 563
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->ma:Landroid/view/animation/Animation;

    iget v1, p0, Lcom/aleaf/eleastictyview/e;->lS:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 564
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->ma:Landroid/view/animation/Animation;

    iget-object v1, p0, Lcom/aleaf/eleastictyview/e;->mc:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 565
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    iget-object v1, p0, Lcom/aleaf/eleastictyview/e;->ma:Landroid/view/animation/Animation;

    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public getHeight()I
    .locals 1

    .line 582
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 586
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    return v0
.end method

.method public i(F)V
    .locals 0
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 1.0
            to = 1.5
        .end annotation
    .end param

    .line 143
    iput p1, p0, Lcom/aleaf/eleastictyview/e;->lW:F

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 2

    .line 491
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mState:I

    if-eqz v0, :cond_0

    .line 493
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDetachedFromWindow mOffset = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 495
    iput v0, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    .line 496
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    const/4 v0, 0x0

    .line 497
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/e;->setState(I)V

    .line 498
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/e;->invalidate()V

    :cond_0
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 220
    invoke-static {p1}, Landroid/support/v4/view/MotionEventCompat;->getActionMasked(Landroid/view/MotionEvent;)I

    move-result v0

    .line 222
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onInterceptTouchEvent action = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    const/4 v1, 0x6

    if-eq v0, v1, :cond_e

    const/4 v1, 0x2

    const/4 v2, 0x3

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_9

    .line 241
    :pswitch_0
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    if-ne v0, v3, :cond_0

    goto/16 :goto_9

    .line 244
    :cond_0
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-gez v0, :cond_1

    goto/16 :goto_9

    .line 248
    :cond_1
    iget v3, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    if-ne v3, v6, :cond_2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    .line 249
    :goto_0
    iget v3, p0, Lcom/aleaf/eleastictyview/e;->lT:F

    sub-float v3, v0, v3

    .line 250
    iput v0, p0, Lcom/aleaf/eleastictyview/e;->lT:F

    .line 251
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->el()Z

    move-result v0

    if-nez v0, :cond_f

    .line 252
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->er()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->et()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    goto :goto_2

    :cond_4
    :goto_1
    const/4 v0, 0x1

    .line 253
    :goto_2
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->es()Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->eu()Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_3

    :cond_5
    const/4 v7, 0x0

    goto :goto_4

    :cond_6
    :goto_3
    const/4 v7, 0x1

    .line 256
    :goto_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onInterceptTouchEvent canScrollUpOrLeft = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ", canScrollDownOrRight = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ", posDiff = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v9, ", mLastMotionPos = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/aleaf/eleastictyview/e;->lT:F

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v9, ", , scrollY="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    .line 261
    invoke-virtual {v9}, Landroid/view/View;->getScrollY()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 256
    invoke-virtual {p0, v8}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    if-eqz v0, :cond_7

    if-eqz v7, :cond_7

    goto/16 :goto_9

    .line 268
    :cond_7
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v8

    iget v9, p0, Lcom/aleaf/eleastictyview/e;->mTouchSlop:I

    int-to-float v9, v9

    cmpl-float v8, v8, v9

    if-gez v8, :cond_8

    .line 269
    invoke-virtual {p0, v0, v7, v3}, Lcom/aleaf/eleastictyview/e;->a(ZZF)Z

    move-result v8

    if-eqz v8, :cond_f

    :cond_8
    if-nez v0, :cond_9

    cmpl-float v0, v3, v4

    if-lez v0, :cond_9

    .line 272
    invoke-virtual {p0, v6}, Lcom/aleaf/eleastictyview/e;->setState(I)V

    :goto_5
    const/4 v5, 0x1

    goto :goto_6

    :cond_9
    if-nez v7, :cond_a

    cmpg-float v0, v3, v4

    if-gez v0, :cond_a

    .line 275
    invoke-virtual {p0, v1}, Lcom/aleaf/eleastictyview/e;->setState(I)V

    goto :goto_5

    :cond_a
    :goto_6
    if-eqz v5, :cond_f

    .line 280
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    .line 281
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->setAction(I)V

    .line 282
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->md:Lcom/aleaf/eleastictyview/d;

    invoke-interface {v0, p1}, Lcom/aleaf/eleastictyview/d;->b(Landroid/view/MotionEvent;)Z

    .line 283
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 284
    iget-object p1, p0, Lcom/aleaf/eleastictyview/e;->md:Lcom/aleaf/eleastictyview/d;

    invoke-interface {p1}, Lcom/aleaf/eleastictyview/d;->ek()V

    .line 286
    iget-object p1, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_f

    .line 288
    invoke-interface {p1, v6}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_9

    .line 301
    :pswitch_1
    iput v3, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    goto :goto_9

    .line 226
    :pswitch_2
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    if-ne v0, v6, :cond_b

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    goto :goto_7

    :cond_b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    :goto_7
    iput v0, p0, Lcom/aleaf/eleastictyview/e;->lT:F

    .line 227
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    .line 230
    iget p1, p0, Lcom/aleaf/eleastictyview/e;->mState:I

    if-ne p1, v2, :cond_f

    .line 231
    iget p1, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    cmpl-float p1, p1, v4

    if-eqz p1, :cond_d

    .line 232
    iget-object p1, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->clearAnimation()V

    .line 233
    iget p1, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    cmpl-float p1, p1, v4

    if-lez p1, :cond_c

    const/4 v1, 0x1

    :cond_c
    invoke-virtual {p0, v1}, Lcom/aleaf/eleastictyview/e;->setState(I)V

    goto :goto_8

    .line 235
    :cond_d
    invoke-virtual {p0, v5}, Lcom/aleaf/eleastictyview/e;->setState(I)V

    .line 237
    :goto_8
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/e;->invalidate()V

    goto :goto_9

    .line 296
    :cond_e
    invoke-direct {p0, p1}, Lcom/aleaf/eleastictyview/e;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    .line 306
    :cond_f
    :goto_9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onInterceptTouchEvent isDragged = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->el()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    .line 308
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->el()Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 324
    invoke-static {p1}, Landroid/support/v4/view/MotionEventCompat;->getActionMasked(Landroid/view/MotionEvent;)I

    move-result v0

    .line 326
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onTouchEvent action = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    const/4 v1, 0x3

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_c

    .line 413
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/aleaf/eleastictyview/e;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    .line 414
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-eq v0, v2, :cond_15

    .line 416
    iget v1, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    if-ne v1, v5, :cond_0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    :goto_0
    iput p1, p0, Lcom/aleaf/eleastictyview/e;->lT:F

    goto/16 :goto_c

    .line 406
    :pswitch_2
    invoke-static {p1}, Landroid/support/v4/view/MotionEventCompat;->getActionIndex(Landroid/view/MotionEvent;)I

    move-result v0

    .line 407
    iget v1, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    if-ne v1, v5, :cond_1

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    :goto_1
    iput v1, p0, Lcom/aleaf/eleastictyview/e;->lT:F

    .line 408
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    goto/16 :goto_c

    .line 334
    :pswitch_3
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    if-ne v0, v2, :cond_2

    goto/16 :goto_c

    .line 337
    :cond_2
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-gez v0, :cond_3

    goto/16 :goto_c

    .line 341
    :cond_3
    iget v6, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    if-ne v6, v5, :cond_4

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    goto :goto_2

    :cond_4
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    .line 342
    :goto_2
    iget v6, p0, Lcom/aleaf/eleastictyview/e;->lT:F

    sub-float v6, v0, v6

    .line 343
    iput v0, p0, Lcom/aleaf/eleastictyview/e;->lT:F

    .line 344
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->el()Z

    move-result v0

    if-nez v0, :cond_d

    .line 345
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->er()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->et()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    goto :goto_4

    :cond_6
    :goto_3
    const/4 v0, 0x1

    .line 346
    :goto_4
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->es()Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->eu()Z

    move-result v7

    if-eqz v7, :cond_7

    goto :goto_5

    :cond_7
    const/4 v7, 0x0

    goto :goto_6

    :cond_8
    :goto_5
    const/4 v7, 0x1

    .line 349
    :goto_6
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onTouchEvent canScrollUpOrLeft = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ", canScrollDownOrRight = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ", posDiff = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v9, ", mLastMotionPos = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/aleaf/eleastictyview/e;->lT:F

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    if-eqz v0, :cond_9

    if-eqz v7, :cond_9

    goto/16 :goto_c

    .line 359
    :cond_9
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v8

    iget v9, p0, Lcom/aleaf/eleastictyview/e;->mTouchSlop:I

    int-to-float v9, v9

    cmpl-float v8, v8, v9

    if-gez v8, :cond_a

    .line 360
    invoke-virtual {p0, v0, v7, v6}, Lcom/aleaf/eleastictyview/e;->a(ZZF)Z

    move-result v8

    if-eqz v8, :cond_d

    :cond_a
    if-nez v0, :cond_b

    cmpl-float v0, v6, v4

    if-lez v0, :cond_b

    .line 363
    invoke-virtual {p0, v5}, Lcom/aleaf/eleastictyview/e;->setState(I)V

    :goto_7
    const/4 v0, 0x1

    goto :goto_8

    :cond_b
    if-nez v7, :cond_c

    cmpg-float v0, v6, v4

    if-gez v0, :cond_c

    const/4 v0, 0x2

    .line 366
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/e;->setState(I)V

    goto :goto_7

    :cond_c
    const/4 v0, 0x0

    :goto_8
    if-eqz v0, :cond_d

    .line 371
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    .line 372
    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->setAction(I)V

    .line 373
    iget-object v1, p0, Lcom/aleaf/eleastictyview/e;->md:Lcom/aleaf/eleastictyview/d;

    invoke-interface {v1, v0}, Lcom/aleaf/eleastictyview/d;->b(Landroid/view/MotionEvent;)Z

    .line 374
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 375
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->md:Lcom/aleaf/eleastictyview/d;

    invoke-interface {v0}, Lcom/aleaf/eleastictyview/d;->ek()V

    .line 377
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 379
    invoke-interface {v0, v5}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 384
    :cond_d
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->el()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 385
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    add-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/aleaf/eleastictyview/e;->lU:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_f

    .line 386
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->lU:I

    iget v1, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    cmpg-float v1, v1, v4

    if-gez v1, :cond_e

    goto :goto_9

    :cond_e
    const/4 v2, 0x1

    :goto_9
    mul-int v0, v0, v2

    int-to-float v0, v0

    iput v0, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    goto :goto_a

    .line 388
    :cond_f
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    add-float/2addr v0, v6

    iput v0, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    .line 392
    :goto_a
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->em()Z

    move-result v0

    if-eqz v0, :cond_10

    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    cmpg-float v0, v0, v4

    if-lez v0, :cond_11

    :cond_10
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->en()Z

    move-result v0

    if-eqz v0, :cond_12

    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    cmpl-float v0, v0, v4

    if-ltz v0, :cond_12

    .line 393
    :cond_11
    invoke-virtual {p0, v3}, Lcom/aleaf/eleastictyview/e;->setState(I)V

    .line 394
    iput v4, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    .line 396
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    .line 397
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->setAction(I)V

    .line 398
    iget-object v0, p0, Lcom/aleaf/eleastictyview/e;->md:Lcom/aleaf/eleastictyview/d;

    invoke-interface {v0, p1}, Lcom/aleaf/eleastictyview/d;->b(Landroid/view/MotionEvent;)Z

    .line 399
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 401
    :cond_12
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/e;->invalidate()V

    goto :goto_c

    .line 422
    :pswitch_4
    iget p1, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    cmpl-float p1, p1, v4

    if-eqz p1, :cond_13

    .line 424
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "release mOffset="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    .line 427
    iget p1, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    iput p1, p0, Lcom/aleaf/eleastictyview/e;->mFrom:F

    .line 428
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/e;->ew()V

    .line 429
    invoke-virtual {p0, v1}, Lcom/aleaf/eleastictyview/e;->setState(I)V

    .line 431
    :cond_13
    iput v2, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    goto :goto_c

    .line 330
    :pswitch_5
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    if-ne v0, v5, :cond_14

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    goto :goto_b

    :cond_14
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    :goto_b
    iput v0, p0, Lcom/aleaf/eleastictyview/e;->lT:F

    .line 331
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/aleaf/eleastictyview/e;->mActivePointerId:I

    .line 435
    :cond_15
    :goto_c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onTouchEvent isDragged = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->el()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", mOffset = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mOffset:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/e;->H(Ljava/lang/String;)V

    .line 437
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/e;->el()Z

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public setOrientation(I)V
    .locals 0

    .line 134
    iput p1, p0, Lcom/aleaf/eleastictyview/e;->mOrientation:I

    return-void
.end method

.method protected setState(I)V
    .locals 1

    .line 181
    iget v0, p0, Lcom/aleaf/eleastictyview/e;->mState:I

    if-eq v0, p1, :cond_0

    .line 182
    iput p1, p0, Lcom/aleaf/eleastictyview/e;->mState:I

    :cond_0
    return-void
.end method

.method public u(Z)V
    .locals 0

    .line 151
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/e;->lX:Z

    return-void
.end method

.method public v(Z)V
    .locals 0

    .line 159
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/e;->lY:Z

    return-void
.end method

.method public w(I)V
    .locals 0

    .line 167
    iput p1, p0, Lcom/aleaf/eleastictyview/e;->lR:I

    return-void
.end method

.method public x(I)V
    .locals 0

    .line 175
    iput p1, p0, Lcom/aleaf/eleastictyview/e;->lS:I

    return-void
.end method
