.class public Lcom/mimikko/mimikkoui/launcher3/views/b;
.super Ljava/lang/Object;
.source "ViewDragHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/views/b$a;
    }
.end annotation


# static fields
.field private static final BASE_SETTLE_DURATION:I = 0x100

.field public static final DIRECTION_ALL:I = 0x3

.field public static final DIRECTION_HORIZONTAL:I = 0x1

.field public static final DIRECTION_VERTICAL:I = 0x2

.field public static final EDGE_ALL:I = 0xf

.field public static final EDGE_BOTTOM:I = 0x8

.field public static final EDGE_LEFT:I = 0x1

.field public static final EDGE_RIGHT:I = 0x2

.field private static final EDGE_SIZE:I = 0x14

.field public static final EDGE_TOP:I = 0x4

.field public static final INVALID_POINTER:I = -0x1

.field private static final MAX_SETTLE_DURATION:I = 0x258

.field public static final STATE_DRAGGING:I = 0x1

.field public static final STATE_IDLE:I = 0x0

.field public static final STATE_SETTLING:I = 0x2

.field private static final TAG:Ljava/lang/String; = "ViewDragHelper"


# instance fields
.field private GZ:F

.field private final cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

.field private mActivePointerId:I

.field private mCapturedView:Landroid/view/View;

.field private mDragState:I

