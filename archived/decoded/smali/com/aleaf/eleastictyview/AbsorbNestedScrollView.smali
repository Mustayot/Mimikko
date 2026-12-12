.class public Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;
.super Landroid/widget/FrameLayout;
.source "AbsorbNestedScrollView.java"

# interfaces
.implements Landroid/support/v4/view/NestedScrollingChild2;
.implements Landroid/support/v4/view/NestedScrollingParent;
.implements Landroid/support/v4/view/ScrollingView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$a;,
        Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;,
        Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$b;
    }
.end annotation


# static fields
.field static final ANIMATED_SCROLL_GAP:I = 0xfa

.field private static final INVALID_POINTER:I = -0x1

.field static final MAX_SCROLL_FACTOR:F = 0.5f

.field private static final SCROLLVIEW_STYLEABLE:[I

.field private static final TAG:Ljava/lang/String; = "NestedScrollView"

.field private static final lA:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$a;


# instance fields
.field private lB:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$b;

.field private lz:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

.field private mActivePointerId:I

.field private final mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

.field private mChildToScrollTo:Landroid/view/View;

.field private mEdgeGlowBottom:Landroid/widget/EdgeEffect;

.field private mEdgeGlowTop:Landroid/widget/EdgeEffect;

.field private mFillViewport:Z

.field protected mIsBeingDragged:Z

.field private mIsLaidOut:Z

.field private mIsLayoutDirty:Z

.field private mLastMotionY:I

.field private mLastScroll:J

.field private mLastScrollerY:I

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field private mNestedYOffset:I

.field private final mParentHelper:Landroid/support/v4/view/NestedScrollingParentHelper;

.field private final mScrollConsumed:[I

.field private final mScrollOffset:[I

.field private mScroller:Landroid/widget/OverScroller;

.field private mSmoothScrollingEnabled:Z

.field private final mTempRect:Landroid/graphics/Rect;

.field private mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mVerticalScrollFactor:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 180
    new-instance v0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$a;

    invoke-direct {v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$a;-><init>()V

    sput-object v0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->lA:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$a;

    const/4 v0, 0x1

    .line 182
    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x101017a

    aput v2, v0, v1

    sput-object v0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->SCROLLVIEW_STYLEABLE:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 194
    invoke-direct {p0, p1, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 198
    invoke-direct {p0, p1, p2, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 203
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 105
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    const/4 v0, 0x1

    .line 119
    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsLayoutDirty:Z

    const/4 v1, 0x0

    .line 120
    iput-boolean v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsLaidOut:Z

    const/4 v2, 0x0

    .line 127
    iput-object v2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildToScrollTo:Landroid/view/View;

    .line 135
    iput-boolean v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    .line 151
    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mSmoothScrollingEnabled:Z

    const/4 v2, -0x1

    .line 161
    iput v2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    const/4 v2, 0x2

    .line 166
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollOffset:[I

    .line 167
    new-array v2, v2, [I

    iput-object v2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollConsumed:[I

    .line 204
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->initScrollView()V

    .line 206
    sget-object v2, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->SCROLLVIEW_STYLEABLE:[I

    invoke-virtual {p1, p2, v2, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 209
    invoke-virtual {p1, v1, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    invoke-virtual {p0, p2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->setFillViewport(Z)V

    .line 211
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 213
    new-instance p1, Landroid/support/v4/view/NestedScrollingParentHelper;

    invoke-direct {p1, p0}, Landroid/support/v4/view/NestedScrollingParentHelper;-><init>(Landroid/view/ViewGroup;)V

    iput-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mParentHelper:Landroid/support/v4/view/NestedScrollingParentHelper;

    .line 214
    new-instance p1, Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-direct {p1, p0}, Landroid/support/v4/view/NestedScrollingChildHelper;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    .line 217
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->setNestedScrollingEnabled(Z)V

    .line 219
    sget-object p1, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->lA:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$a;

    invoke-static {p0, p1}, Landroid/support/v4/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroid/support/v4/view/AccessibilityDelegateCompat;)V

    return-void
.end method

.method private canScroll()Z
    .locals 4

    const/4 v0, 0x0

    .line 462
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 464
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 465
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingTop()I

    move-result v3

    add-int/2addr v1, v3

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v3

    add-int/2addr v1, v3

    if-ge v2, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :cond_1
    return v0
.end method

.method private static clamp(III)I
    .locals 1

    if-ge p1, p2, :cond_2

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    add-int v0, p1, p0

    if-le v0, p2, :cond_1

    sub-int/2addr p2, p1

    return p2

    :cond_1
    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private doScrollY(I)V
    .locals 2

    if-eqz p1, :cond_1

    .line 1320
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mSmoothScrollingEnabled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1321
    invoke-virtual {p0, v1, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->smoothScrollBy(II)V

    goto :goto_0

    .line 1323
    :cond_0
    invoke-virtual {p0, v1, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollBy(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method private endDrag()V
    .locals 1

    const/4 v0, 0x0

    .line 1790
    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    .line 1792
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->recycleVelocityTracker()V

    .line 1793
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->stopNestedScroll(I)V

    .line 1795
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    if-eqz v0, :cond_0

    .line 1796
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->onRelease()V

    .line 1797
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowBottom:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->onRelease()V

    :cond_0
    return-void
.end method

.method private ensureGlows()V
    .locals 2

    .line 1820
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getOverScrollMode()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 1821
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    if-nez v0, :cond_1

    .line 1822
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1823
    new-instance v1, Landroid/widget/EdgeEffect;

    invoke-direct {v1, v0}, Landroid/widget/EdgeEffect;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    .line 1824
    new-instance v1, Landroid/widget/EdgeEffect;

    invoke-direct {v1, v0}, Landroid/widget/EdgeEffect;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowBottom:Landroid/widget/EdgeEffect;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1827
    iput-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    .line 1828
    iput-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowBottom:Landroid/widget/EdgeEffect;

    :cond_1
    :goto_0
    return-void
.end method

.method private findFocusableViewInBounds(ZII)Landroid/view/View;
    .locals 12

    const/4 v0, 0x2

    .line 1067
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getFocusables(I)Ljava/util/ArrayList;

    move-result-object v0

    .line 1079
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v4, v3

    const/4 v3, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v3, v1, :cond_8

    .line 1081
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 1082
    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v7

    .line 1083
    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v8

    const/4 v9, 0x1

    if-ge p2, v8, :cond_7

    if-ge v7, p3, :cond_7

    if-ge p2, v7, :cond_0

    if-ge v8, p3, :cond_0

    const/4 v10, 0x1

    goto :goto_1

    :cond_0
    const/4 v10, 0x0

    :goto_1
    if-nez v4, :cond_1

    move-object v4, v6

    move v5, v10

    goto :goto_4

    :cond_1
    if-eqz p1, :cond_2

    .line 1099
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v11

    if-lt v7, v11, :cond_3

    :cond_2
    if-nez p1, :cond_4

    .line 1100
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v7

    if-le v8, v7, :cond_4

    :cond_3
    const/4 v7, 0x1

    goto :goto_2

    :cond_4
    const/4 v7, 0x0

    :goto_2
    if-eqz v5, :cond_5

    if-eqz v10, :cond_7

    if-eqz v7, :cond_7

    goto :goto_3

    :cond_5
    if-eqz v10, :cond_6

    move-object v4, v6

    const/4 v5, 0x1

    goto :goto_4

    :cond_6
    if-eqz v7, :cond_7

    :goto_3
    move-object v4, v6

    :cond_7
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_8
    return-object v4
.end method

.method private flingWithNestedDispatch(I)V
    .locals 4

    .line 1780
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v0

    if-gtz v0, :cond_0

    if-lez p1, :cond_1

    .line 1782
    :cond_0
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollRange()I

    move-result v1

    if-lt v0, v1, :cond_2

    if-gez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    int-to-float v1, p1

    const/4 v2, 0x0

    .line 1783
    invoke-virtual {p0, v2, v1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->dispatchNestedPreFling(FF)Z

    move-result v3

    if-nez v3, :cond_3

    .line 1784
    invoke-virtual {p0, v2, v1, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->dispatchNestedFling(FFZ)Z

    .line 1785
    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->fling(I)V

    :cond_3
    return-void
.end method

.method private getVerticalScrollFactorCompat()F
    .locals 5

    .line 962
    iget v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVerticalScrollFactor:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    .line 963
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 964
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 965
    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const v3, 0x101004d

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v0, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 971
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 970
    invoke-virtual {v0, v1}, Landroid/util/TypedValue;->getDimension(Landroid/util/DisplayMetrics;)F

    move-result v0

    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVerticalScrollFactor:F

    goto :goto_0

    .line 967
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Expected theme to define listPreferredItemHeight."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 973
    :cond_1
    :goto_0
    iget v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVerticalScrollFactor:F

    return v0
.end method

.method private inChild(II)Z
    .locals 4

    .line 608
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 609
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v0

    .line 610
    invoke-virtual {p0, v1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 611
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr v3, v0

    if-lt p2, v3, :cond_0

    .line 612
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v3

    sub-int/2addr v3, v0

    if-ge p2, v3, :cond_0

    .line 613
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result p2

    if-lt p1, p2, :cond_0

    .line 614
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result p2

    if-ge p1, p2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method private initOrResetVelocityTracker()V
    .locals 1

    .line 620
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 621
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    goto :goto_0

    .line 623
    :cond_0
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    :goto_0
    return-void
.end method

.method private initScrollView()V
    .locals 2

    .line 399
    new-instance v0, Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    const/4 v0, 0x1

    .line 400
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->setFocusable(Z)V

    const/high16 v0, 0x40000

    .line 401
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->setDescendantFocusability(I)V

    const/4 v0, 0x0

    .line 402
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->setWillNotDraw(Z)V

    .line 403
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 404
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTouchSlop:I

    .line 405
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v1

    iput v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mMinimumVelocity:I

    .line 406
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v0

    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mMaximumVelocity:I

    return-void
.end method

.method private initVelocityTrackerIfNotExists()V
    .locals 1

    .line 628
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 629
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method private isOffScreen(Landroid/view/View;)Z
    .locals 2

    .line 1298
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private static isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z
    .locals 2

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 1755
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 1756
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    check-cast p0, Landroid/view/View;

    invoke-static {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isWithinDeltaOfScreen(Landroid/view/View;II)Z
    .locals 1

    .line 1306
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 1307
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p0, p1, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 1309
    iget-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, p2

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v0

    if-lt p1, v0, :cond_0

    iget-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr p1, p2

    .line 1310
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result p2

    add-int/2addr p2, p3

    if-gt p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    .locals 3

    .line 917
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 918
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 919
    iget v2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    if-ne v1, v2, :cond_1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 924
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastMotionY:I

    .line 925
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    .line 926
    iget-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_1

    .line 927
    iget-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->clear()V

    :cond_1
    return-void
.end method

.method private recycleVelocityTracker()V
    .locals 1

    .line 634
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 635
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 636
    iput-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method private scrollAndFocus(III)Z
    .locals 6

    .line 1213
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v0

    .line 1214
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v1

    add-int/2addr v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x21

    if-ne p1, v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 1218
    :goto_0
    invoke-direct {p0, v4, p2, p3}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->findFocusableViewInBounds(ZII)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_1

    move-object v5, p0

    :cond_1
    if-lt p2, v1, :cond_2

    if-gt p3, v0, :cond_2

    goto :goto_2

    :cond_2
    if-eqz v4, :cond_3

    sub-int/2addr p2, v1

    goto :goto_1

    :cond_3
    sub-int p2, p3, v0

    .line 1227
    :goto_1
    invoke-direct {p0, p2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->doScrollY(I)V

    const/4 v2, 0x1

    .line 1230
    :goto_2
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->findFocus()Landroid/view/View;

    move-result-object p2

    if-eq v5, p2, :cond_4

    invoke-virtual {v5, p1}, Landroid/view/View;->requestFocus(I)Z

    :cond_4
    return v2
.end method

.method private scrollToChild(Landroid/view/View;)V
    .locals 1

    .line 1525
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 1528
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p0, p1, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 1530
    iget-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 1533
    invoke-virtual {p0, v0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollBy(II)V

    :cond_0
    return-void
.end method

.method private scrollToChildRect(Landroid/graphics/Rect;Z)Z
    .locals 2

    .line 1546
    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    if-eqz p2, :cond_1

    .line 1550
    invoke-virtual {p0, v0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollBy(II)V

    goto :goto_1

    .line 1552
    :cond_1
    invoke-virtual {p0, v0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->smoothScrollBy(II)V

    :cond_2
    :goto_1
    return v1
.end method


# virtual methods
.method protected absorbGlows(II)V
    .locals 0

    return-void
.end method

.method public addView(Landroid/view/View;)V
    .locals 1

    .line 411
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-gtz v0, :cond_0

    .line 415
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void

    .line 412
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "ScrollView can host only one direct child"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addView(Landroid/view/View;I)V
    .locals 1

    .line 420
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-gtz v0, :cond_0

    .line 424
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;I)V

    return-void

    .line 421
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "ScrollView can host only one direct child"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    .line 438
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-gtz v0, :cond_0

    .line 442
    invoke-super {p0, p1, p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 439
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "ScrollView can host only one direct child"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    .line 429
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-gtz v0, :cond_0

    .line 433
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 430
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "ScrollView can host only one direct child"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public arrowScroll(I)Z
    .locals 7

    .line 1244
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->findFocus()Landroid/view/View;

    move-result-object v0

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    .line 1247
    :cond_0
    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object v1

    invoke-virtual {v1, p0, v0, p1}, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    .line 1249
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getMaxScrollAmount()I

    move-result v2

    if-eqz v1, :cond_1

    .line 1251
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v3

    invoke-direct {p0, v1, v2, v3}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1252
    iget-object v2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 1253
    iget-object v2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p0, v1, v2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 1254
    iget-object v2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p0, v2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I

    move-result v2

    .line 1255
    invoke-direct {p0, v2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->doScrollY(I)V

    .line 1256
    invoke-virtual {v1, p1}, Landroid/view/View;->requestFocus(I)Z

    goto :goto_2

    :cond_1
    const/16 v1, 0x21

    const/4 v3, 0x0

    const/16 v4, 0x82

    if-ne p1, v1, :cond_2

    .line 1261
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v1

    if-ge v1, v2, :cond_2

    .line 1262
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v2

    goto :goto_0

    :cond_2
    if-ne p1, v4, :cond_3

    .line 1264
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v1

    if-lez v1, :cond_3

    .line 1265
    invoke-virtual {p0, v3}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v1

    .line 1266
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v5

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v6

    add-int/2addr v5, v6

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v6

    sub-int/2addr v5, v6

    sub-int/2addr v1, v5

    if-ge v1, v2, :cond_3

    move v2, v1

    :cond_3
    :goto_0
    if-nez v2, :cond_4

    return v3

    :cond_4
    if-ne p1, v4, :cond_5

    goto :goto_1

    :cond_5
    neg-int v2, v2

    .line 1275
    :goto_1
    invoke-direct {p0, v2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->doScrollY(I)V

    :goto_2
    if-eqz v0, :cond_6

    .line 1278
    invoke-virtual {v0}, Landroid/view/View;->isFocused()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1279
    invoke-direct {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->isOffScreen(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1285
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getDescendantFocusability()I

    move-result p1

    const/high16 v0, 0x20000

    .line 1286
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->setDescendantFocusability(I)V

    .line 1287
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->requestFocus()Z

    .line 1288
    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->setDescendantFocusability(I)V

    :cond_6
    const/4 p1, 0x1

    return p1
.end method

.method public computeHorizontalScrollExtent()I
    .locals 1
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY_GROUP:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .line 1426
    invoke-super {p0}, Landroid/widget/FrameLayout;->computeHorizontalScrollExtent()I

    move-result v0

    return v0
.end method

.method public computeHorizontalScrollOffset()I
    .locals 1
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY_GROUP:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .line 1419
    invoke-super {p0}, Landroid/widget/FrameLayout;->computeHorizontalScrollOffset()I

    move-result v0

    return v0
.end method

.method public computeHorizontalScrollRange()I
    .locals 1
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY_GROUP:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .line 1412
    invoke-super {p0}, Landroid/widget/FrameLayout;->computeHorizontalScrollRange()I

    move-result v0

    return v0
.end method

.method public computeScroll()V
    .locals 18

    move-object/from16 v10, p0

    .line 1461
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v0, :cond_7

    .line 1462
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrX()I

    .line 1463
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v13

    .line 1465
    iget v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastScrollerY:I

    sub-int v6, v13, v0

    const/4 v1, 0x0

    .line 1468
    iget-object v3, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollConsumed:[I

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move v2, v6

    invoke-virtual/range {v0 .. v5}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->dispatchNestedPreScroll(II[I[II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1469
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollConsumed:[I

    aget v0, v0, v12

    sub-int/2addr v6, v0

    :cond_0
    move v14, v6

    if-eqz v14, :cond_6

    .line 1473
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollRange()I

    move-result v15

    .line 1474
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v9

    const/4 v1, 0x0

    .line 1476
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result v3

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v16, 0x0

    move-object/from16 v0, p0

    move v2, v14

    move v4, v9

    move v6, v15

    move v12, v9

    move/from16 v9, v16

    invoke-virtual/range {v0 .. v9}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->overScrollByCompat(IIIIIIIIZ)Z

    if-gtz v13, :cond_1

    if-lez v12, :cond_1

    .line 1482
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrVelocity()F

    move-result v0

    float-to-int v0, v0

    neg-int v0, v0

    invoke-virtual {v10, v11, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->absorbGlows(II)V

    goto :goto_0

    :cond_1
    if-lt v13, v15, :cond_2

    if-ge v12, v15, :cond_2

    .line 1484
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrVelocity()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {v10, v11, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->absorbGlows(II)V

    .line 1487
    :cond_2
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v0

    sub-int v2, v0, v12

    sub-int v4, v14, v2

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object/from16 v0, p0

    .line 1490
    invoke-virtual/range {v0 .. v6}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->dispatchNestedScroll(IIII[II)Z

    move-result v0

    if-nez v0, :cond_6

    .line 1492
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getOverScrollMode()I

    move-result v0

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    if-lez v15, :cond_3

    goto :goto_1

    :cond_3
    const/16 v17, 0x0

    goto :goto_2

    :cond_4
    :goto_1
    const/16 v17, 0x1

    :goto_2
    if-eqz v17, :cond_6

    .line 1496
    invoke-direct/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->ensureGlows()V

    if-gtz v13, :cond_5

    if-lez v12, :cond_5

    .line 1498
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    iget-object v1, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v1}, Landroid/widget/OverScroller;->getCurrVelocity()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/EdgeEffect;->onAbsorb(I)V

    goto :goto_3

    :cond_5
    if-lt v13, v15, :cond_6

    if-ge v12, v15, :cond_6

    .line 1500
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowBottom:Landroid/widget/EdgeEffect;

    iget-object v1, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v1}, Landroid/widget/OverScroller;->getCurrVelocity()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/EdgeEffect;->onAbsorb(I)V

    .line 1507
    :cond_6
    :goto_3
    iput v13, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastScrollerY:I

    .line 1508
    invoke-static/range {p0 .. p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    goto :goto_4

    :cond_7
    const/4 v0, 0x1

    .line 1511
    invoke-virtual {v10, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->hasNestedScrollingParent(I)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 1512
    invoke-virtual {v10, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->stopNestedScroll(I)V

    .line 1515
    :cond_8
    iput v11, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastScrollerY:I

    :goto_4
    return-void
.end method

.method protected computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    .locals 7

    .line 1567
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1569
    :cond_0
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v0

    .line 1570
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v2

    add-int v3, v2, v0

    .line 1573
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getVerticalFadingEdgeLength()I

    move-result v4

    .line 1576
    iget v5, p1, Landroid/graphics/Rect;->top:I

    if-lez v5, :cond_1

    add-int/2addr v2, v4

    .line 1581
    :cond_1
    iget v5, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0, v1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v6

    if-ge v5, v6, :cond_2

    sub-int/2addr v3, v4

    .line 1587
    :cond_2
    iget v4, p1, Landroid/graphics/Rect;->bottom:I

    if-le v4, v3, :cond_4

    iget v4, p1, Landroid/graphics/Rect;->top:I

    if-le v4, v2, :cond_4

    .line 1592
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-le v4, v0, :cond_3

    .line 1594
    iget p1, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr p1, v2

    add-int/2addr p1, v1

    goto :goto_0

    .line 1597
    :cond_3
    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p1, v3

    add-int/2addr p1, v1

    .line 1601
    :goto_0
    invoke-virtual {p0, v1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    sub-int/2addr v0, v3

    .line 1603
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_2

    .line 1605
    :cond_4
    iget v4, p1, Landroid/graphics/Rect;->top:I

    if-ge v4, v2, :cond_6

    iget v4, p1, Landroid/graphics/Rect;->bottom:I

    if-ge v4, v3, :cond_6

    .line 1610
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-le v4, v0, :cond_5

    .line 1612
    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v3, p1

    sub-int/2addr v1, v3

    goto :goto_1

    .line 1615
    :cond_5
    iget p1, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, p1

    sub-int/2addr v1, v2

    .line 1619
    :goto_1
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result p1

    neg-int p1, p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_6
    :goto_2
    return v1
.end method

.method public computeVerticalScrollExtent()I
    .locals 1
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY_GROUP:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .line 1405
    invoke-super {p0}, Landroid/widget/FrameLayout;->computeVerticalScrollExtent()I

    move-result v0

    return v0
.end method

.method public computeVerticalScrollOffset()I
    .locals 2
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY_GROUP:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .line 1398
    invoke-super {p0}, Landroid/widget/FrameLayout;->computeVerticalScrollOffset()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public computeVerticalScrollRange()I
    .locals 4
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY_GROUP:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .line 1376
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    .line 1377
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 1382
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v2

    .line 1383
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v3

    sub-int v1, v2, v1

    .line 1384
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-gez v3, :cond_1

    sub-int/2addr v2, v3

    goto :goto_0

    :cond_1
    if-le v3, v0, :cond_2

    sub-int/2addr v3, v0

    add-int/2addr v2, v3

    :cond_2
    :goto_0
    return v2
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 554
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->executeKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public dispatchNestedFling(FFZ)Z
    .locals 1

    .line 291
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-virtual {v0, p1, p2, p3}, Landroid/support/v4/view/NestedScrollingChildHelper;->dispatchNestedFling(FFZ)Z

    move-result p1

    return p1
.end method

.method public dispatchNestedPreFling(FF)Z
    .locals 1

    .line 296
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-virtual {v0, p1, p2}, Landroid/support/v4/view/NestedScrollingChildHelper;->dispatchNestedPreFling(FF)Z

    move-result p1

    return p1
.end method

.method public dispatchNestedPreScroll(II[I[I)Z
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/support/v4/view/NestedScrollingChildHelper;->dispatchNestedPreScroll(II[I[I)Z

    move-result p1

    return p1
.end method

.method public dispatchNestedPreScroll(II[I[II)Z
    .locals 6

    .line 286
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/support/v4/view/NestedScrollingChildHelper;->dispatchNestedPreScroll(II[I[II)Z

    move-result p1

    return p1
.end method

.method public dispatchNestedScroll(IIII[I)Z
    .locals 6

    .line 267
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/support/v4/view/NestedScrollingChildHelper;->dispatchNestedScroll(IIII[I)Z

    move-result p1

    return p1
.end method

.method public dispatchNestedScroll(IIII[II)Z
    .locals 7

    .line 274
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Landroid/support/v4/view/NestedScrollingChildHelper;->dispatchNestedScroll(IIII[II)Z

    move-result p1

    return p1
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 1834
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V

    .line 1835
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    if-eqz v0, :cond_9

    .line 1836
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v0

    .line 1837
    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    invoke-virtual {v1}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x15

    if-nez v1, :cond_4

    .line 1838
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 1839
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getWidth()I

    move-result v4

    .line 1840
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v5

    .line 1842
    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 1843
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v7, v3, :cond_1

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getClipToPadding()Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    goto :goto_1

    .line 1844
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingLeft()I

    move-result v7

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingRight()I

    move-result v8

    add-int/2addr v7, v8

    sub-int/2addr v4, v7

    .line 1845
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingLeft()I

    move-result v7

    add-int/2addr v7, v2

    .line 1847
    :goto_1
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v8, v3, :cond_2

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getClipToPadding()Z

    move-result v8

    if-eqz v8, :cond_2

    .line 1848
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingTop()I

    move-result v8

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v9

    add-int/2addr v8, v9

    sub-int/2addr v5, v8

    .line 1849
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingTop()I

    move-result v8

    add-int/2addr v6, v8

    :cond_2
    int-to-float v7, v7

    int-to-float v6, v6

    .line 1851
    invoke-virtual {p1, v7, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1852
    iget-object v6, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    invoke-virtual {v6, v4, v5}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 1853
    iget-object v4, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    invoke-virtual {v4, p1}, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1854
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    .line 1856
    :cond_3
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1858
    :cond_4
    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowBottom:Landroid/widget/EdgeEffect;

    invoke-virtual {v1}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v1

    if-nez v1, :cond_9

    .line 1859
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 1860
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getWidth()I

    move-result v4

    .line 1861
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v5

    .line 1863
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollRange()I

    move-result v6

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr v0, v5

    .line 1864
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v6, v3, :cond_5

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getClipToPadding()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 1865
    :cond_5
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingLeft()I

    move-result v6

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingRight()I

    move-result v7

    add-int/2addr v6, v7

    sub-int/2addr v4, v6

    .line 1866
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingLeft()I

    move-result v6

    add-int/2addr v2, v6

    .line 1868
    :cond_6
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v6, v3, :cond_7

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getClipToPadding()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1869
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v6

    add-int/2addr v3, v6

    sub-int/2addr v5, v3

    .line 1870
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v0, v3

    :cond_7
    sub-int/2addr v2, v4

    int-to-float v2, v2

    int-to-float v0, v0

    .line 1872
    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v0, 0x43340000    # 180.0f

    int-to-float v2, v4

    const/4 v3, 0x0

    .line 1873
    invoke-virtual {p1, v0, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 1874
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowBottom:Landroid/widget/EdgeEffect;

    invoke-virtual {v0, v4, v5}, Landroid/widget/EdgeEffect;->setSize(II)V

    .line 1875
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowBottom:Landroid/widget/EdgeEffect;

    invoke-virtual {v0, p1}, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1876
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    .line 1878
    :cond_8
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_9
    return-void
.end method

.method public executeKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 5
    .param p1    # Landroid/view/KeyEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 566
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->setEmpty()V

    .line 568
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->canScroll()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x82

    if-nez v0, :cond_3

    .line 569
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    .line 570
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->findFocus()Landroid/view/View;

    move-result-object p1

    if-ne p1, p0, :cond_0

    const/4 p1, 0x0

    .line 572
    :cond_0
    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object v0

    invoke-virtual {v0, p0, p1, v2}, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    if-eq p1, p0, :cond_1

    .line 576
    invoke-virtual {p1, v2}, Landroid/view/View;->requestFocus(I)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    :cond_2
    return v1

    .line 582
    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_8

    .line 583
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v3, 0x3e

    const/16 v4, 0x21

    if-eq v0, v3, :cond_6

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 592
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result p1

    if-nez p1, :cond_4

    .line 593
    invoke-virtual {p0, v2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->arrowScroll(I)Z

    move-result v1

    goto :goto_0

    .line 595
    :cond_4
    invoke-virtual {p0, v2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->fullScroll(I)Z

    move-result v1

    goto :goto_0

    .line 585
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result p1

    if-nez p1, :cond_5

    .line 586
    invoke-virtual {p0, v4}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->arrowScroll(I)Z

    move-result v1

    goto :goto_0

    .line 588
    :cond_5
    invoke-virtual {p0, v4}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->fullScroll(I)Z

    move-result v1

    goto :goto_0

    .line 599
    :cond_6
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 v2, 0x21

    :cond_7
    invoke-virtual {p0, v2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->pageScroll(I)Z

    :cond_8
    :goto_0
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public fling(I)V
    .locals 13

    .line 1767
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x2

    const/4 v1, 0x1

    .line 1768
    invoke-virtual {p0, v0, v1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->startNestedScroll(II)Z

    .line 1769
    iget-object v2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result v3

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, -0x80000000

    const v10, 0x7fffffff

    const/4 v11, 0x0

    const/4 v12, 0x0

    move v6, p1

    invoke-virtual/range {v2 .. v12}, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V

    .line 1774
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result p1

    iput p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastScrollerY:I

    .line 1775
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public fullScroll(I)Z
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/16 v2, 0x82

    if-ne p1, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1181
    :goto_0
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v3

    .line 1183
    iget-object v4, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iput v0, v4, Landroid/graphics/Rect;->top:I

    .line 1184
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iput v3, v0, Landroid/graphics/Rect;->bottom:I

    if-eqz v2, :cond_1

    .line 1187
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    sub-int/2addr v0, v1

    .line 1189
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1190
    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v2

    add-int/2addr v0, v2

    iput v0, v1, Landroid/graphics/Rect;->bottom:I

    .line 1191
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v3

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 1195
    :cond_1
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    invoke-direct {p0, p1, v0, v1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollAndFocus(III)Z

    move-result p1

    return p1
.end method

.method protected getBottomFadingEdgeStrength()F
    .locals 4

    .line 376
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 380
    :cond_0
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getVerticalFadingEdgeLength()I

    move-result v0

    .line 381
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    .line 382
    invoke-virtual {p0, v2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v2

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr v2, v1

    if-ge v2, v0, :cond_1

    int-to-float v1, v2

    int-to-float v0, v0

    div-float/2addr v1, v0

    return v1

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public getMaxScrollAmount()I
    .locals 2

    .line 395
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public getNestedScrollAxes()I
    .locals 1

    .line 349
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mParentHelper:Landroid/support/v4/view/NestedScrollingParentHelper;

    invoke-virtual {v0}, Landroid/support/v4/view/NestedScrollingParentHelper;->getNestedScrollAxes()I

    move-result v0

    return v0
.end method

.method getScrollRange()I
    .locals 4

    .line 1042
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 1043
    invoke-virtual {p0, v1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1045
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr v0, v2

    .line 1044
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_0
    return v1
.end method

.method protected getTopFadingEdgeStrength()F
    .locals 2

    .line 361
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 365
    :cond_0
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getVerticalFadingEdgeLength()I

    move-result v0

    .line 366
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v1

    if-ge v1, v0, :cond_1

    int-to-float v1, v1

    int-to-float v0, v0

    div-float/2addr v1, v0

    return v1

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public hasNestedScrollingParent()Z
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-virtual {v0}, Landroid/support/v4/view/NestedScrollingChildHelper;->hasNestedScrollingParent()Z

    move-result v0

    return v0
.end method

.method public hasNestedScrollingParent(I)Z
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-virtual {v0, p1}, Landroid/support/v4/view/NestedScrollingChildHelper;->hasNestedScrollingParent(I)Z

    move-result p1

    return p1
.end method

.method public isFillViewport()Z
    .locals 1

    .line 478
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mFillViewport:Z

    return v0
.end method

.method public isNestedScrollingEnabled()Z
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-virtual {v0}, Landroid/support/v4/view/NestedScrollingChildHelper;->isNestedScrollingEnabled()Z

    move-result v0

    return v0
.end method

.method public isSmoothScrollingEnabled()Z
    .locals 1

    .line 500
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mSmoothScrollingEnabled:Z

    return v0
.end method

.method protected measureChild(Landroid/view/View;II)V
    .locals 2

    .line 1432
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 1437
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingLeft()I

    move-result v0

    .line 1438
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingRight()I

    move-result v1

    add-int/2addr v0, v1

    iget p3, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1437
    invoke-static {p2, v0, p3}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildMeasureSpec(III)I

    move-result p2

    const/4 p3, 0x0

    .line 1440
    invoke-static {p3, p3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p3

    .line 1442
    invoke-virtual {p1, p2, p3}, Landroid/view/View;->measure(II)V

    return-void
.end method

.method protected measureChildWithMargins(Landroid/view/View;IIII)V
    .locals 1

    .line 1448
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    check-cast p4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1451
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingLeft()I

    move-result p5

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingRight()I

    move-result v0

    add-int/2addr p5, v0

    iget v0, p4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr p5, v0

    iget v0, p4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr p5, v0

    add-int/2addr p5, p3

    iget p3, p4, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 1450
    invoke-static {p2, p5, p3}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildMeasureSpec(III)I

    move-result p2

    .line 1453
    iget p3, p4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget p4, p4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr p3, p4

    const/4 p4, 0x0

    invoke-static {p3, p4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p3

    .line 1456
    invoke-virtual {p1, p2, p3}, Landroid/view/View;->measure(II)V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 1

    .line 1722
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    const/4 v0, 0x0

    .line 1724
    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsLaidOut:Z

    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 934
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 935
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v2, 0x8

    if-eq v0, v2, :cond_0

    goto :goto_1

    .line 937
    :cond_0
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    if-nez v0, :cond_3

    const/16 v0, 0x9

    .line 938
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_3

    .line 940
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getVerticalScrollFactorCompat()F

    move-result v0

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 941
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollRange()I

    move-result v0

    .line 942
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v2

    sub-int p1, v2, p1

    if-gez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    if-le p1, v0, :cond_2

    move p1, v0

    :cond_2
    :goto_0
    if-eq p1, v2, :cond_3

    .line 950
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result v0

    invoke-super {p0, v0, p1}, Landroid/widget/FrameLayout;->scrollTo(II)V

    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_1
    return v1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 661
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 662
    iget-boolean v3, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    if-eqz v3, :cond_0

    return v2

    :cond_0
    and-int/lit16 v0, v0, 0xff

    const/4 v3, 0x6

    if-eq v0, v3, :cond_5

    const/4 v3, -0x1

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 677
    :pswitch_0
    iget v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    if-ne v0, v3, :cond_1

    goto/16 :goto_0

    .line 683
    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v5

    if-ne v5, v3, :cond_2

    const-string p1, "NestedScrollView"

    .line 685
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid pointerId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " in onInterceptTouchEvent"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 690
    :cond_2
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    .line 691
    iget v3, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastMotionY:I

    sub-int v3, v0, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 692
    iget v5, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTouchSlop:I

    if-le v3, v5, :cond_6

    .line 693
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getNestedScrollAxes()I

    move-result v3

    and-int/2addr v1, v3

    if-nez v1, :cond_6

    .line 694
    iput-boolean v2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    .line 695
    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastMotionY:I

    .line 696
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->initVelocityTrackerIfNotExists()V

    .line 697
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 698
    iput v4, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mNestedYOffset:I

    .line 699
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 701
    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    .line 739
    :pswitch_1
    iput-boolean v4, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    .line 740
    iput v3, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    .line 741
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->recycleVelocityTracker()V

    .line 742
    iget-object v5, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result v6

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollRange()I

    move-result v11

    invoke-virtual/range {v5 .. v11}, Landroid/widget/OverScroller;->springBack(IIIIII)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 743
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    .line 745
    :cond_3
    invoke-virtual {p0, v4}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->stopNestedScroll(I)V

    goto :goto_0

    .line 708
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    .line 709
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-direct {p0, v3, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->inChild(II)Z

    move-result v3

    if-nez v3, :cond_4

    .line 710
    iput-boolean v4, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    .line 711
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->recycleVelocityTracker()V

    goto :goto_0

    .line 719
    :cond_4
    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastMotionY:I

    .line 720
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    .line 722
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->initOrResetVelocityTracker()V

    .line 723
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 730
    iget-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    .line 731
    iget-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->isFinished()Z

    move-result p1

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    .line 732
    invoke-virtual {p0, v1, v4}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->startNestedScroll(II)Z

    goto :goto_0

    .line 748
    :cond_5
    invoke-direct {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    .line 756
    :cond_6
    :goto_0
    iget-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .locals 1

    .line 1689
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    const/4 p1, 0x0

    .line 1690
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsLayoutDirty:Z

    .line 1692
    iget-object p2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildToScrollTo:Landroid/view/View;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildToScrollTo:Landroid/view/View;

    invoke-static {p2, p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->isViewDescendantOf(Landroid/view/View;Landroid/view/View;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1693
    iget-object p2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildToScrollTo:Landroid/view/View;

    invoke-direct {p0, p2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollToChild(Landroid/view/View;)V

    :cond_0
    const/4 p2, 0x0

    .line 1695
    iput-object p2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildToScrollTo:Landroid/view/View;

    .line 1697
    iget-boolean p4, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsLaidOut:Z

    if-nez p4, :cond_4

    .line 1698
    iget-object p4, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->lz:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

    if-eqz p4, :cond_1

    .line 1699
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result p4

    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->lz:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

    iget v0, v0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;->scrollPosition:I

    invoke-virtual {p0, p4, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollTo(II)V

    .line 1700
    iput-object p2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->lz:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

    .line 1703
    :cond_1
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result p2

    if-lez p2, :cond_2

    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_0
    sub-int/2addr p5, p3

    .line 1705
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result p3

    sub-int/2addr p5, p3

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingTop()I

    move-result p3

    sub-int/2addr p5, p3

    sub-int/2addr p2, p5

    .line 1704
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 1708
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result p3

    if-le p3, p2, :cond_3

    .line 1709
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollTo(II)V

    goto :goto_1

    .line 1710
    :cond_3
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result p2

    if-gez p2, :cond_4

    .line 1711
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result p2

    invoke-virtual {p0, p2, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollTo(II)V

    .line 1716
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result p1

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollTo(II)V

    const/4 p1, 0x1

    .line 1717
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsLaidOut:Z

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 522
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 524
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mFillViewport:Z

    if-nez v0, :cond_0

    return-void

    .line 528
    :cond_0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    if-nez p2, :cond_1

    return-void

    .line 533
    :cond_1
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result p2

    if-lez p2, :cond_2

    const/4 p2, 0x0

    .line 534
    invoke-virtual {p0, p2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 535
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getMeasuredHeight()I

    move-result v0

    .line 536
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    if-ge v1, v0, :cond_2

    .line 537
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 540
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingRight()I

    move-result v3

    add-int/2addr v2, v3

    iget v1, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 539
    invoke-static {p1, v2, v1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildMeasureSpec(III)I

    move-result p1

    .line 541
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    .line 542
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    .line 544
    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 546
    invoke-virtual {p2, p1, v0}, Landroid/view/View;->measure(II)V

    :cond_2
    return-void
.end method

.method public onNestedFling(Landroid/view/View;FFZ)Z
    .locals 0

    if-nez p4, :cond_0

    float-to-int p1, p3

    .line 336
    invoke-direct {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->flingWithNestedDispatch(I)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onNestedPreFling(Landroid/view/View;FF)Z
    .locals 0

    .line 344
    invoke-virtual {p0, p2, p3}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->dispatchNestedPreFling(FF)Z

    move-result p1

    return p1
.end method

.method public onNestedPreScroll(Landroid/view/View;II[I)V
    .locals 0

    const/4 p1, 0x0

    .line 330
    invoke-virtual {p0, p2, p3, p4, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->dispatchNestedPreScroll(II[I[I)Z

    return-void
.end method

.method public onNestedScroll(Landroid/view/View;IIII)V
    .locals 6

    .line 321
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result p1

    const/4 p2, 0x0

    .line 322
    invoke-virtual {p0, p2, p5}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollBy(II)V

    .line 323
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result p2

    sub-int v2, p2, p1

    sub-int v4, p5, v2

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    .line 325
    invoke-virtual/range {v0 .. v5}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->dispatchNestedScroll(IIII[I)Z

    return-void
.end method

.method public onNestedScrollAccepted(Landroid/view/View;Landroid/view/View;I)V
    .locals 1

    .line 308
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mParentHelper:Landroid/support/v4/view/NestedScrollingParentHelper;

    invoke-virtual {v0, p1, p2, p3}, Landroid/support/v4/view/NestedScrollingParentHelper;->onNestedScrollAccepted(Landroid/view/View;Landroid/view/View;I)V

    const/4 p1, 0x2

    .line 309
    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->startNestedScroll(I)Z

    return-void
.end method

.method protected onOverScrolled(IIZZ)V
    .locals 0

    .line 979
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->scrollTo(II)V

    return-void
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .locals 3

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const/16 p1, 0x82

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const/16 p1, 0x21

    :cond_1
    :goto_0
    if-nez p2, :cond_2

    .line 1656
    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;

    move-result-object v0

    goto :goto_1

    .line 1657
    :cond_2
    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object v0

    invoke-virtual {v0, p0, p2, p1}, Landroid/view/FocusFinder;->findNextFocusFromRect(Landroid/view/ViewGroup;Landroid/graphics/Rect;I)Landroid/view/View;

    move-result-object v0

    :goto_1
    const/4 v1, 0x0

    if-nez v0, :cond_3

    return v1

    .line 1664
    :cond_3
    invoke-direct {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->isOffScreen(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_4

    return v1

    .line 1668
    :cond_4
    invoke-virtual {v0, p1, p2}, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p1

    return p1
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 1915
    instance-of v0, p1, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

    if-nez v0, :cond_0

    .line 1916
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 1920
    :cond_0
    check-cast p1, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

    .line 1921
    invoke-virtual {p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 1922
    iput-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->lz:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

    .line 1923
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->requestLayout()V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 1928
    invoke-super {p0}, Landroid/widget/FrameLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 1929
    new-instance v1, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;

    invoke-direct {v1, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 1930
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v0

    iput v0, v1, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$SavedState;->scrollPosition:I

    return-object v1
.end method

.method protected onScrollChanged(IIII)V
    .locals 7

    .line 513
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onScrollChanged(IIII)V

    .line 515
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->lB:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$b;

    if-eqz v0, :cond_0

    .line 516
    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->lB:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$b;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-interface/range {v1 .. v6}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$b;->a(Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;IIII)V

    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1729
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 1731
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->findFocus()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 1739
    invoke-direct {p0, p1, p2, p4}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->isWithinDeltaOfScreen(Landroid/view/View;II)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1740
    iget-object p2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p1, p2}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 1741
    iget-object p2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p0, p1, p2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 1742
    iget-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I

    move-result p1

    .line 1743
    invoke-direct {p0, p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->doScrollY(I)V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public onStartNestedScroll(Landroid/view/View;Landroid/view/View;I)Z
    .locals 0

    and-int/lit8 p1, p3, 0x2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public onStopNestedScroll(Landroid/view/View;)V
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mParentHelper:Landroid/support/v4/view/NestedScrollingParentHelper;

    invoke-virtual {v0, p1}, Landroid/support/v4/view/NestedScrollingParentHelper;->onStopNestedScroll(Landroid/view/View;)V

    .line 315
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->stopNestedScroll()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 23

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    .line 761
    invoke-direct/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->initVelocityTrackerIfNotExists()V

    .line 763
    invoke-static/range {p1 .. p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v12

    .line 765
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v13, 0x0

    if-nez v0, :cond_0

    .line 768
    iput v13, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mNestedYOffset:I

    .line 770
    :cond_0
    iget v1, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mNestedYOffset:I

    int-to-float v1, v1

    const/4 v14, 0x0

    invoke-virtual {v12, v14, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    const/4 v1, -0x1

    const/4 v15, 0x1

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_5

    .line 904
    :pswitch_1
    invoke-direct/range {p0 .. p1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    .line 905
    iget v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    invoke-virtual {v11, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    invoke-virtual {v11, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastMotionY:I

    goto/16 :goto_5

    .line 898
    :pswitch_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 899
    invoke-virtual {v11, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastMotionY:I

    .line 900
    invoke-virtual {v11, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    goto/16 :goto_5

    .line 888
    :pswitch_3
    iget-boolean v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    if-eqz v0, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 889
    iget-object v2, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 890
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollRange()I

    move-result v8

    .line 889
    invoke-virtual/range {v2 .. v8}, Landroid/widget/OverScroller;->springBack(IIIIII)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 891
    invoke-static/range {p0 .. p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    .line 894
    :cond_1
    iput v1, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    .line 895
    invoke-direct/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->endDrag()V

    goto/16 :goto_5

    .line 799
    :pswitch_4
    iget v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    invoke-virtual {v11, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v9

    if-ne v9, v1, :cond_2

    const-string v0, "NestedScrollView"

    .line 801
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid pointerId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " in onTouchEvent"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 805
    :cond_2
    invoke-virtual {v11, v9}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v6, v0

    .line 806
    iget v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastMotionY:I

    sub-int v7, v0, v6

    const/4 v1, 0x0

    .line 807
    iget-object v3, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollConsumed:[I

    iget-object v4, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollOffset:[I

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move v2, v7

    invoke-virtual/range {v0 .. v5}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->dispatchNestedPreScroll(II[I[II)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 809
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollConsumed:[I

    aget v0, v0, v15

    sub-int/2addr v7, v0

    .line 810
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollOffset:[I

    aget v0, v0, v15

    int-to-float v0, v0

    invoke-virtual {v12, v14, v0}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 811
    iget v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mNestedYOffset:I

    iget-object v1, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollOffset:[I

    aget v1, v1, v15

    add-int/2addr v0, v1

    iput v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mNestedYOffset:I

    .line 813
    :cond_3
    iget-boolean v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    if-nez v0, :cond_6

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v1, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTouchSlop:I

    if-le v0, v1, :cond_6

    .line 814
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 816
    invoke-interface {v0, v15}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 818
    :cond_4
    iput-boolean v15, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    if-lez v7, :cond_5

    .line 820
    iget v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTouchSlop:I

    sub-int/2addr v7, v0

    goto :goto_0

    .line 822
    :cond_5
    iget v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTouchSlop:I

    add-int/2addr v7, v0

    :cond_6
    :goto_0
    move v8, v7

    .line 825
    iget-boolean v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    if-eqz v0, :cond_13

    .line 827
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollOffset:[I

    aget v0, v0, v15

    sub-int/2addr v6, v0

    iput v6, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastMotionY:I

    .line 829
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v16

    .line 830
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollRange()I

    move-result v7

    .line 831
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getOverScrollMode()I

    move-result v0

    if-eqz v0, :cond_8

    if-ne v0, v15, :cond_7

    if-lez v7, :cond_7

    goto :goto_1

    :cond_7
    const/16 v17, 0x0

    goto :goto_2

    :cond_8
    :goto_1
    const/16 v17, 0x1

    :goto_2
    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 837
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v4

    const/4 v5, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    move-object/from16 v0, p0

    move v2, v8

    move v6, v7

    move/from16 v21, v7

    move/from16 v7, v18

    move v14, v8

    move/from16 v8, v19

    move/from16 v22, v9

    move/from16 v9, v20

    invoke-virtual/range {v0 .. v9}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->overScrollByCompat(IIIIIIIIZ)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 838
    invoke-virtual {v10, v13}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->hasNestedScrollingParent(I)Z

    move-result v0

    if-nez v0, :cond_9

    .line 840
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 843
    :cond_9
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v0

    sub-int v2, v0, v16

    sub-int v4, v14, v2

    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 845
    iget-object v5, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollOffset:[I

    const/4 v6, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->dispatchNestedScroll(IIII[II)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 847
    iget v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastMotionY:I

    iget-object v1, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollOffset:[I

    aget v1, v1, v15

    sub-int/2addr v0, v1

    iput v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastMotionY:I

    .line 848
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollOffset:[I

    aget v0, v0, v15

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {v12, v1, v0}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 849
    iget v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mNestedYOffset:I

    iget-object v1, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScrollOffset:[I

    aget v1, v1, v15

    add-int/2addr v0, v1

    iput v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mNestedYOffset:I

    goto/16 :goto_5

    :cond_a
    if-eqz v17, :cond_13

    .line 851
    invoke-direct/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->ensureGlows()V

    add-int v0, v16, v14

    if-gez v0, :cond_b

    .line 854
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    int-to-float v1, v14

    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    move/from16 v2, v22

    .line 855
    invoke-virtual {v11, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 854
    invoke-static {v0, v1, v2}, Landroid/support/v4/widget/EdgeEffectCompat;->onPull(Landroid/widget/EdgeEffect;FF)V

    .line 856
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowBottom:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v0

    if-nez v0, :cond_c

    .line 857
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowBottom:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->onRelease()V

    goto :goto_3

    :cond_b
    move/from16 v1, v21

    move/from16 v2, v22

    if-le v0, v1, :cond_c

    .line 860
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowBottom:Landroid/widget/EdgeEffect;

    int-to-float v1, v14

    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    const/high16 v3, 0x3f800000    # 1.0f

    .line 861
    invoke-virtual {v11, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    .line 862
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v2, v4

    sub-float/2addr v3, v2

    .line 860
    invoke-static {v0, v1, v3}, Landroid/support/v4/widget/EdgeEffectCompat;->onPull(Landroid/widget/EdgeEffect;FF)V

    .line 863
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v0

    if-nez v0, :cond_c

    .line 864
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->onRelease()V

    .line 867
    :cond_c
    :goto_3
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    if-eqz v0, :cond_13

    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowTop:Landroid/widget/EdgeEffect;

    .line 868
    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mEdgeGlowBottom:Landroid/widget/EdgeEffect;

    invoke-virtual {v0}, Landroid/widget/EdgeEffect;->isFinished()Z

    move-result v0

    if-nez v0, :cond_13

    .line 869
    :cond_d
    invoke-static/range {p0 .. p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    goto/16 :goto_5

    .line 875
    :pswitch_5
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v2, 0x3e8

    .line 876
    iget v3, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mMaximumVelocity:I

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 877
    iget v2, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    invoke-virtual {v0, v2}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v0

    float-to-int v0, v0

    .line 878
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    iget v3, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mMinimumVelocity:I

    if-le v2, v3, :cond_e

    neg-int v0, v0

    .line 879
    invoke-direct {v10, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->flingWithNestedDispatch(I)V

    goto :goto_4

    .line 880
    :cond_e
    iget-object v2, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 881
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollRange()I

    move-result v8

    .line 880
    invoke-virtual/range {v2 .. v8}, Landroid/widget/OverScroller;->springBack(IIIIII)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 882
    invoke-static/range {p0 .. p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    .line 884
    :cond_f
    :goto_4
    iput v1, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    .line 885
    invoke-direct/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->endDrag()V

    goto :goto_5

    .line 774
    :pswitch_6
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_10

    return v13

    .line 777
    :cond_10
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v0

    xor-int/2addr v0, v15

    iput-boolean v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsBeingDragged:Z

    if-eqz v0, :cond_11

    .line 778
    invoke-virtual/range {p0 .. p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 780
    invoke-interface {v0, v15}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 788
    :cond_11
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_12

    .line 789
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 793
    :cond_12
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iput v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastMotionY:I

    .line 794
    invoke-virtual {v11, v13}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mActivePointerId:I

    const/4 v0, 0x2

    .line 795
    invoke-virtual {v10, v0, v13}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->startNestedScroll(II)Z

    .line 909
    :cond_13
    :goto_5
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_14

    .line 910
    iget-object v0, v10, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, v12}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 912
    :cond_14
    invoke-virtual {v12}, Landroid/view/MotionEvent;->recycle()V

    return v15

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

.method overScrollByCompat(IIIIIIIIZ)Z
    .locals 12

    move-object v0, p0

    .line 987
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getOverScrollMode()I

    move-result v1

    .line 989
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->computeHorizontalScrollRange()I

    move-result v2

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->computeHorizontalScrollExtent()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-le v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 991
    :goto_0
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->computeVerticalScrollRange()I

    move-result v3

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->computeVerticalScrollExtent()I

    move-result v6

    if-le v3, v6, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v1, :cond_3

    if-ne v1, v5, :cond_2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v2, 0x1

    :goto_3
    if-eqz v1, :cond_5

    if-ne v1, v5, :cond_4

    if-eqz v3, :cond_4

    goto :goto_4

    :cond_4
    const/4 v6, 0x0

    goto :goto_5

    :cond_5
    :goto_4
    const/4 v6, 0x1

    :goto_5
    add-int v1, p3, p1

    if-nez v2, :cond_6

    const/4 v7, 0x0

    goto :goto_6

    :cond_6
    move/from16 v7, p7

    :goto_6
    add-int v2, p4, p2

    if-nez v6, :cond_7

    const/4 v3, 0x0

    goto :goto_7

    :cond_7
    move/from16 v3, p8

    :goto_7
    neg-int v6, v7

    add-int v7, v7, p5

    neg-int v8, v3

    add-int v3, v3, p6

    if-le v1, v7, :cond_8

    move v6, v7

    :goto_8
    const/4 v1, 0x1

    goto :goto_9

    :cond_8
    if-ge v1, v6, :cond_9

    goto :goto_8

    :cond_9
    move v6, v1

    const/4 v1, 0x0

    :goto_9
    if-le v2, v3, :cond_a

    move v8, v3

    :goto_a
    const/4 v2, 0x1

    goto :goto_b

    :cond_a
    if-ge v2, v8, :cond_b

    goto :goto_a

    :cond_b
    move v8, v2

    const/4 v2, 0x0

    :goto_b
    if-eqz v2, :cond_c

    .line 1031
    invoke-virtual {p0, v5}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->hasNestedScrollingParent(I)Z

    move-result v3

    if-nez v3, :cond_c

    .line 1032
    iget-object v3, v0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollRange()I

    move-result v11

    move-object p1, v3

    move p2, v6

    move p3, v8

    move/from16 p4, v7

    move/from16 p5, v9

    move/from16 p6, v10

    move/from16 p7, v11

    invoke-virtual/range {p1 .. p7}, Landroid/widget/OverScroller;->springBack(IIIIII)Z

    .line 1035
    :cond_c
    invoke-virtual {p0, v6, v8, v1, v2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->onOverScrolled(IIZZ)V

    if-nez v1, :cond_d

    if-eqz v2, :cond_e

    :cond_d
    const/4 v4, 0x1

    :cond_e
    return v4
.end method

.method public pageScroll(I)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/16 v2, 0x82

    if-ne p1, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1145
    :goto_0
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v3

    if-eqz v2, :cond_1

    .line 1148
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v2

    add-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Rect;->top:I

    .line 1149
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_2

    sub-int/2addr v0, v1

    .line 1151
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1152
    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v3

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v2

    if-le v1, v2, :cond_2

    .line 1153
    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    sub-int/2addr v0, v3

    iput v0, v1, Landroid/graphics/Rect;->top:I

    goto :goto_1

    .line 1157
    :cond_1
    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 1158
    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    if-gez v1, :cond_2

    .line 1159
    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iput v0, v1, Landroid/graphics/Rect;->top:I

    .line 1162
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v3

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 1164
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mTempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    invoke-direct {p0, p1, v0, v1}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollAndFocus(III)Z

    move-result p1

    return p1
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 1626
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsLayoutDirty:Z

    if-nez v0, :cond_0

    .line 1627
    invoke-direct {p0, p2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollToChild(Landroid/view/View;)V

    goto :goto_0

    .line 1630
    :cond_0
    iput-object p2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildToScrollTo:Landroid/view/View;

    .line 1632
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z
    .locals 2

    .line 1675
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1676
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result p1

    sub-int/2addr v1, p1

    .line 1675
    invoke-virtual {p2, v0, v1}, Landroid/graphics/Rect;->offset(II)V

    .line 1678
    invoke-direct {p0, p2, p3}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollToChildRect(Landroid/graphics/Rect;Z)Z

    move-result p1

    return p1
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 643
    invoke-direct {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->recycleVelocityTracker()V

    .line 645
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->requestDisallowInterceptTouchEvent(Z)V

    return-void
.end method

.method public requestLayout()V
    .locals 1

    const/4 v0, 0x1

    .line 1683
    iput-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mIsLayoutDirty:Z

    .line 1684
    invoke-super {p0}, Landroid/widget/FrameLayout;->requestLayout()V

    return-void
.end method

.method public scrollTo(II)V
    .locals 3

    .line 1809
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 1810
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1811
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-static {p1, v1, v2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->clamp(III)I

    move-result p1

    .line 1812
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-static {p2, v1, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->clamp(III)I

    move-result p2

    .line 1813
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result v0

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v0

    if-eq p2, v0, :cond_1

    .line 1814
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->scrollTo(II)V

    :cond_1
    return-void
.end method

.method public setFillViewport(Z)V
    .locals 1

    .line 490
    iget-boolean v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mFillViewport:Z

    if-eq p1, v0, :cond_0

    .line 491
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mFillViewport:Z

    .line 492
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setNestedScrollingEnabled(Z)V
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-virtual {v0, p1}, Landroid/support/v4/view/NestedScrollingChildHelper;->setNestedScrollingEnabled(Z)V

    return-void
.end method

.method public setOnScrollChangeListener(Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$b;)V
    .locals 0
    .param p1    # Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$b;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 455
    iput-object p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->lB:Lcom/aleaf/eleastictyview/AbsorbNestedScrollView$b;

    return-void
.end method

.method public setSmoothScrollingEnabled(Z)V
    .locals 0

    .line 508
    iput-boolean p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mSmoothScrollingEnabled:Z

    return-void
.end method

.method public shouldDelayChildPressedState()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final smoothScrollBy(II)V
    .locals 5

    .line 1335
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1339
    :cond_0
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastScroll:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xfa

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 1341
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getHeight()I

    move-result p1

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingBottom()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getPaddingTop()I

    move-result v0

    sub-int/2addr p1, v0

    const/4 v0, 0x0

    .line 1342
    invoke-virtual {p0, v0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v1, p1

    .line 1343
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1344
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v1

    add-int/2addr p2, v1

    .line 1345
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sub-int/2addr p1, v1

    .line 1347
    iget-object p2, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result v2

    invoke-virtual {p2, v2, v1, v0, p1}, Landroid/widget/OverScroller;->startScroll(IIII)V

    .line 1348
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    goto :goto_0

    .line 1350
    :cond_1
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1351
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 1353
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->scrollBy(II)V

    .line 1355
    :goto_0
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mLastScroll:J

    return-void
.end method

.method public final smoothScrollTo(II)V
    .locals 1

    .line 1365
    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollX()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->getScrollY()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->smoothScrollBy(II)V

    return-void
.end method

.method public startNestedScroll(I)Z
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-virtual {v0, p1}, Landroid/support/v4/view/NestedScrollingChildHelper;->startNestedScroll(I)Z

    move-result p1

    return p1
.end method

.method public startNestedScroll(II)Z
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-virtual {v0, p1, p2}, Landroid/support/v4/view/NestedScrollingChildHelper;->startNestedScroll(II)Z

    move-result p1

    return p1
.end method

.method public stopNestedScroll()V
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-virtual {v0}, Landroid/support/v4/view/NestedScrollingChildHelper;->stopNestedScroll()V

    return-void
.end method

.method public stopNestedScroll(I)V
    .locals 1

    .line 251
    iget-object v0, p0, Lcom/aleaf/eleastictyview/AbsorbNestedScrollView;->mChildHelper:Landroid/support/v4/view/NestedScrollingChildHelper;

    invoke-virtual {v0, p1}, Landroid/support/v4/view/NestedScrollingChildHelper;->stopNestedScroll(I)V

    return-void
.end method