.field private mEdgeDragsInProgress:[I

.field private mEdgeDragsLocked:[I

.field private mEdgeSize:I

.field private mInitialEdgesTouched:[I

.field private mInitialMotionX:[F

.field private mInitialMotionY:[F

.field private mLastMotionX:[F

.field private mLastMotionY:[F

.field private mMaxVelocity:F

.field private mMinVelocity:F

.field private final mParentView:Landroid/view/ViewGroup;

.field private mPointersDown:I

.field private mReleaseInProgress:Z

.field private mScroller:Landroid/widget/OverScroller;

.field private final mSetIdleRunnable:Ljava/lang/Runnable;

.field private mTouchSlop:I

.field private mTrackingEdges:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private final sInterpolator:Landroid/view/animation/Interpolator;


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/launcher3/views/b$a;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/mimikko/mimikkoui/launcher3/views/b$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 117
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    const/4 v0, 0x0

    .line 143
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->GZ:F

    .line 332
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/views/b$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/views/b$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/views/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->sInterpolator:Landroid/view/animation/Interpolator;

    .line 344
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/views/b$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/views/b$2;-><init>(Lcom/mimikko/mimikkoui/launcher3/views/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mSetIdleRunnable:Ljava/lang/Runnable;

    if-eqz p2, :cond_1

    if-eqz p3, :cond_0

    .line 395
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    .line 396
    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    .line 398
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    .line 399
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float p3, p3, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p3, v0

    float-to-int p3, p3

    .line 400
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeSize:I

    .line 402
    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p3

    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    .line 403
    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result p3

    int-to-float p3, p3

    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMaxVelocity:F

    .line 404
    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMinVelocity:F

    .line 405
    new-instance p2, Landroid/widget/OverScroller;

    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->sInterpolator:Landroid/view/animation/Interpolator;

    invoke-direct {p2, p1, p3}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    return-void

    .line 392
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Callback may not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 389
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parent view may not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static a(Landroid/view/ViewGroup;FLcom/mimikko/mimikkoui/launcher3/views/b$a;)Lcom/mimikko/mimikkoui/launcher3/views/b;
    .locals 1
    .param p0    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/launcher3/views/b$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 373
    invoke-static {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->a(Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/launcher3/views/b$a;)Lcom/mimikko/mimikkoui/launcher3/views/b;

    move-result-object p0

    .line 374
    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    int-to-float p2, p2

    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr v0, p1

    mul-float p2, p2, v0

    float-to-int p1, p2

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    return-object p0
.end method

.method public static a(Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/launcher3/views/b$a;)Lcom/mimikko/mimikkoui/launcher3/views/b;
    .locals 2
    .param p0    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/launcher3/views/b$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 359
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/launcher3/views/b$a;)V

    return-object v0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/views/b;)F
    .locals 0

    .line 40
    iget p0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->GZ:F

    return p0
.end method

.method private checkNewEdgeDrag(FFII)Z
    .locals 2

    .line 1282
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 1283
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    .line 1285
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    aget v0, v0, p3

    and-int/2addr v0, p4

    const/4 v1, 0x0

    if-ne v0, p4, :cond_3

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTrackingEdges:I

    and-int/2addr v0, p4

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsLocked:[I

    aget v0, v0, p3

    and-int/2addr v0, p4

    if-eq v0, p4, :cond_3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsInProgress:[I

    aget v0, v0, p3

    and-int/2addr v0, p4

    if-eq v0, p4, :cond_3

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    int-to-float v0, v0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float p2, p2, v0

    cmpg-float p2, p1, p2

    if-gez p2, :cond_1

    .line 1291
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {p2, p4}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onEdgeLock(I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1292
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsLocked:[I

    aget p2, p1, p3

    or-int/2addr p2, p4

    aput p2, p1, p3

    return v1

    .line 1295
    :cond_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsInProgress:[I

    aget p2, p2, p3

    and-int/2addr p2, p4

    if-nez p2, :cond_2

    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    :cond_3
    :goto_0
    return v1
.end method

.method private checkTouchSlop(Landroid/view/View;FF)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1312
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->getViewHorizontalDragRange(Landroid/view/View;)I

    move-result v1

    const/4 v2, 0x1

    if-lez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 1313
    :goto_0
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {v3, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->getViewVerticalDragRange(Landroid/view/View;)I

    move-result p1

    if-lez p1, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-eqz v1, :cond_4

    if-eqz p1, :cond_4

    mul-float p2, p2, p2

    mul-float p3, p3, p3

    add-float/2addr p2, p3

    .line 1316
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    iget p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    mul-int p1, p1, p3

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-lez p1, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0

    :cond_4
    if-eqz v1, :cond_6

    .line 1318
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_5

    const/4 v0, 0x1

    :cond_5
    return v0

    :cond_6
    if-eqz p1, :cond_8

    .line 1320
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_7

    const/4 v0, 0x1

    :cond_7
    return v0

    :cond_8
    return v0
.end method

.method private clampMag(FFF)F
    .locals 2

    .line 693
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float p2, v0, p2

    if-gez p2, :cond_0

    return v1

    :cond_0
    cmpl-float p2, v0, p3

    if-lez p2, :cond_2

    cmpl-float p1, p1, v1

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    neg-float p3, p3

    :goto_0
    return p3

    :cond_2
    return p1
.end method

.method private clampMag(III)I
    .locals 1

    .line 676
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-ge v0, p2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    if-le v0, p3, :cond_2

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    neg-int p3, p3

    :goto_0
    return p3

    :cond_2
    return p1
.end method

.method private clearMotionHistory()V
    .locals 2

    .line 796
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    if-nez v0, :cond_0

    return-void

    .line 799
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 800
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionY:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 801
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionX:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 802
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionY:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 803
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 804
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsInProgress:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 805
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsLocked:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 806
    iput v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mPointersDown:I

    return-void
.end method

.method private clearMotionHistory(I)V
    .locals 2

    .line 810
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->isPointerDown(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 813
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    const/4 v1, 0x0

    aput v1, v0, p1

    .line 814
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionY:[F

    aput v1, v0, p1

    .line 815
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionX:[F

    aput v1, v0, p1

    .line 816
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionY:[F

    aput v1, v0, p1

    .line 817
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    const/4 v1, 0x0

    aput v1, v0, p1

    .line 818
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsInProgress:[I

    aput v1, v0, p1

    .line 819
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsLocked:[I

    aput v1, v0, p1

    .line 820
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mPointersDown:I

    const/4 v1, 0x1

    shl-int p1, v1, p1

    xor-int/lit8 p1, p1, -0x1

    and-int/2addr p1, v0

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mPointersDown:I

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private computeAxisDuration(III)I
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 648
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    .line 649
    div-int/lit8 v1, v0, 0x2

    .line 650
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    int-to-float v0, v0

    div-float/2addr v2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    int-to-float v1, v1

    .line 652
    invoke-direct {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->distanceInfluenceForSnapDuration(F)F

    move-result v2

    mul-float v2, v2, v1

    add-float/2addr v1, v2

    .line 655
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    if-lez p2, :cond_1

    const/high16 p1, 0x447a0000    # 1000.0f

    int-to-float p2, p2

    div-float/2addr v1, p2

    .line 657
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    mul-float p2, p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-int/lit8 p1, p1, 0x4

    goto :goto_0

    .line 659
    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    int-to-float p1, p1

    int-to-float p2, p3

    div-float/2addr p1, p2

    add-float/2addr p1, v0

    const/high16 p2, 0x43800000    # 256.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    :goto_0
    const/16 p2, 0x258

    .line 662
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private computeSettleDuration(Landroid/view/View;IIII)I
    .locals 6

    .line 623
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMinVelocity:F

    float-to-int v0, v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMaxVelocity:F

    float-to-int v1, v1

    invoke-direct {p0, p4, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->clampMag(III)I

    move-result p4

    .line 624
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMinVelocity:F

    float-to-int v0, v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMaxVelocity:F

    float-to-int v1, v1

    invoke-direct {p0, p5, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->clampMag(III)I

    move-result p5

    .line 625
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 626
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 627
    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 628
    invoke-static {p5}, Ljava/lang/Math;->abs(I)I

    move-result v3

    add-int v4, v2, v3

    add-int v5, v0, v1

    if-eqz p4, :cond_0

    int-to-float v0, v2

    int-to-float v2, v4

    :goto_0
    div-float/2addr v0, v2

    goto :goto_1

    :cond_0
    int-to-float v0, v0

    int-to-float v2, v5

    goto :goto_0

    :goto_1
    if-eqz p5, :cond_1

    int-to-float v1, v3

    int-to-float v2, v4

    :goto_2
    div-float/2addr v1, v2

    goto :goto_3

    :cond_1
    int-to-float v1, v1

    int-to-float v2, v5

    goto :goto_2

    .line 637
    :goto_3
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {v2, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->getViewHorizontalDragRange(Landroid/view/View;)I

    move-result v2

    invoke-direct {p0, p2, p4, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->computeAxisDuration(III)I

    move-result p2

    .line 638
    iget-object p4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {p4, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->getViewVerticalDragRange(Landroid/view/View;)I

    move-result p1

    invoke-direct {p0, p3, p5, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->computeAxisDuration(III)I

    move-result p1

    int-to-float p2, p2

    mul-float p2, p2, v0

    int-to-float p1, p1

    mul-float p1, p1, v1

    add-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method

.method private dispatchViewReleased(FF)V
    .locals 3

    const/4 v0, 0x1

    .line 785
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mReleaseInProgress:Z

    .line 786
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v1, v2, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onViewReleased(Landroid/view/View;FF)V

    const/4 p1, 0x0

    .line 787
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mReleaseInProgress:Z

    .line 789
    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-ne p2, v0, :cond_0

    .line 791
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setDragState(I)V

    :cond_0
    return-void
.end method

.method private distanceInfluenceForSnapDuration(F)F
    .locals 2

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr p1, v0

    const v0, 0x3ef1463b

    mul-float p1, p1, v0

    float-to-double v0, p1

    .line 702
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method private dragTo(IIII)V
    .locals 10

    .line 1432
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    .line 1433
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    if-eqz p3, :cond_0

    .line 1435
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v2, v3, p1, p3}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->clampViewPositionHorizontal(Landroid/view/View;II)I

    move-result p1

    .line 1436
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    sub-int v3, p1, v0

    invoke-static {v2, v3}, Landroid/support/v4/view/ViewCompat;->offsetLeftAndRight(Landroid/view/View;I)V

    :cond_0
    move v6, p1

    if-eqz p4, :cond_1

    .line 1439
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {p1, v2, p2, p4}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->clampViewPositionVertical(Landroid/view/View;II)I

    move-result p2

    .line 1440
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    sub-int v2, p2, v1

    invoke-static {p1, v2}, Landroid/support/v4/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V

    :cond_1
    move v7, p2

    if-nez p3, :cond_2

    if-eqz p4, :cond_3

    :cond_2
    sub-int v8, v6, v0

    sub-int v9, v7, v1

    .line 1446
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual/range {v4 .. v9}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onViewPositionChanged(Landroid/view/View;IIII)V

    :cond_3
    return-void
.end method

.method private ensureMotionHistorySizeForId(I)V
    .locals 9

    .line 824
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    array-length v0, v0

    if-gt v0, p1, :cond_2

    :cond_0
    add-int/lit8 p1, p1, 0x1

    .line 825
    new-array v0, p1, [F

    .line 826
    new-array v1, p1, [F

    .line 827
    new-array v2, p1, [F

    .line 828
    new-array v3, p1, [F

    .line 829
    new-array v4, p1, [I

    .line 830
    new-array v5, p1, [I

    .line 831
    new-array p1, p1, [I

    .line 833
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    if-eqz v6, :cond_1

    .line 834
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    iget-object v7, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    array-length v7, v7

    const/4 v8, 0x0

    invoke-static {v6, v8, v0, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 835
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionY:[F

    iget-object v7, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionY:[F

    array-length v7, v7

    invoke-static {v6, v8, v1, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 836
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionX:[F

    iget-object v7, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionX:[F

    array-length v7, v7

    invoke-static {v6, v8, v2, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 837
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionY:[F

    iget-object v7, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionY:[F

    array-length v7, v7

    invoke-static {v6, v8, v3, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 838
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    iget-object v7, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    array-length v7, v7

    invoke-static {v6, v8, v4, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 839
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsInProgress:[I

    iget-object v7, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsInProgress:[I

    array-length v7, v7

    invoke-static {v6, v8, v5, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 840
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsLocked:[I

    iget-object v7, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsLocked:[I

    array-length v7, v7

    invoke-static {v6, v8, p1, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 843
    :cond_1
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    .line 844
    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionY:[F

    .line 845
    iput-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionX:[F

    .line 846
    iput-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionY:[F

    .line 847
    iput-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    .line 848
    iput-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsInProgress:[I

    .line 849
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsLocked:[I

    :cond_2
    return-void
.end method

.method private forceSettleCapturedViewAt(IIII)Z
    .locals 10

    .line 603
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    .line 604
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr p1, v2

    sub-int/2addr p2, v3

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    .line 610
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->abortAnimation()V

    const/4 p1, 0x0

    .line 611
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setDragState(I)V

    return p1

    .line 615
    :cond_0
    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    move-object v4, p0

    move v6, p1

    move v7, p2

    move v8, p3

    move v9, p4

    invoke-direct/range {v4 .. v9}, Lcom/mimikko/mimikkoui/launcher3/views/b;->computeSettleDuration(Landroid/view/View;IIII)I

    move-result v6

    .line 616
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    move v4, p1

    move v5, p2

    invoke-virtual/range {v1 .. v6}, Landroid/widget/OverScroller;->startScroll(IIIII)V

    const/4 p1, 0x2

    .line 618
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setDragState(I)V

    const/4 p1, 0x1

    return p1
.end method

.method private getEdgesTouched(II)I
    .locals 3

    .line 1507
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLeft()I

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeSize:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1508
    :goto_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getTop()I

    move-result v1

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeSize:I

    add-int/2addr v1, v2

    if-ge p2, v1, :cond_1

    or-int/lit8 v0, v0, 0x4

    .line 1509
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getRight()I

    move-result v1

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeSize:I

    sub-int/2addr v1, v2

    if-le p1, v1, :cond_2

    or-int/lit8 v0, v0, 0x2

    .line 1510
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getBottom()I

    move-result p1

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeSize:I

    sub-int/2addr p1, v1

    if-le p2, p1, :cond_3

    or-int/lit8 v0, v0, 0x8

    :cond_3
    return v0
.end method

.method private isValidPointerForActionMove(I)Z
    .locals 3

    .line 1516
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->isPointerDown(I)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "ViewDragHelper"

    .line 1517
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ignoring pointerId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " because ACTION_DOWN was not received for this pointer before ACTION_MOVE. It likely happened because  ViewDragHelper did not receive all the events in the event stream."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private releaseViewForPointerUp()V
    .locals 4

    .line 1419
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMaxVelocity:F

    const/16 v2, 0x3e8

    invoke-virtual {v0, v2, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 1420
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    .line 1421
    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMinVelocity:F

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMaxVelocity:F

    .line 1420
    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->clampMag(FFF)F

    move-result v0

    .line 1423
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    .line 1424
    invoke-virtual {v1, v2}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v1

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMinVelocity:F

    iget v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMaxVelocity:F

    .line 1423
    invoke-direct {p0, v1, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/views/b;->clampMag(FFF)F

    move-result v1

    .line 1426
    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->dispatchViewReleased(FF)V

    return-void
.end method

.method private reportNewEdgeDrags(FFI)V
    .locals 2

    const/4 v0, 0x1

    .line 1262
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->checkNewEdgeDrag(FFII)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    .line 1265
    invoke-direct {p0, p2, p1, p3, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->checkNewEdgeDrag(FFII)Z

    move-result v1

    if-eqz v1, :cond_1

    or-int/lit8 v0, v0, 0x4

    :cond_1
    const/4 v1, 0x2

    .line 1268
    invoke-direct {p0, p1, p2, p3, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->checkNewEdgeDrag(FFII)Z

    move-result v1

    if-eqz v1, :cond_2

    or-int/lit8 v0, v0, 0x2

    :cond_2
    const/16 v1, 0x8

    .line 1271
    invoke-direct {p0, p2, p1, p3, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->checkNewEdgeDrag(FFII)Z

    move-result p1

    if-eqz p1, :cond_3

    or-int/lit8 v0, v0, 0x8

    :cond_3
    if-eqz v0, :cond_4

    .line 1276
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeDragsInProgress:[I

    aget p2, p1, p3

    or-int/2addr p2, v0

    aput p2, p1, p3

    .line 1277
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {p1, v0, p3}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onEdgeDragStarted(II)V

    :cond_4
    return-void
.end method

.method private saveInitialMotion(FFI)V
    .locals 2

    .line 854
    invoke-direct {p0, p3}, Lcom/mimikko/mimikkoui/launcher3/views/b;->ensureMotionHistorySizeForId(I)V

    .line 855
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionX:[F

    aput p1, v1, p3

    aput p1, v0, p3

    .line 856
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionY:[F

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionY:[F

    aput p2, v1, p3

    aput p2, v0, p3

    .line 857
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    float-to-int p1, p1

    float-to-int p2, p2

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->getEdgesTouched(II)I

    move-result p1

    aput p1, v0, p3

    .line 858
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mPointersDown:I

    const/4 p2, 0x1

    shl-int/2addr p2, p3

    or-int/2addr p1, p2

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mPointersDown:I

    return-void
.end method

.method private saveLastMotion(Landroid/view/MotionEvent;)V
    .locals 6

    .line 862
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 864
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    .line 866
    invoke-direct {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->isValidPointerForActionMove(I)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    .line 869
    :cond_0
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    .line 870
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    .line 871
    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionX:[F

    aput v3, v5, v2

    .line 872
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionY:[F

    aput v4, v3, v2

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public abort()V
    .locals 9

    .line 531
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->cancel()V

    .line 532
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 533
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrX()I

    move-result v0

    .line 534
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v1}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v1

    .line 535
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v2}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 536
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v2}, Landroid/widget/OverScroller;->getCurrX()I

    move-result v5

    .line 537
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v2}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v6

    .line 538
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    sub-int v7, v5, v0

    sub-int v8, v6, v1

    invoke-virtual/range {v3 .. v8}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onViewPositionChanged(Landroid/view/View;IIII)V

    :cond_0
    const/4 v0, 0x0

    .line 540
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setDragState(I)V

    return-void
.end method

.method protected canScroll(Landroid/view/View;ZIIII)Z
    .locals 13
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    move-object v0, p1

    .line 939
    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 940
    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    .line 941
    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v3

    .line 942
    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v4

    .line 943
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    sub-int/2addr v5, v2

    :goto_0
    if-ltz v5, :cond_1

    .line 948
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    add-int v6, p5, v3

    .line 949
    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v8

    if-lt v6, v8, :cond_0

    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v8

    if-ge v6, v8, :cond_0

    add-int v8, p6, v4

    .line 950
    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v9

    if-lt v8, v9, :cond_0

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v9

    if-ge v8, v9, :cond_0

    const/4 v9, 0x1

    .line 951
    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v10

    sub-int v11, v6, v10

    .line 952
    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v6

    sub-int v12, v8, v6

    move-object v6, p0

    move v8, v9

    move/from16 v9, p3

    move/from16 v10, p4

    .line 951
    invoke-virtual/range {v6 .. v12}, Lcom/mimikko/mimikkoui/launcher3/views/b;->canScroll(Landroid/view/View;ZIIII)Z

    move-result v6

    if-eqz v6, :cond_0

    return v2

    :cond_0
    add-int/lit8 v5, v5, -0x1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    move/from16 v1, p3

    neg-int v1, v1

    .line 958
    invoke-virtual {p1, v1}, Landroid/view/View;->canScrollHorizontally(I)Z

    move-result v1

    if-nez v1, :cond_3

    move/from16 v1, p4

    neg-int v1, v1

    invoke-virtual {p1, v1}, Landroid/view/View;->canScrollVertically(I)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :cond_3
    :goto_1
    return v2
.end method

.method public cancel()V
    .locals 1

    const/4 v0, -0x1

    .line 517
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    .line 518
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->clearMotionHistory()V

    .line 520
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 521
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 522
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method public captureChildView(Landroid/view/View;I)V
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 478
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    if-ne v0, v1, :cond_0

    .line 483
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    .line 484
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    .line 485
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onViewCaptured(Landroid/view/View;I)V

    const/4 p1, 0x1

    .line 486
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setDragState(I)V

    return-void

    .line 479
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "captureChildView: parameter must be a descendant of the ViewDragHelper\'s tracked parent view ("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public checkTouchSlop(I)Z
    .locals 4

    .line 1340
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 1342
    invoke-virtual {p0, p1, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->checkTouchSlop(II)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public checkTouchSlop(II)Z
    .locals 6

    .line 1365
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->isPointerDown(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    and-int/lit8 v0, p1, 0x1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const/4 v3, 0x2

    and-int/2addr p1, v3

    if-ne p1, v3, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 1372
    :goto_1
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionX:[F

    aget v3, v3, p2

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    aget v4, v4, p2

    sub-float/2addr v3, v4

    .line 1373
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionY:[F

    aget v4, v4, p2

    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionY:[F

    aget p2, v5, p2

    sub-float/2addr v4, p2

    if-eqz v0, :cond_4

    if-eqz p1, :cond_4

    mul-float v3, v3, v3

    mul-float v4, v4, v4

    add-float/2addr v3, v4

    .line 1376
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    mul-int p1, p1, p2

    int-to-float p1, p1

    cmpl-float p1, v3, p1

    if-lez p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1

    :cond_4
    if-eqz v0, :cond_6

    .line 1378
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_5

    const/4 v1, 0x1

    :cond_5
    return v1

    :cond_6
    if-eqz p1, :cond_8

    .line 1380
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_7

    const/4 v1, 0x1

    :cond_7
    return v1

    :cond_8
    return v1
.end method

.method public continueSettling(Z)Z
    .locals 11

    .line 741
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_6

    .line 742
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    .line 743
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v3}, Landroid/widget/OverScroller;->getCurrX()I

    move-result v3

    .line 744
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v4}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v10

    .line 745
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    sub-int v8, v3, v4

    .line 746
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v4

    sub-int v9, v10, v4

    if-eqz v8, :cond_0

    .line 749
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-static {v4, v8}, Landroid/support/v4/view/ViewCompat;->offsetLeftAndRight(Landroid/view/View;I)V

    :cond_0
    if-eqz v9, :cond_1

    .line 752
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-static {v4, v9}, Landroid/support/v4/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V

    :cond_1
    if-nez v8, :cond_2

    if-eqz v9, :cond_3

    .line 756
    :cond_2
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    move v6, v3

    move v7, v10

    invoke-virtual/range {v4 .. v9}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onViewPositionChanged(Landroid/view/View;IIII)V

    :cond_3
    if-eqz v0, :cond_4

    .line 759
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v4}, Landroid/widget/OverScroller;->getFinalX()I

    move-result v4

    if-ne v3, v4, :cond_4

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v3}, Landroid/widget/OverScroller;->getFinalY()I

    move-result v3

    if-ne v10, v3, :cond_4

    .line 762
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    const/4 v0, 0x0

    :cond_4
    if-nez v0, :cond_6

    if-eqz p1, :cond_5

    .line 768
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mSetIdleRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 770
    :cond_5
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setDragState(I)V

    .line 775
    :cond_6
    :goto_0
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-ne p1, v1, :cond_7

    const/4 v2, 0x1

    :cond_7
    return v2
.end method

.method public findTopChildUnder(II)Landroid/view/View;
    .locals 3
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1493
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 1495
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->getOrderedChildIndex(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1496
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    if-lt p1, v2, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v2

    if-ge p1, v2, :cond_0

    .line 1497
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v2

    if-lt p2, v2, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v2

    if-ge p2, v2, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public flingCapturedView(IIII)V
    .locals 10

    .line 716
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mReleaseInProgress:Z

    if-eqz v0, :cond_0

    .line 721
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mScroller:Landroid/widget/OverScroller;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    .line 722
    invoke-virtual {v0, v4}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v0

    float-to-int v4, v0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    iget v5, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    .line 723
    invoke-virtual {v0, v5}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v0

    float-to-int v5, v0

    move v6, p1

    move v7, p3

    move v8, p2

    move v9, p4

    .line 721
    invoke-virtual/range {v1 .. v9}, Landroid/widget/OverScroller;->fling(IIIIIIII)V

    const/4 p1, 0x2

    .line 726
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setDragState(I)V

    return-void

    .line 717
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot flingCapturedView outside of a call to Callback#onViewReleased"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getActivePointerId()I
    .locals 1

    .line 502
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    return v0
.end method

.method public getCapturedView()Landroid/view/View;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 494
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    return-object v0
.end method

.method public getEdgeSize()I
    .locals 1

    .line 466
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mEdgeSize:I

    return v0
.end method

.method public getMinVelocity()F
    .locals 1

    .line 430
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMinVelocity:F

    return v0
.end method

.method public getTouchSlop()I
    .locals 1

    .line 509
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTouchSlop:I

    return v0
.end method

.method public getViewDragState()I
    .locals 1

    .line 439
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    return v0
.end method

.method public isCapturedViewUnder(II)Z
    .locals 1

    .line 1461
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {p0, v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->isViewUnder(Landroid/view/View;II)Z

    move-result p1

    return p1
.end method

.method public isEdgeTouched(I)Z
    .locals 4

    .line 1395
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 1397
    invoke-virtual {p0, p1, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->isEdgeTouched(II)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public isEdgeTouched(II)Z
    .locals 1

    .line 1415
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->isPointerDown(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    aget p2, v0, p2

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isPointerDown(I)Z
    .locals 2

    .line 890
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mPointersDown:I

    const/4 v1, 0x1

    shl-int p1, v1, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isViewUnder(Landroid/view/View;II)Z
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1477
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v1

    if-lt p2, v1, :cond_1

    .line 1478
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v1

    if-ge p2, v1, :cond_1

    .line 1479
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p2

    if-lt p3, p2, :cond_1

    .line 1480
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    if-ge p3, p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public processTouchEvent(Landroid/view/MotionEvent;)V
    .locals 9
    .param p1    # Landroid/view/MotionEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 1103
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 1104
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    if-nez v0, :cond_0

    .line 1109
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->cancel()V

    .line 1112
    :cond_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v2, :cond_1

    .line 1113
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    iput-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 1115
    :cond_1
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_6

    .line 1212
    :pswitch_1
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    .line 1213
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-ne v1, v3, :cond_5

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    if-ne v0, v1, :cond_5

    .line 1216
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    :goto_0
    const/4 v3, -0x1

    if-ge v2, v1, :cond_4

    .line 1218
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    .line 1219
    iget v5, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    if-ne v4, v5, :cond_2

    goto :goto_1

    .line 1224
    :cond_2
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    .line 1225
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    float-to-int v5, v5

    float-to-int v6, v6

    .line 1226
    invoke-virtual {p0, v5, v6}, Lcom/mimikko/mimikkoui/launcher3/views/b;->findTopChildUnder(II)Landroid/view/View;

    move-result-object v5

    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    if-ne v5, v6, :cond_3

    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    .line 1227
    invoke-virtual {p0, v5, v4}, Lcom/mimikko/mimikkoui/launcher3/views/b;->tryCaptureViewForDrag(Landroid/view/View;I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1228
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    goto :goto_2

    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const/4 p1, -0x1

    :goto_2
    if-ne p1, v3, :cond_5

    .line 1235
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->releaseViewForPointerUp()V

    .line 1238
    :cond_5
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->clearMotionHistory(I)V

    goto/16 :goto_6

    .line 1139
    :pswitch_2
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    .line 1140
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    .line 1141
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    .line 1143
    invoke-direct {p0, v2, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->saveInitialMotion(FFI)V

    .line 1146
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-nez v1, :cond_6

    float-to-int v1, v2

    float-to-int p1, p1

    .line 1149
    invoke-virtual {p0, v1, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->findTopChildUnder(II)Landroid/view/View;

    move-result-object p1

    .line 1150
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->tryCaptureViewForDrag(Landroid/view/View;I)Z

    .line 1152
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    aget p1, p1, v0

    .line 1153
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTrackingEdges:I

    and-int/2addr v1, p1

    if-eqz v1, :cond_f

    .line 1154
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTrackingEdges:I

    and-int/2addr p1, v2

    invoke-virtual {v1, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onEdgeTouched(II)V

    goto/16 :goto_6

    :cond_6
    float-to-int v1, v2

    float-to-int p1, p1

    .line 1156
    invoke-virtual {p0, v1, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->isCapturedViewUnder(II)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 1161
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->tryCaptureViewForDrag(Landroid/view/View;I)Z

    goto/16 :goto_6

    .line 1251
    :pswitch_3
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-ne p1, v3, :cond_7

    const/4 p1, 0x0

    .line 1252
    invoke-direct {p0, p1, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->dispatchViewReleased(FF)V

    .line 1254
    :cond_7
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->cancel()V

    goto/16 :goto_6

    .line 1167
    :pswitch_4
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-ne v0, v3, :cond_9

    .line 1169
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->isValidPointerForActionMove(I)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_6

    .line 1171
    :cond_8
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    .line 1172
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    .line 1173
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    .line 1174
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionX:[F

    iget v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    aget v2, v2, v3

    sub-float/2addr v1, v2

    float-to-int v1, v1

    .line 1175
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mLastMotionY:[F

    iget v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    aget v2, v2, v3

    sub-float/2addr v0, v2

    float-to-int v0, v0

    .line 1177
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    add-int/2addr v2, v1

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v3, v0

    invoke-direct {p0, v2, v3, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->dragTo(IIII)V

    .line 1179
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->saveLastMotion(Landroid/view/MotionEvent;)V

    goto/16 :goto_6

    .line 1182
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    :goto_3
    if-ge v2, v0, :cond_d

    .line 1184
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 1187
    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->isValidPointerForActionMove(I)Z

    move-result v4

    if-nez v4, :cond_a

    goto :goto_4

    .line 1189
    :cond_a
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    .line 1190
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    .line 1191
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    aget v6, v6, v1

    sub-float v6, v4, v6

    .line 1192
    iget-object v7, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionY:[F

    aget v7, v7, v1

    sub-float v7, v5, v7

    .line 1194
    invoke-direct {p0, v6, v7, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->reportNewEdgeDrags(FFI)V

    .line 1195
    iget v8, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-ne v8, v3, :cond_b

    goto :goto_5

    :cond_b
    float-to-int v4, v4

    float-to-int v5, v5

    .line 1200
    invoke-virtual {p0, v4, v5}, Lcom/mimikko/mimikkoui/launcher3/views/b;->findTopChildUnder(II)Landroid/view/View;

    move-result-object v4

    .line 1201
    invoke-direct {p0, v4, v6, v7}, Lcom/mimikko/mimikkoui/launcher3/views/b;->checkTouchSlop(Landroid/view/View;FF)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 1202
    invoke-virtual {p0, v4, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->tryCaptureViewForDrag(Landroid/view/View;I)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_5

    :cond_c
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1206
    :cond_d
    :goto_5
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->saveLastMotion(Landroid/view/MotionEvent;)V

    goto :goto_6

    .line 1243
    :pswitch_5
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-ne p1, v3, :cond_e

    .line 1244
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->releaseViewForPointerUp()V

    .line 1246
    :cond_e
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->cancel()V

    goto :goto_6

    .line 1119
    :pswitch_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 1120
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 1121
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    float-to-int v2, v0

    float-to-int v3, v1

    .line 1122
    invoke-virtual {p0, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/views/b;->findTopChildUnder(II)Landroid/view/View;

    move-result-object v2

    .line 1124
    invoke-direct {p0, v0, v1, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->saveInitialMotion(FFI)V

    .line 1129
    invoke-virtual {p0, v2, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->tryCaptureViewForDrag(Landroid/view/View;I)Z

    .line 1131
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    aget v0, v0, p1

    .line 1132
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTrackingEdges:I

    and-int/2addr v1, v0

    if-eqz v1, :cond_f

    .line 1133
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTrackingEdges:I

    and-int/2addr v0, v2

    invoke-virtual {v1, v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onEdgeTouched(II)V

    :cond_f
    :goto_6
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method setDragState(I)V
    .locals 2

    .line 894
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mParentView:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mSetIdleRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 895
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-eq v0, p1, :cond_0

    .line 896
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    .line 897
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onViewDragStateChanged(I)V

    .line 898
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 899
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    :cond_0
    return-void
.end method

.method public setEdgeTrackingEnabled(I)V
    .locals 0

    .line 455
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTrackingEdges:I

    return-void
.end method

.method public setMinVelocity(F)V
    .locals 0

    .line 419
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mMinVelocity:F

    return-void
.end method

.method public setTension(F)V
    .locals 0

    .line 409
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->GZ:F

    return-void
.end method

.method public settleCapturedViewAt(II)Z
    .locals 3

    .line 583
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mReleaseInProgress:Z

    if-eqz v0, :cond_0

    .line 588
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    .line 589
    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v0

    float-to-int v0, v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    .line 590
    invoke-virtual {v1, v2}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v1

    float-to-int v1, v1

    .line 588
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->forceSettleCapturedViewAt(IIII)Z

    move-result p1

    return p1

    .line 584
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot settleCapturedViewAt outside of a call to Callback#onViewReleased"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public shouldInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 16
    .param p1    # Landroid/view/MotionEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 969
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 970
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    if-nez v2, :cond_0

    .line 975
    invoke-virtual/range {p0 .. p0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->cancel()V

    .line 978
    :cond_0
    iget-object v4, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v4, :cond_1

    .line 979
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v4

    iput-object v4, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 981
    :cond_1
    iget-object v4, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v4, v1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    const/4 v4, 0x2

    const/4 v6, 0x1

    packed-switch v2, :pswitch_data_0

    :cond_2
    :goto_0
    :pswitch_0
    const/4 v5, 0x0

    goto/16 :goto_5

    .line 1081
    :pswitch_1
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 1082
    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->clearMotionHistory(I)V

    goto :goto_0

    .line 1005
    :pswitch_2
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    .line 1006
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    .line 1007
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    .line 1009
    invoke-direct {v0, v7, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->saveInitialMotion(FFI)V

    .line 1012
    iget v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-nez v3, :cond_3

    .line 1013
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    aget v1, v1, v2

    .line 1014
    iget v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTrackingEdges:I

    and-int/2addr v3, v1

    if-eqz v3, :cond_2

    .line 1015
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    iget v4, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTrackingEdges:I

    and-int/2addr v1, v4

    invoke-virtual {v3, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onEdgeTouched(II)V

    goto :goto_0

    .line 1017
    :cond_3
    iget v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-ne v3, v4, :cond_2

    float-to-int v3, v7

    float-to-int v1, v1

    .line 1019
    invoke-virtual {v0, v3, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->findTopChildUnder(II)Landroid/view/View;

    move-result-object v1

    .line 1020
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    if-ne v1, v3, :cond_2

    .line 1021
    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->tryCaptureViewForDrag(Landroid/view/View;I)Z

    goto :goto_0

    .line 1028
    :pswitch_3
    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    if-eqz v2, :cond_2

    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionY:[F

    if-nez v2, :cond_4

    goto :goto_0

    .line 1031
    :cond_4
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_b

    .line 1033
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    .line 1036
    invoke-direct {v0, v4}, Lcom/mimikko/mimikkoui/launcher3/views/b;->isValidPointerForActionMove(I)Z

    move-result v7

    if-nez v7, :cond_5

    goto/16 :goto_3

    .line 1038
    :cond_5
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    .line 1039
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    .line 1040
    iget-object v9, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionX:[F

    aget v9, v9, v4

    sub-float v9, v7, v9

    .line 1041
    iget-object v10, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialMotionY:[F

    aget v10, v10, v4

    sub-float v10, v8, v10

    float-to-int v7, v7

    float-to-int v8, v8

    .line 1043
    invoke-virtual {v0, v7, v8}, Lcom/mimikko/mimikkoui/launcher3/views/b;->findTopChildUnder(II)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_6

    .line 1044
    invoke-direct {v0, v7, v9, v10}, Lcom/mimikko/mimikkoui/launcher3/views/b;->checkTouchSlop(Landroid/view/View;FF)Z

    move-result v8

    if-eqz v8, :cond_6

    const/4 v8, 0x1

    goto :goto_2

    :cond_6
    const/4 v8, 0x0

    :goto_2
    if-eqz v8, :cond_8

    .line 1051
    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v11

    float-to-int v12, v9

    add-int v13, v11, v12

    .line 1053
    iget-object v14, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {v14, v7, v13, v12}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->clampViewPositionHorizontal(Landroid/view/View;II)I

    move-result v12

    .line 1055
    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v13

    float-to-int v14, v10

    add-int v15, v13, v14

    .line 1057
    iget-object v5, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {v5, v7, v15, v14}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->clampViewPositionVertical(Landroid/view/View;II)I

    move-result v5

    .line 1059
    iget-object v14, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {v14, v7}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->getViewHorizontalDragRange(Landroid/view/View;)I

    move-result v14

    .line 1060
    iget-object v15, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {v15, v7}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->getViewVerticalDragRange(Landroid/view/View;)I

    move-result v15

    if-eqz v14, :cond_7

    if-lez v14, :cond_8

    if-ne v12, v11, :cond_8

    :cond_7
    if-eqz v15, :cond_b

    if-lez v15, :cond_8

    if-ne v5, v13, :cond_8

    goto :goto_4

    .line 1066
    :cond_8
    invoke-direct {v0, v9, v10, v4}, Lcom/mimikko/mimikkoui/launcher3/views/b;->reportNewEdgeDrags(FFI)V

    .line 1067
    iget v5, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-ne v5, v6, :cond_9

    goto :goto_4

    :cond_9
    if-eqz v8, :cond_a

    .line 1072
    invoke-virtual {v0, v7, v4}, Lcom/mimikko/mimikkoui/launcher3/views/b;->tryCaptureViewForDrag(Landroid/view/View;I)Z

    move-result v4

    if-eqz v4, :cond_a

    goto :goto_4

    :cond_a
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1076
    :cond_b
    :goto_4
    invoke-direct/range {p0 .. p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->saveLastMotion(Landroid/view/MotionEvent;)V

    goto/16 :goto_0

    .line 1088
    :pswitch_4
    invoke-virtual/range {p0 .. p0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->cancel()V

    goto/16 :goto_0

    .line 985
    :pswitch_5
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    .line 986
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    const/4 v5, 0x0

    .line 987
    invoke-virtual {v1, v5}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 988
    invoke-direct {v0, v2, v3, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->saveInitialMotion(FFI)V

    float-to-int v2, v2

    float-to-int v3, v3

    .line 990
    invoke-virtual {v0, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/views/b;->findTopChildUnder(II)Landroid/view/View;

    move-result-object v2

    .line 993
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    if-ne v2, v3, :cond_c

    iget v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-ne v3, v4, :cond_c

    .line 994
    invoke-virtual {v0, v2, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->tryCaptureViewForDrag(Landroid/view/View;I)Z

    .line 997
    :cond_c
    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mInitialEdgesTouched:[I

    aget v2, v2, v1

    .line 998
    iget v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTrackingEdges:I

    and-int/2addr v3, v2

    if-eqz v3, :cond_d

    .line 999
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    iget v4, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mTrackingEdges:I

    and-int/2addr v2, v4

    invoke-virtual {v3, v2, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->onEdgeTouched(II)V

    .line 1093
    :cond_d
    :goto_5
    iget v1, v0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-ne v1, v6, :cond_e

    const/4 v5, 0x1

    :cond_e
    return v5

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

.method public smoothSlideViewTo(Landroid/view/View;II)Z
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 558
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    const/4 p1, -0x1

    .line 559
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    const/4 p1, 0x0

    .line 561
    invoke-direct {p0, p2, p3, p1, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->forceSettleCapturedViewAt(IIII)Z

    move-result p1

    if-nez p1, :cond_0

    .line 562
    iget p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mDragState:I

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 565
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    :cond_0
    return p1
.end method

.method tryCaptureViewForDrag(Landroid/view/View;I)Z
    .locals 2

    .line 914
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mCapturedView:Landroid/view/View;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    if-ne v0, p2, :cond_0

    return v1

    :cond_0
    if-eqz p1, :cond_1

    .line 918
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->cuN:Lcom/mimikko/mimikkoui/launcher3/views/b$a;

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;->tryCaptureView(Landroid/view/View;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 919
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/b;->mActivePointerId:I

    .line 920
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->captureChildView(Landroid/view/View;I)V

    return v1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
