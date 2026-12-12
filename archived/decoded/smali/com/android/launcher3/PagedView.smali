.class public abstract Lcom/android/launcher3/PagedView;
.super Landroid/view/ViewGroup;
.source "PagedView.java"

# interfaces
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/PagedView$SavedState;,
        Lcom/android/launcher3/PagedView$a;,
        Lcom/android/launcher3/PagedView$LayoutParams;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final FA:I = 0x10e

.field private static final FB:F = 0.33f

.field private static final FC:F = 0.5f

.field private static final FD:F = 1.0f

.field private static final FE:I = 0x1f4

.field private static final FF:I = 0x5dc

.field public static final FG:I = -0x3e9

.field protected static final Fw:I = -0x1

.field private static final Fx:I = 0x19

.field public static final Fy:I = 0x2ee

.field protected static final Fz:I = 0x3b6

.field private static final GD:I = 0x2

.field private static final GG:Landroid/graphics/Matrix;

.field private static final GH:[F

.field public static final GI:Z = false

.field protected static final Ge:I = 0x0

.field protected static final Gf:I = 0x1

.field protected static final Gg:I = 0x2

.field protected static final Gh:I = 0x3

.field protected static final Gi:I = 0x4

.field private static Gt:I = 0xc8

.field static Gu:I = 0x12c

.field private static Gv:I = 0x50

.field protected static final INVALID_POINTER:I = -0x1

.field private static final MIN_FLING_VELOCITY:I = 0xfa

.field private static final TAG:Ljava/lang/String; = "PagedView"

.field private static final py:Landroid/graphics/Rect;


# instance fields
.field private FH:Z

.field private FI:I

.field private FJ:I

.field protected FK:I

.field protected FL:I

.field private FM:I

.field protected FN:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private FO:I

.field protected FP:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field protected FQ:I

.field protected FR:Lcom/android/launcher3/ak;

.field private FS:Landroid/view/animation/Interpolator;

.field FT:I

.field private FU:F

.field private FV:F

.field private FW:F

.field private FX:F

.field private FY:F

.field private FZ:F

.field GA:I

.field private GB:Z

.field private GC:Z

.field private GE:I

.field private GF:Ljava/lang/Runnable;

.field protected final GJ:[I

.field protected GK:Z

.field private GL:F

.field private GM:I

.field private GN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/as$a;",
            ">;"
        }
    .end annotation
.end field

.field private GO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/as$b;",
            ">;"
        }
    .end annotation
.end field

.field private GP:Lcom/android/launcher3/as$b;

.field private GQ:Z

.field private Ga:F

.field private Gb:F

.field protected Gc:Z

.field private Gd:[I

.field protected Gj:I

.field protected Gk:Z

.field protected Gl:[I

.field protected Gm:Z

.field protected Gn:Z

.field protected Go:I

.field protected Gp:I

.field Gq:I

.field protected Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

.field private Gs:Landroid/graphics/Rect;
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private Gw:F

.field private Gx:Z

.field Gy:Landroid/view/View;

.field private Gz:Ljava/lang/Runnable;

.field protected mActivePointerId:I

.field protected mFirstLayout:Z

.field protected final mIsRtl:Z

.field private mLastMotionX:F

.field private mLastMotionY:F

.field protected mLongClickListener:Landroid/view/View$OnLongClickListener;

.field private mMaximumVelocity:I

.field protected mMinFlingVelocity:I

.field protected mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field protected final wg:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 191
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Lcom/android/launcher3/PagedView;->GG:Landroid/graphics/Matrix;

    const/4 v0, 0x2

    .line 192
    new-array v0, v0, [F

    sput-object v0, Lcom/android/launcher3/PagedView;->GH:[F

    .line 193
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/android/launcher3/PagedView;->py:Landroid/graphics/Rect;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 211
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/PagedView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 215
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/PagedView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4

    .line 219
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 92
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->FH:Z

    const/4 v1, -0x1

    .line 93
    iput v1, p0, Lcom/android/launcher3/PagedView;->FI:I

    .line 94
    iput v1, p0, Lcom/android/launcher3/PagedView;->FJ:I

    const/4 v2, 0x1

    .line 100
    iput-boolean v2, p0, Lcom/android/launcher3/PagedView;->mFirstLayout:Z

    .line 107
    iput v1, p0, Lcom/android/launcher3/PagedView;->FP:I

    .line 113
    iput v0, p0, Lcom/android/launcher3/PagedView;->FT:I

    .line 136
    iput v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    .line 142
    iput-boolean v2, p0, Lcom/android/launcher3/PagedView;->Gk:Z

    const/4 v2, 0x2

    .line 143
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    .line 147
    iput v1, p0, Lcom/android/launcher3/PagedView;->mActivePointerId:I

    .line 149
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gm:Z

    .line 151
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gn:Z

    .line 165
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    iput-object v3, p0, Lcom/android/launcher3/PagedView;->Gs:Landroid/graphics/Rect;

    const/high16 v3, 0x3f800000    # 1.0f

    .line 175
    iput v3, p0, Lcom/android/launcher3/PagedView;->Gw:F

    .line 176
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gx:Z

    .line 179
    iput v1, p0, Lcom/android/launcher3/PagedView;->GA:I

    .line 181
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->GB:Z

    .line 195
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    iput-object v3, p0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    .line 199
    new-array v2, v2, [I

    iput-object v2, p0, Lcom/android/launcher3/PagedView;->GJ:[I

    .line 204
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/launcher3/PagedView;->GN:Ljava/util/List;

    .line 205
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/launcher3/PagedView;->GO:Ljava/util/List;

    const/4 v2, 0x0

    .line 206
    iput-object v2, p0, Lcom/android/launcher3/PagedView;->GP:Lcom/android/launcher3/as$b;

    .line 207
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->GQ:Z

    .line 221
    sget-object v2, Lcom/android/launcher3/ba$s;->PagedView:[I

    invoke-virtual {p1, p2, v2, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 223
    sget p2, Lcom/android/launcher3/ba$s;->PagedView_pageIndicator:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/android/launcher3/PagedView;->Gq:I

    .line 224
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 226
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->setHapticFeedbackEnabled(Z)V

    .line 227
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    .line 228
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->init()V

    return-void
.end method

.method private a(Landroid/view/View;FF)[F
    .locals 3

    .line 266
    sget-object v0, Lcom/android/launcher3/PagedView;->GH:[F

    const/4 v1, 0x0

    aput p2, v0, v1

    .line 267
    sget-object p2, Lcom/android/launcher3/PagedView;->GH:[F

    const/4 v0, 0x1

    aput p3, p2, v0

    .line 268
    invoke-virtual {p1}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p2

    sget-object p3, Lcom/android/launcher3/PagedView;->GH:[F

    invoke-virtual {p2, p3}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 269
    sget-object p2, Lcom/android/launcher3/PagedView;->GH:[F

    aget p3, p2, v1

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr p3, v2

    aput p3, p2, v1

    .line 270
    sget-object p2, Lcom/android/launcher3/PagedView;->GH:[F

    aget p3, p2, v0

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr p3, p1

    aput p3, p2, v0

    .line 271
    sget-object p1, Lcom/android/launcher3/PagedView;->GH:[F

    return-object p1
.end method

.method private aj(I)I
    .locals 4

    .line 401
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->FH:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 402
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->a([I)V

    .line 403
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v0, v0, v2

    iget-object v3, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v3, v3, v1

    .line 404
    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 403
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 407
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-static {p1, v2, v0}, Lcom/android/launcher3/bf;->c(III)I

    move-result p1

    return p1
.end method

.method private an(Z)V
    .locals 1

    .line 381
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v0}, Lcom/android/launcher3/ak;->abortAnimation()V

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    .line 385
    iput p1, p0, Lcom/android/launcher3/PagedView;->FP:I

    :cond_0
    return-void
.end method

.method private ao(Z)V
    .locals 2

    .line 390
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ak;->forceFinished(Z)V

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    .line 394
    iput p1, p0, Lcom/android/launcher3/PagedView;->FP:I

    :cond_0
    return-void
.end method

.method private aq(I)I
    .locals 7

    .line 1833
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportOffsetX()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    add-int/2addr v0, p1

    .line 1836
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result p1

    const v1, 0x7fffffff

    const/4 v2, -0x1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_1

    .line 1838
    invoke-virtual {p0, v3}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v4

    .line 1839
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    .line 1840
    div-int/lit8 v4, v4, 0x2

    .line 1841
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportOffsetX()I

    move-result v5

    invoke-virtual {p0, v3}, Lcom/android/launcher3/PagedView;->al(I)I

    move-result v6

    add-int/2addr v5, v6

    add-int/2addr v5, v4

    sub-int/2addr v5, v0

    .line 1842
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-ge v4, v1, :cond_0

    move v2, v3

    move v1, v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private b(Landroid/view/View;FF)[F
    .locals 2

    .line 274
    sget-object v0, Lcom/android/launcher3/PagedView;->GH:[F

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr p2, v1

    const/4 v1, 0x0

    aput p2, v0, v1

    .line 275
    sget-object p2, Lcom/android/launcher3/PagedView;->GH:[F

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p3, v0

    const/4 v0, 0x1

    aput p3, p2, v0

    .line 276
    invoke-virtual {p1}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p1

    sget-object p2, Lcom/android/launcher3/PagedView;->GG:Landroid/graphics/Matrix;

    invoke-virtual {p1, p2}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    .line 277
    sget-object p1, Lcom/android/launcher3/PagedView;->GG:Landroid/graphics/Matrix;

    sget-object p2, Lcom/android/launcher3/PagedView;->GH:[F

    invoke-virtual {p1, p2}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 278
    sget-object p1, Lcom/android/launcher3/PagedView;->GH:[F

    return-object p1
.end method

.method private c(Lcom/android/launcher3/as$b;)V
    .locals 2

    if-eqz p1, :cond_2

    .line 2410
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GP:Lcom/android/launcher3/as$b;

    if-eq v0, p1, :cond_1

    .line 2411
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GP:Lcom/android/launcher3/as$b;

    if-eqz v0, :cond_0

    .line 2412
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GP:Lcom/android/launcher3/as$b;

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-interface {v0, v1}, Lcom/android/launcher3/as$b;->r(Landroid/view/View;)V

    .line 2414
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-interface {p1, v0}, Lcom/android/launcher3/as$b;->p(Landroid/view/View;)V

    .line 2416
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-interface {p1, v0}, Lcom/android/launcher3/as$b;->q(Landroid/view/View;)V

    goto :goto_0

    .line 2418
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GP:Lcom/android/launcher3/as$b;

    if-eqz v0, :cond_3

    .line 2419
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GP:Lcom/android/launcher3/as$b;

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-interface {v0, v1}, Lcom/android/launcher3/as$b;->r(Landroid/view/View;)V

    .line 2422
    :cond_3
    :goto_0
    iput-object p1, p0, Lcom/android/launcher3/PagedView;->GP:Lcom/android/launcher3/as$b;

    return-void
.end method

.method private distanceInfluenceForSnapDuration(F)F
    .locals 4

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr p1, v0

    float-to-double v0, p1

    const-wide v2, 0x3fde28c7460698c7L    # 0.4712389167638204

    .line 1893
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-float p1, v0

    float-to-double v0, p1

    .line 1894
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method private getNearestHoverOverPageIndex()I
    .locals 7

    .line 1423
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 1424
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    .line 1425
    invoke-virtual {v1}, Landroid/view/View;->getTranslationX()F

    move-result v1

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 1426
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/PagedView;->a([I)V

    const v1, 0x7fffffff

    .line 1428
    iget-object v2, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {p0, v2}, Lcom/android/launcher3/PagedView;->indexOfChild(Landroid/view/View;)I

    move-result v2

    .line 1429
    iget-object v3, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    :goto_0
    iget-object v4, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    if-gt v3, v4, :cond_1

    .line 1430
    invoke-virtual {p0, v3}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v4

    .line 1431
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v5

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    sub-int v5, v0, v5

    .line 1432
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    .line 1433
    invoke-virtual {p0, v4}, Lcom/android/launcher3/PagedView;->w(Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_0

    if-ge v5, v1, :cond_0

    move v2, v3

    move v1, v5

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    const/4 v0, -0x1

    return v0
.end method

.method private i(Landroid/view/MotionEvent;)V
    .locals 1

    .line 1786
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 1787
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/PagedView;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 1789
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    return-void
.end method

.method private lE()V
    .locals 2

    .line 563
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "accessibility"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 564
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 565
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getNextPage()I

    move-result v1

    if-eq v0, v1, :cond_0

    const/16 v0, 0x1000

    .line 567
    invoke-static {v0}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v0

    const/4 v1, 0x1

    .line 568
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityEvent;->setScrollable(Z)V

    .line 569
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollX()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityEvent;->setScrollX(I)V

    .line 570
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollY()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityEvent;->setScrollY(I)V

    .line 571
    iget v1, p0, Lcom/android/launcher3/PagedView;->FQ:I

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollX(I)V

    const/4 v1, 0x0

    .line 572
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollY(I)V

    .line 574
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->sendAccessibilityEventUnchecked(Landroid/view/accessibility/AccessibilityEvent;)V

    :cond_0
    return-void
.end method

.method private lJ()V
    .locals 1

    .line 962
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 963
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->aq(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->GQ:Z

    if-eqz v0, :cond_1

    .line 964
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual {v0}, Lcom/android/launcher3/pageindicators/PageIndicator;->sa()V

    :cond_1
    return-void
.end method

.method private lO()V
    .locals 1

    .line 1731
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->releaseVelocityTracker()V

    .line 1732
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lX()V

    const/4 v0, 0x0

    .line 1733
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gc:Z

    .line 1734
    iput v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    const/4 v0, -0x1

    .line 1735
    iput v0, p0, Lcom/android/launcher3/PagedView;->mActivePointerId:I

    return-void
.end method

.method private lT()V
    .locals 3

    .line 2059
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 2060
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    new-instance v1, Ldef/gn;

    invoke-direct {v1}, Ldef/gn;-><init>()V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 2062
    invoke-virtual {v1, v2}, Ldef/gn;->P(F)Ldef/gn;

    move-result-object v1

    const/4 v2, 0x0

    .line 2063
    invoke-virtual {v1, v2}, Ldef/gn;->L(F)Ldef/gn;

    move-result-object v1

    .line 2064
    invoke-virtual {v1, v2}, Ldef/gn;->M(F)Ldef/gn;

    move-result-object v1

    .line 2065
    invoke-virtual {v1}, Ldef/gn;->oC()[Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    .line 2060
    invoke-static {v0, v1}, Lcom/android/launcher3/ac;->a(Landroid/view/View;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    sget v1, Lcom/android/launcher3/PagedView;->Gt:I

    int-to-long v1, v1

    .line 2066
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 2067
    new-instance v1, Lcom/android/launcher3/PagedView$3;

    invoke-direct {v1, p0}, Lcom/android/launcher3/PagedView$3;-><init>(Lcom/android/launcher3/PagedView;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2073
    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    :cond_0
    return-void
.end method

.method private lY()V
    .locals 5

    .line 2303
    iget v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    .line 2304
    iget v1, p0, Lcom/android/launcher3/PagedView;->FP:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, -0x1

    if-ne v1, v4, :cond_0

    if-nez v0, :cond_0

    .line 2305
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GJ:[I

    iget v1, p0, Lcom/android/launcher3/PagedView;->FN:I

    aput v1, v0, v2

    .line 2306
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GJ:[I

    iget v1, p0, Lcom/android/launcher3/PagedView;->FN:I

    aput v1, v0, v3

    goto :goto_0

    .line 2308
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    .line 2309
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->C(F)I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    .line 2311
    iget-object v4, p0, Lcom/android/launcher3/PagedView;->GJ:[I

    aput v0, v4, v2

    .line 2312
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GJ:[I

    aput v1, v0, v3

    :goto_0
    return-void
.end method

.method private lw()V
    .locals 3

    .line 282
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 283
    iget v0, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    iget v1, p0, Lcom/android/launcher3/PagedView;->FW:F

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollX()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/android/launcher3/PagedView;->FY:F

    sub-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/android/launcher3/PagedView;->FZ:F

    iget-object v2, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    .line 284
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 285
    iget v1, p0, Lcom/android/launcher3/PagedView;->mLastMotionY:F

    iget v2, p0, Lcom/android/launcher3/PagedView;->FX:F

    sub-float/2addr v1, v2

    .line 286
    iget-object v2, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 287
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 291
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->mb()V

    :cond_0
    return-void
.end method

.method private ly()V
    .locals 2

    .line 440
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    if-eqz v0, :cond_0

    .line 441
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageIndicatorDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/pageindicators/PageIndicator;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 442
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->aq(Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 443
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getNextPage()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/pageindicators/PageIndicator;->setActiveMarker(I)V

    :cond_0
    return-void
.end method

.method private mb()V
    .locals 1

    .line 2381
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 2384
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->z(Landroid/view/View;)Lcom/android/launcher3/as$b;

    move-result-object v0

    .line 2385
    invoke-direct {p0, v0}, Lcom/android/launcher3/PagedView;->c(Lcom/android/launcher3/as$b;)V

    return-void
.end method

.method private mc()Z
    .locals 2

    .line 2389
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2392
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GP:Lcom/android/launcher3/as$b;

    if-nez v0, :cond_1

    return v1

    .line 2395
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GP:Lcom/android/launcher3/as$b;

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-interface {v0, v1}, Lcom/android/launcher3/as$b;->o(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    .locals 3

    .line 1801
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const v1, 0xff00

    and-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x8

    .line 1803
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 1804
    iget v2, p0, Lcom/android/launcher3/PagedView;->mActivePointerId:I

    if-ne v1, v2, :cond_1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1809
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iput v1, p0, Lcom/android/launcher3/PagedView;->FW:F

    iput v1, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    .line 1810
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    iput v1, p0, Lcom/android/launcher3/PagedView;->mLastMotionY:F

    const/4 v1, 0x0

    .line 1811
    iput v1, p0, Lcom/android/launcher3/PagedView;->Ga:F

    .line 1812
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/PagedView;->mActivePointerId:I

    .line 1813
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_1

    .line 1814
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->clear()V

    :cond_1
    return-void
.end method

.method private releaseVelocityTracker()V
    .locals 1

    .line 1793
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 1794
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 1795
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 1796
    iput-object v0, p0, Lcom/android/launcher3/PagedView;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method private s(II)Z
    .locals 5

    .line 1156
    sget-object v0, Lcom/android/launcher3/PagedView;->py:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gs:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/android/launcher3/PagedView;->Gs:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/android/launcher3/PagedView;->Gs:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget-object v3, p0, Lcom/android/launcher3/PagedView;->Gs:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    iget-object v4, p0, Lcom/android/launcher3/PagedView;->Gs:Landroid/graphics/Rect;

    .line 1157
    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/android/launcher3/PagedView;->Gs:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    .line 1156
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 1158
    sget-object v0, Lcom/android/launcher3/PagedView;->py:Landroid/graphics/Rect;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    return p1
.end method

.method private setEnableFreeScroll(Z)V
    .locals 4

    .line 1400
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->FH:Z

    .line 1401
    iput-boolean p1, p0, Lcom/android/launcher3/PagedView;->FH:Z

    .line 1403
    iget-boolean v1, p0, Lcom/android/launcher3/PagedView;->FH:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 1404
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lN()V

    .line 1405
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->a([I)V

    .line 1406
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPage()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    const/4 v3, 0x0

    aget v1, v1, v3

    if-ge v0, v1, :cond_0

    .line 1407
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v0, v0, v3

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->setCurrentPage(I)V

    goto :goto_0

    .line 1408
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPage()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v1, v1, v2

    if-le v0, v1, :cond_2

    .line 1409
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->setCurrentPage(I)V

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 1412
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getNextPage()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ar(I)V

    :cond_2
    :goto_0
    xor-int/2addr p1, v2

    .line 1415
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->setEnableOverscroll(Z)V

    return-void
.end method


# virtual methods
.method protected A(F)V
    .locals 0

    .line 1373
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->w(F)V

    return-void
.end method

.method protected B(F)V
    .locals 0

    return-void
.end method

.method protected C(F)I
    .locals 5

    .line 2318
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gd:[I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2322
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gd:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    .line 2323
    iget-object v2, p0, Lcom/android/launcher3/PagedView;->Gd:[I

    aget v2, v2, v0

    int-to-float v2, v2

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_1

    move v1, v0

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    .line 2329
    iget-object v3, p0, Lcom/android/launcher3/PagedView;->Gd:[I

    aget v3, v3, v2

    int-to-float v3, v3

    cmpl-float v3, p1, v3

    if-ltz v3, :cond_3

    iget-object v3, p0, Lcom/android/launcher3/PagedView;->Gd:[I

    add-int/lit8 v4, v2, 0x1

    aget v3, v3, v4

    int-to-float v3, v3

    cmpg-float v3, p1, v3

    if-gez v3, :cond_3

    move v1, v2

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return v1
.end method

.method protected a(ILandroid/view/View;I)F
    .locals 3

    .line 1307
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 1309
    invoke-virtual {p0, p3}, Lcom/android/launcher3/PagedView;->am(I)I

    move-result v1

    add-int/2addr v1, v0

    sub-int/2addr p1, v1

    .line 1310
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v0

    add-int/lit8 v1, p3, 0x1

    if-gez p1, :cond_0

    .line 1315
    iget-boolean v2, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz v2, :cond_1

    :cond_0
    if-lez p1, :cond_2

    iget-boolean v2, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz v2, :cond_2

    :cond_1
    add-int/lit8 v1, p3, -0x1

    :cond_2
    if-ltz v1, :cond_4

    add-int/lit8 v0, v0, -0x1

    if-le v1, v0, :cond_3

    goto :goto_0

    .line 1322
    :cond_3
    invoke-virtual {p0, v1}, Lcom/android/launcher3/PagedView;->am(I)I

    move-result p2

    invoke-virtual {p0, p3}, Lcom/android/launcher3/PagedView;->am(I)I

    move-result p3

    sub-int/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    goto :goto_1

    .line 1320
    :cond_4
    :goto_0
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    iget p3, p0, Lcom/android/launcher3/PagedView;->FT:I

    add-int/2addr p2, p3

    :goto_1
    int-to-float p1, p1

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    mul-float p2, p2, p3

    div-float/2addr p1, p2

    .line 1326
    invoke-static {p1, p3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 p2, -0x40800000    # -1.0f

    .line 1327
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method protected a(IIIZLandroid/animation/TimeInterpolator;)V
    .locals 7

    .line 1962
    invoke-direct {p0, p1}, Lcom/android/launcher3/PagedView;->aj(I)I

    move-result p1

    .line 1963
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getNextPage()I

    move-result v0

    .line 1965
    iput p1, p0, Lcom/android/launcher3/PagedView;->FP:I

    .line 1967
    invoke-virtual {p0, p3}, Lcom/android/launcher3/PagedView;->awakenScrollBars(I)Z

    const/4 p1, 0x0

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    goto :goto_0

    :cond_0
    if-nez p3, :cond_1

    .line 1971
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p3

    :cond_1
    :goto_0
    if-eqz p3, :cond_2

    .line 1975
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lz()V

    .line 1978
    :cond_2
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v1}, Lcom/android/launcher3/ak;->isFinished()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1979
    invoke-direct {p0, p1}, Lcom/android/launcher3/PagedView;->an(Z)V

    :cond_3
    if-eqz p5, :cond_4

    .line 1983
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {p1, p5}, Lcom/android/launcher3/ak;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_1

    .line 1985
    :cond_4
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->FS:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v1}, Lcom/android/launcher3/ak;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1988
    :goto_1
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lZ()Z

    move-result p1

    if-eqz p1, :cond_5

    if-nez p5, :cond_5

    .line 1989
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->ma()V

    .line 1990
    iget p1, p0, Lcom/android/launcher3/PagedView;->GM:I

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    :cond_5
    move v6, p3

    .line 1993
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getUnboundedScrollX()I

    move-result v2

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v4, p2

    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/ak;->startScroll(IIIII)V

    .line 1995
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->ly()V

    if-nez p4, :cond_6

    .line 1997
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->at(I)V

    :cond_6
    if-eqz p4, :cond_7

    .line 2002
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->computeScroll()V

    .line 2003
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lA()V

    .line 2006
    :cond_7
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->invalidate()V

    return-void
.end method

.method protected a(IILandroid/animation/TimeInterpolator;)V
    .locals 1

    const/4 v0, 0x0

    .line 1944
    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/android/launcher3/PagedView;->a(IIZLandroid/animation/TimeInterpolator;)V

    return-void
.end method

.method protected a(IIZLandroid/animation/TimeInterpolator;)V
    .locals 6

    .line 1949
    invoke-direct {p0, p1}, Lcom/android/launcher3/PagedView;->aj(I)I

    move-result v1

    .line 1951
    invoke-virtual {p0, v1}, Lcom/android/launcher3/PagedView;->am(I)I

    move-result p1

    .line 1952
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getUnboundedScrollX()I

    move-result v0

    sub-int v2, p1, v0

    move-object v0, p0

    move v3, p2

    move v4, p3

    move-object v5, p4

    .line 1953
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/PagedView;->a(IIIZLandroid/animation/TimeInterpolator;)V

    return-void
.end method

.method protected a(Landroid/view/MotionEvent;F)V
    .locals 2

    .line 1270
    iget v0, p0, Lcom/android/launcher3/PagedView;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 1274
    :cond_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    .line 1275
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    float-to-int v0, v1

    float-to-int p1, p1

    .line 1276
    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/PagedView;->s(II)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 1278
    :cond_1
    iget p1, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    sub-float p1, v1, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-int p1, p1

    .line 1280
    iget v0, p0, Lcom/android/launcher3/PagedView;->mTouchSlop:I

    int-to-float v0, v0

    mul-float p2, p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/4 v0, 0x1

    if-le p1, p2, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    .line 1285
    iput v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    .line 1286
    iget p1, p0, Lcom/android/launcher3/PagedView;->Gb:F

    iget p2, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    sub-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    add-float/2addr p1, p2

    iput p1, p0, Lcom/android/launcher3/PagedView;->Gb:F

    .line 1287
    iput v1, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    const/4 p1, 0x0

    .line 1288
    iput p1, p0, Lcom/android/launcher3/PagedView;->Ga:F

    .line 1289
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->kq()V

    .line 1290
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lz()V

    .line 1292
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->requestDisallowInterceptTouchEvent(Z)V

    :cond_3
    return-void
.end method

.method public a(Lcom/android/launcher3/as$a;)V
    .locals 1
    .param p1    # Lcom/android/launcher3/as$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 2361
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GN:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2362
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GN:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public a(Lcom/android/launcher3/as$b;)V
    .locals 1
    .param p1    # Lcom/android/launcher3/as$b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 2371
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GO:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2372
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GO:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method protected a([I)V
    .locals 3

    const/4 v0, 0x0

    .line 1009
    aput v0, p1, v0

    .line 1010
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p1, v2

    return-void
.end method

.method public addFocusables(Ljava/util/ArrayList;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;II)V"
        }
    .end annotation

    .line 1067
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getDescendantFocusability()I

    move-result v0

    const/high16 v1, 0x60000

    if-ne v0, v1, :cond_0

    return-void

    .line 1072
    :cond_0
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    if-ltz v0, :cond_2

    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 1073
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    const/16 v0, 0x11

    if-ne p2, v0, :cond_1

    .line 1076
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    if-lez v0, :cond_2

    .line 1077
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x42

    if-ne p2, v0, :cond_2

    .line 1080
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_2

    .line 1081
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    :cond_2
    :goto_0
    return-void
.end method

.method public ah(I)Landroid/view/View;
    .locals 0

    .line 357
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method protected ai(I)I
    .locals 0

    return p1
.end method

.method protected ak(I)V
    .locals 0

    .line 435
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->ly()V

    return-void
.end method

.method protected al(I)I
    .locals 1

    if-ltz p1, :cond_1

    .line 1001
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 1003
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportOffsetX()I

    move-result v0

    sub-int/2addr p1, v0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public am(I)I
    .locals 1

    .line 1332
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gd:[I

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gd:[I

    array-length v0, v0

    if-ge p1, v0, :cond_1

    if-gez p1, :cond_0

    goto :goto_0

    .line 1335
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gd:[I

    aget p1, v0, p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public an(I)I
    .locals 3

    .line 1342
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gd:[I

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gd:[I

    array-length v0, v0

    if-ge p1, v0, :cond_3

    if-gez p1, :cond_0

    goto :goto_1

    .line 1345
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1348
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/PagedView$LayoutParams;

    .line 1349
    iget-boolean v2, v2, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    if-nez v2, :cond_2

    .line 1350
    iget-boolean v1, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPaddingRight()I

    move-result v1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPaddingLeft()I

    move-result v1

    .line 1353
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/android/launcher3/PagedView;->Gd:[I

    aget p1, v2, p1

    add-int/2addr p1, v1

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportOffsetX()I

    move-result v1

    add-int/2addr p1, v1

    .line 1354
    invoke-virtual {v0}, Landroid/view/View;->getX()F

    move-result v0

    int-to-float p1, p1

    sub-float/2addr v0, p1

    float-to-int p1, v0

    return p1

    :cond_3
    :goto_1
    return v1
.end method

.method protected ao(I)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method protected ap(I)Z
    .locals 1

    .line 1727
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v0, p0, Lcom/android/launcher3/PagedView;->FK:I

    if-le p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected ap(Z)Z
    .locals 4

    .line 585
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v0}, Lcom/android/launcher3/ak;->computeScrollOffset()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 587
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getUnboundedScrollX()I

    move-result v0

    iget-object v2, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v2}, Lcom/android/launcher3/ak;->getCurrX()I

    move-result v2

    if-ne v0, v2, :cond_0

    .line 588
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollY()I

    move-result v0

    iget-object v2, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v2}, Lcom/android/launcher3/ak;->getCurrY()I

    move-result v2

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/android/launcher3/PagedView;->Go:I

    iget-object v2, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    .line 589
    invoke-virtual {v2}, Lcom/android/launcher3/ak;->getCurrX()I

    move-result v2

    if-eq v0, v2, :cond_2

    .line 590
    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->FH:Z

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScaleX()F

    move-result v0

    goto :goto_0

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    .line 591
    :goto_0
    iget-object v3, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v3}, Lcom/android/launcher3/ak;->getCurrX()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v0

    mul-float v3, v3, v2

    float-to-int v0, v3

    .line 592
    iget-object v2, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v2}, Lcom/android/launcher3/ak;->getCurrY()I

    move-result v2

    invoke-virtual {p0, v0, v2}, Lcom/android/launcher3/PagedView;->scrollTo(II)V

    :cond_2
    if-eqz p1, :cond_3

    .line 595
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->invalidate()V

    :cond_3
    return v1

    .line 598
    :cond_4
    iget v0, p0, Lcom/android/launcher3/PagedView;->FP:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_7

    if-eqz p1, :cond_7

    .line 599
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lE()V

    .line 601
    iget p1, p0, Lcom/android/launcher3/PagedView;->FN:I

    .line 602
    iget v0, p0, Lcom/android/launcher3/PagedView;->FP:I

    invoke-direct {p0, v0}, Lcom/android/launcher3/PagedView;->aj(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    .line 603
    iput v2, p0, Lcom/android/launcher3/PagedView;->FP:I

    .line 604
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ak(I)V

    .line 608
    iget p1, p0, Lcom/android/launcher3/PagedView;->Gj:I

    if-nez p1, :cond_5

    .line 609
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lA()V

    .line 612
    :cond_5
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lV()V

    .line 614
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "accessibility"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityManager;

    .line 615
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 617
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPageDescription()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_6
    return v1

    :cond_7
    const/4 p1, 0x0

    return p1
.end method

.method protected aq(Z)Z
    .locals 2

    .line 2137
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->GC:Z

    if-eqz p1, :cond_1

    .line 2139
    iget p1, p0, Lcom/android/launcher3/PagedView;->Gj:I

    const/4 v1, 0x4

    if-ne p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    and-int/2addr v0, p1

    :cond_1
    return v0
.end method

.method public ar(I)V
    .locals 1

    const/16 v0, 0x2ee

    .line 1932
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/PagedView;->u(II)V

    return-void
.end method

.method public as(I)V
    .locals 3

    const/16 v0, 0x2ee

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1936
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/launcher3/PagedView;->a(IIZLandroid/animation/TimeInterpolator;)V

    return-void
.end method

.method protected at(I)V
    .locals 0

    return-void
.end method

.method public b(Landroid/util/AttributeSet;)Lcom/android/launcher3/PagedView$LayoutParams;
    .locals 2

    .line 655
    new-instance v0, Lcom/android/launcher3/PagedView$LayoutParams;

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/android/launcher3/PagedView$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected b(III)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    .line 1957
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/PagedView;->a(IIIZLandroid/animation/TimeInterpolator;)V

    return-void
.end method

.method public b(Lcom/android/launcher3/as$a;)V
    .locals 1
    .param p1    # Lcom/android/launcher3/as$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 2367
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GN:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/android/launcher3/as$b;)V
    .locals 1
    .param p1    # Lcom/android/launcher3/as$b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 2377
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GO:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 670
    instance-of p1, p1, Lcom/android/launcher3/PagedView$LayoutParams;

    return p1
.end method

.method public computeScroll()V
    .locals 0

    .line 626
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lF()Z

    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 2260
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lY()V

    .line 2261
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public dispatchUnhandledMove(Landroid/view/View;I)Z
    .locals 3

    .line 1040
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->dispatchUnhandledMove(Landroid/view/View;I)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    return v0

    .line 1044
    :cond_0
    iget-boolean p1, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    const/16 v1, 0x42

    const/16 v2, 0x11

    if-eqz p1, :cond_2

    if-ne p2, v2, :cond_1

    const/16 p2, 0x42

    goto :goto_0

    :cond_1
    if-ne p2, v1, :cond_2

    const/16 p2, 0x11

    :cond_2
    :goto_0
    if-ne p2, v2, :cond_3

    .line 1052
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPage()I

    move-result p1

    if-lez p1, :cond_4

    .line 1053
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPage()I

    move-result p1

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ar(I)V

    return v0

    :cond_3
    if-ne p2, v1, :cond_4

    .line 1057
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPage()I

    move-result p1

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result p2

    sub-int/2addr p2, v0

    if-ge p1, p2, :cond_4

    .line 1058
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPage()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ar(I)V

    return v0

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method protected f(Landroid/graphics/Canvas;)V
    .locals 10

    .line 2267
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_7

    .line 2269
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollX()I

    move-result v0

    .line 2270
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lY()V

    .line 2271
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->GJ:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    .line 2272
    iget-object v3, p0, Lcom/android/launcher3/PagedView;->GJ:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    const/4 v4, -0x1

    if-eq v1, v4, :cond_7

    if-eq v3, v4, :cond_7

    .line 2274
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getDrawingTime()J

    move-result-wide v4

    .line 2275
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 2276
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollY()I

    move-result v6

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getRight()I

    move-result v7

    add-int/2addr v7, v0

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getLeft()I

    move-result v8

    sub-int/2addr v7, v8

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollY()I

    move-result v8

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getBottom()I

    move-result v9

    add-int/2addr v8, v9

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getTop()I

    move-result v9

    sub-int/2addr v8, v9

    invoke-virtual {p1, v0, v6, v7, v8}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 2277
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GJ:[I

    array-length v6, v0

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v6, :cond_5

    aget v8, v0, v7

    .line 2278
    invoke-virtual {p0, v8}, Lcom/android/launcher3/PagedView;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 2279
    iget-object v9, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    if-ne v9, v8, :cond_0

    goto :goto_1

    :cond_0
    if-nez v8, :cond_1

    goto :goto_1

    .line 2285
    :cond_1
    invoke-virtual {p0, v8}, Lcom/android/launcher3/PagedView;->y(Landroid/view/View;)Z

    move-result v9

    if-nez v9, :cond_2

    iget-boolean v9, p0, Lcom/android/launcher3/PagedView;->GK:Z

    if-eqz v9, :cond_3

    .line 2286
    :cond_2
    invoke-virtual {p0, p1, v8, v4, v5}, Lcom/android/launcher3/PagedView;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    :cond_3
    if-ne v1, v3, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 2293
    :cond_5
    :goto_2
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    if-eqz v0, :cond_6

    .line 2294
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {p0, p1, v0, v4, v5}, Lcom/android/launcher3/PagedView;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    .line 2296
    :cond_6
    iput-boolean v2, p0, Lcom/android/launcher3/PagedView;->GK:Z

    .line 2297
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_7
    return-void
.end method

.method public focusableViewAvailable(Landroid/view/View;)V
    .locals 3

    .line 1097
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v0

    move-object v1, p1

    :goto_0
    if-ne v1, v0, :cond_0

    .line 1101
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->focusableViewAvailable(Landroid/view/View;)V

    return-void

    :cond_0
    if-ne v1, p0, :cond_1

    return-void

    .line 1107
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    .line 1108
    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_2

    .line 1109
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_2
    return-void
.end method

.method protected g(Landroid/view/MotionEvent;)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1261
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/PagedView;->a(Landroid/view/MotionEvent;F)V

    return-void
.end method

.method protected g(FF)Z
    .locals 3

    .line 1136
    iget-boolean p2, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_1

    .line 1137
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportOffsetX()I

    move-result p2

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportWidth()I

    move-result v2

    add-int/2addr p2, v2

    .line 1138
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPaddingRight()I

    move-result v2

    sub-int/2addr p2, v2

    iget v2, p0, Lcom/android/launcher3/PagedView;->FT:I

    sub-int/2addr p2, v2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 1140
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportOffsetX()I

    move-result p2

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPaddingLeft()I

    move-result v2

    add-int/2addr p2, v2

    iget v2, p0, Lcom/android/launcher3/PagedView;->FT:I

    add-int/2addr p2, v2

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method protected synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lG()Lcom/android/launcher3/PagedView$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 64
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->b(Landroid/util/AttributeSet;)Lcom/android/launcher3/PagedView$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 665
    new-instance v0, Lcom/android/launcher3/PagedView$LayoutParams;

    invoke-direct {v0, p1}, Lcom/android/launcher3/PagedView$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method protected getChildGap()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCurrentPage()I
    .locals 1

    .line 342
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    return v0
.end method

.method protected getCurrentPageDescription()Ljava/lang/String;
    .locals 6

    .line 2241
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->default_scroll_format:I

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 2242
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getNextPage()I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x0

    aput-object v3, v2, v5

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    .line 2241
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNextPage()I
    .locals 2

    .line 349
    iget v0, p0, Lcom/android/launcher3/PagedView;->FP:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/android/launcher3/PagedView;->FP:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    :goto_0
    return v0
.end method

.method public getNormalChildHeight()I
    .locals 1

    .line 680
    iget v0, p0, Lcom/android/launcher3/PagedView;->FM:I

    return v0
.end method

.method public getPageCount()I
    .locals 1

    .line 353
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v0

    return v0
.end method

.method public getPageIndicator()Lcom/android/launcher3/pageindicators/PageIndicator;
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    return-object v0
.end method

.method protected getPageIndicatorDescription()Ljava/lang/String;
    .locals 1

    .line 2237
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPageDescription()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPageNearestToCenterOfScreen()I
    .locals 1

    .line 1829
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollX()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/launcher3/PagedView;->aq(I)I

    move-result v0

    return v0
.end method

.method protected getPageSnapDuration()I
    .locals 1

    .line 1860
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lQ()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10e

    return v0

    :cond_0
    const/16 v0, 0x2ee

    return v0
.end method

.method protected getUnboundedScrollX()I
    .locals 1

    .line 496
    iget v0, p0, Lcom/android/launcher3/PagedView;->Gp:I

    return v0
.end method

.method public getViewportHeight()I
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gs:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    return v0
.end method

.method public getViewportOffsetX()I
    .locals 2

    .line 324
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportWidth()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getViewportOffsetY()I
    .locals 2

    .line 328
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getMeasuredHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportHeight()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getViewportWidth()I
    .locals 1

    .line 315
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gs:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method protected h(Landroid/view/MotionEvent;)V
    .locals 0

    .line 1751
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/launcher3/Launcher;->onClick(Landroid/view/View;)V

    return-void
.end method

.method protected h(FF)Z
    .locals 3

    .line 1147
    iget-boolean p2, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_1

    .line 1148
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportOffsetX()I

    move-result p2

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPaddingLeft()I

    move-result v2

    add-int/2addr p2, v2

    iget v2, p0, Lcom/android/launcher3/PagedView;->FT:I

    add-int/2addr p2, v2

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 1150
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportOffsetX()I

    move-result p2

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportWidth()I

    move-result v2

    add-int/2addr p2, v2

    .line 1151
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPaddingRight()I

    move-result v2

    sub-int/2addr p2, v2

    iget v2, p0, Lcom/android/launcher3/PagedView;->FT:I

    sub-int/2addr p2, v2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method protected init()V
    .locals 3

    .line 235
    new-instance v0, Lcom/android/launcher3/ak;

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/launcher3/ak;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    .line 236
    new-instance v0, Lcom/android/launcher3/PagedView$a;

    invoke-direct {v0}, Lcom/android/launcher3/PagedView$a;-><init>()V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->setDefaultInterpolator(Landroid/view/animation/Interpolator;)V

    const/4 v0, 0x0

    .line 237
    iput v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    .line 239
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    .line 240
    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/PagedView;->mTouchSlop:I

    .line 241
    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/PagedView;->mMaximumVelocity:I

    .line 243
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x43fa0000    # 500.0f

    mul-float v2, v2, v1

    float-to-int v2, v2

    .line 244
    iput v2, p0, Lcom/android/launcher3/PagedView;->FK:I

    const/high16 v2, 0x437a0000    # 250.0f

    mul-float v2, v2, v1

    float-to-int v2, v2

    .line 245
    iput v2, p0, Lcom/android/launcher3/PagedView;->mMinFlingVelocity:I

    const v2, 0x44bb8000    # 1500.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    .line 246
    iput v1, p0, Lcom/android/launcher3/PagedView;->FL:I

    .line 247
    invoke-virtual {p0, p0}, Lcom/android/launcher3/PagedView;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    .line 248
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->setWillNotDraw(Z)V

    return-void
.end method

.method protected kq()V
    .locals 0

    return-void
.end method

.method protected kr()V
    .locals 0

    return-void
.end method

.method protected lA()V
    .locals 1

    .line 455
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gm:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 456
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gm:Z

    .line 457
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lD()V

    :cond_0
    return-void
.end method

.method public lB()Z
    .locals 1

    .line 462
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gm:Z

    return v0
.end method

.method protected lC()V
    .locals 0

    return-void
.end method

.method protected lD()V
    .locals 1

    const/4 v0, 0x0

    .line 477
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gn:Z

    return-void
.end method

.method protected lF()Z
    .locals 1

    const/4 v0, 0x1

    .line 581
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ap(Z)Z

    move-result v0

    return v0
.end method

.method protected lG()Lcom/android/launcher3/PagedView$LayoutParams;
    .locals 2

    .line 660
    new-instance v0, Lcom/android/launcher3/PagedView$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Lcom/android/launcher3/PagedView$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method lH()V
    .locals 1

    .line 920
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lI()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/PagedView;->FQ:I

    return-void
.end method

.method protected lI()I
    .locals 3

    .line 924
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 926
    iget-boolean v2, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v0, -0x1

    .line 927
    :goto_0
    invoke-virtual {p0, v1}, Lcom/android/launcher3/PagedView;->am(I)I

    move-result v0

    return v0

    :cond_1
    return v1
.end method

.method protected lK()V
    .locals 1

    .line 1300
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1302
    invoke-virtual {v0}, Landroid/view/View;->cancelLongPress()V

    :cond_0
    return-void
.end method

.method public lL()Z
    .locals 1

    const/4 v0, 0x1

    .line 1380
    invoke-direct {p0, v0}, Lcom/android/launcher3/PagedView;->setEnableFreeScroll(Z)V

    return v0
.end method

.method public lM()V
    .locals 1

    const/4 v0, 0x0

    .line 1385
    invoke-direct {p0, v0}, Lcom/android/launcher3/PagedView;->setEnableFreeScroll(Z)V

    return-void
.end method

.method lN()V
    .locals 3

    .line 1389
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->a([I)V

    .line 1390
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 1391
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->am(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/PagedView;->FI:I

    .line 1392
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->am(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/PagedView;->FJ:I

    goto :goto_0

    .line 1394
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->am(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/PagedView;->FI:I

    .line 1395
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->am(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/PagedView;->FJ:I

    :goto_0
    return-void
.end method

.method protected lP()V
    .locals 2

    .line 1852
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageNearestToCenterOfScreen()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageSnapDuration()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/PagedView;->u(II)V

    return-void
.end method

.method protected lQ()Z
    .locals 2

    .line 1856
    iget v0, p0, Lcom/android/launcher3/PagedView;->Go:I

    iget v1, p0, Lcom/android/launcher3/PagedView;->FQ:I

    if-gt v0, v1, :cond_1

    iget v0, p0, Lcom/android/launcher3/PagedView;->Go:I

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public lR()V
    .locals 1

    .line 2014
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getNextPage()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getNextPage()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ar(I)V

    :cond_0
    return-void
.end method

.method public lS()V
    .locals 2

    .line 2018
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getNextPage()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getNextPage()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ar(I)V

    :cond_0
    return-void
.end method

.method public lU()V
    .locals 4

    const/4 v0, 0x4

    .line 2079
    iput v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    const/4 v0, 0x1

    .line 2080
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->GC:Z

    .line 2081
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 2082
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->GN:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/as$a;

    .line 2083
    iget-object v3, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-interface {v2, v3, v0}, Lcom/android/launcher3/as$a;->d(Landroid/view/View;I)V

    goto :goto_0

    .line 2087
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->invalidate()V

    return-void
.end method

.method lV()V
    .locals 1

    .line 2092
    iget v0, p0, Lcom/android/launcher3/PagedView;->GE:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/launcher3/PagedView;->GE:I

    .line 2093
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GF:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/PagedView;->GE:I

    if-nez v0, :cond_0

    .line 2095
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GF:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x0

    .line 2096
    iput-object v0, p0, Lcom/android/launcher3/PagedView;->GF:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method public lW()V
    .locals 2

    const/4 v0, 0x0

    .line 2101
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->GC:Z

    .line 2102
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GN:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/as$a;

    .line 2103
    invoke-interface {v1}, Lcom/android/launcher3/as$a;->hk()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2105
    iput-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    return-void
.end method

.method lX()V
    .locals 4

    .line 2146
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->GB:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 2147
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->GB:Z

    .line 2149
    new-instance v1, Lcom/android/launcher3/PagedView$4;

    invoke-direct {v1, p0}, Lcom/android/launcher3/PagedView$4;-><init>(Lcom/android/launcher3/PagedView;)V

    iput-object v1, p0, Lcom/android/launcher3/PagedView;->GF:Ljava/lang/Runnable;

    .line 2157
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {p0, v1}, Lcom/android/launcher3/PagedView;->indexOfChild(Landroid/view/View;)I

    move-result v1

    .line 2158
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->mc()Z

    move-result v2

    const/4 v3, 0x2

    .line 2160
    iput v3, p0, Lcom/android/launcher3/PagedView;->GE:I

    if-eqz v2, :cond_2

    .line 2163
    iget v0, p0, Lcom/android/launcher3/PagedView;->GE:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/launcher3/PagedView;->GE:I

    .line 2164
    invoke-virtual {p0, v1}, Lcom/android/launcher3/PagedView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    add-int/lit8 v1, v1, -0x1

    .line 2167
    :cond_1
    invoke-virtual {p0, v1}, Lcom/android/launcher3/PagedView;->ar(I)V

    goto :goto_0

    .line 2170
    :cond_2
    invoke-virtual {p0, v1, v0}, Lcom/android/launcher3/PagedView;->u(II)V

    .line 2172
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lT()V

    :goto_0
    return-void
.end method

.method protected lZ()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected lx()V
    .locals 3

    .line 372
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 373
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->am(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 375
    :goto_0
    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/PagedView;->scrollTo(II)V

    .line 376
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/ak;->setFinalX(I)V

    const/4 v0, 0x1

    .line 377
    invoke-direct {p0, v0}, Lcom/android/launcher3/PagedView;->ao(Z)V

    return-void
.end method

.method protected lz()V
    .locals 1

    .line 448
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gm:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 449
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gm:Z

    .line 450
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lC()V

    :cond_0
    return-void
.end method

.method protected ma()V
    .locals 0

    return-void
.end method

.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 942
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->aq(Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 943
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual {p1}, Lcom/android/launcher3/pageindicators/PageIndicator;->rZ()V

    .line 948
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lN()V

    .line 949
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->invalidate()V

    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 954
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lN()V

    .line 955
    iget p1, p0, Lcom/android/launcher3/PagedView;->FN:I

    invoke-direct {p0, p1}, Lcom/android/launcher3/PagedView;->aj(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/PagedView;->FN:I

    .line 956
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->invalidate()V

    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1756
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_7

    .line 1757
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    goto :goto_4

    .line 1762
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    const/16 v2, 0x9

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 1764
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/4 v2, 0x0

    goto :goto_0

    .line 1766
    :cond_1
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    neg-float v0, v0

    const/16 v2, 0xa

    .line 1767
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    move v5, v2

    move v2, v0

    move v0, v5

    :goto_0
    cmpl-float v4, v0, v3

    if-nez v4, :cond_2

    cmpl-float v4, v2, v3

    if-eqz v4, :cond_7

    .line 1770
    :cond_2
    iget-boolean p1, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    const/4 v4, 0x0

    if-eqz p1, :cond_4

    cmpg-float p1, v0, v3

    if-ltz p1, :cond_3

    cmpg-float p1, v2, v3

    if-gez p1, :cond_5

    :cond_3
    :goto_1
    const/4 v4, 0x1

    goto :goto_2

    :cond_4
    cmpl-float p1, v0, v3

    if-gtz p1, :cond_3

    cmpl-float p1, v2, v3

    if-lez p1, :cond_5

    goto :goto_1

    :cond_5
    :goto_2
    if-eqz v4, :cond_6

    .line 1773
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lS()V

    goto :goto_3

    .line 1775
    :cond_6
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lR()V

    :goto_3
    return v1

    .line 1782
    :cond_7
    :goto_4
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 2

    .line 2210
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 2211
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityEvent;->setScrollable(Z)V

    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 4

    .line 2181
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 2182
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    .line 2183
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPage()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result v3

    sub-int/2addr v3, v2

    if-ge v0, v3, :cond_1

    const/16 v0, 0x1000

    .line 2184
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 2186
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPage()I

    move-result v0

    if-lez v0, :cond_2

    const/16 v0, 0x2000

    .line 2187
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 2189
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 2194
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLongClickable(Z)V

    .line 2195
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_3

    .line 2196
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_LONG_CLICK:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->removeAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)Z

    :cond_3
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 1168
    invoke-direct {p0, p1}, Lcom/android/launcher3/PagedView;->i(Landroid/view/MotionEvent;)V

    .line 1171
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v0

    if-gtz v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 1178
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 1179
    iget v1, p0, Lcom/android/launcher3/PagedView;->Gj:I

    if-ne v1, v2, :cond_1

    return v2

    :cond_1
    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x6

    const/4 v3, 0x0

    if-eq v0, v1, :cond_6

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    .line 1190
    :pswitch_0
    iget v0, p0, Lcom/android/launcher3/PagedView;->mActivePointerId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_7

    .line 1191
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->g(Landroid/view/MotionEvent;)V

    goto/16 :goto_2

    .line 1244
    :pswitch_1
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lO()V

    goto/16 :goto_2

    .line 1202
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 1203
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 1205
    iput v0, p0, Lcom/android/launcher3/PagedView;->FW:F

    .line 1206
    iput v1, p0, Lcom/android/launcher3/PagedView;->FX:F

    .line 1207
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollX()I

    move-result v4

    int-to-float v4, v4

    iput v4, p0, Lcom/android/launcher3/PagedView;->FY:F

    .line 1208
    iput v0, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    .line 1209
    iput v1, p0, Lcom/android/launcher3/PagedView;->mLastMotionY:F

    .line 1210
    invoke-direct {p0, p0, v0, v1}, Lcom/android/launcher3/PagedView;->a(Landroid/view/View;FF)[F

    move-result-object v0

    .line 1211
    aget v1, v0, v3

    iput v1, p0, Lcom/android/launcher3/PagedView;->FU:F

    .line 1212
    aget v0, v0, v2

    iput v0, p0, Lcom/android/launcher3/PagedView;->FV:F

    const/4 v0, 0x0

    .line 1213
    iput v0, p0, Lcom/android/launcher3/PagedView;->Ga:F

    .line 1214
    iput v0, p0, Lcom/android/launcher3/PagedView;->Gb:F

    .line 1215
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/PagedView;->mActivePointerId:I

    .line 1222
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {p1}, Lcom/android/launcher3/ak;->getFinalX()I

    move-result p1

    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v0}, Lcom/android/launcher3/ak;->getCurrX()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    .line 1223
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v0}, Lcom/android/launcher3/ak;->isFinished()Z

    move-result v0

    if-nez v0, :cond_3

    iget v0, p0, Lcom/android/launcher3/PagedView;->mTouchSlop:I

    div-int/lit8 v0, v0, 0x3

    if-ge p1, v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, 0x1

    :goto_1
    if-eqz p1, :cond_4

    .line 1226
    iput v3, p0, Lcom/android/launcher3/PagedView;->Gj:I

    .line 1227
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {p1}, Lcom/android/launcher3/ak;->isFinished()Z

    move-result p1

    if-nez p1, :cond_7

    iget-boolean p1, p0, Lcom/android/launcher3/PagedView;->FH:Z

    if-nez p1, :cond_7

    .line 1228
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getNextPage()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->setCurrentPage(I)V

    .line 1229
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lA()V

    goto :goto_2

    .line 1232
    :cond_4
    iget p1, p0, Lcom/android/launcher3/PagedView;->FW:F

    float-to-int p1, p1

    iget v0, p0, Lcom/android/launcher3/PagedView;->FX:F

    float-to-int v0, v0

    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/PagedView;->s(II)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1233
    iput v2, p0, Lcom/android/launcher3/PagedView;->Gj:I

    goto :goto_2

    .line 1235
    :cond_5
    iput v3, p0, Lcom/android/launcher3/PagedView;->Gj:I

    goto :goto_2

    .line 1248
    :cond_6
    invoke-direct {p0, p1}, Lcom/android/launcher3/PagedView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    .line 1249
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->releaseVelocityTracker()V

    .line 1257
    :cond_7
    :goto_2
    iget p1, p0, Lcom/android/launcher3/PagedView;->Gj:I

    if-eqz p1, :cond_8

    goto :goto_3

    :cond_8
    const/4 v2, 0x0

    :goto_3
    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .locals 17
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DrawAllocation"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 805
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 810
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v1

    .line 812
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getViewportOffsetX()I

    move-result v2

    .line 813
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getViewportOffsetY()I

    move-result v3

    .line 816
    iget-object v4, v0, Lcom/android/launcher3/PagedView;->Gs:Landroid/graphics/Rect;

    invoke-virtual {v4, v2, v3}, Landroid/graphics/Rect;->offset(II)V

    .line 818
    iget-boolean v4, v0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    add-int/lit8 v4, v1, -0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 819
    :goto_0
    iget-boolean v6, v0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    const/4 v7, -0x1

    if-eqz v6, :cond_2

    const/4 v6, -0x1

    goto :goto_1

    :cond_2
    move v6, v1

    .line 820
    :goto_1
    iget-boolean v8, v0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz v8, :cond_3

    goto :goto_2

    :cond_3
    const/4 v7, 0x1

    .line 822
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingTop()I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingBottom()I

    move-result v10

    add-int/2addr v8, v10

    .line 824
    invoke-virtual {v0, v4}, Lcom/android/launcher3/PagedView;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    check-cast v10, Lcom/android/launcher3/PagedView$LayoutParams;

    .line 827
    iget-boolean v10, v10, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    if-eqz v10, :cond_4

    const/4 v10, 0x0

    goto :goto_3

    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingLeft()I

    move-result v10

    :goto_3
    add-int/2addr v10, v2

    .line 828
    iget-object v11, v0, Lcom/android/launcher3/PagedView;->Gd:[I

    if-eqz v11, :cond_5

    iget v11, v0, Lcom/android/launcher3/PagedView;->FO:I

    if-eq v1, v11, :cond_6

    .line 829
    :cond_5
    new-array v11, v1, [I

    iput-object v11, v0, Lcom/android/launcher3/PagedView;->Gd:[I

    :cond_6
    :goto_4
    if-eq v4, v6, :cond_d

    .line 833
    invoke-virtual {v0, v4}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v11

    .line 834
    invoke-virtual {v11}, Landroid/view/View;->getVisibility()I

    move-result v12

    const/16 v13, 0x8

    if-eq v12, v13, :cond_c

    .line 835
    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    check-cast v12, Lcom/android/launcher3/PagedView$LayoutParams;

    .line 837
    iget-boolean v13, v12, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    if-eqz v13, :cond_7

    move v13, v3

    goto :goto_5

    .line 840
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingTop()I

    move-result v13

    add-int/2addr v13, v3

    iget-object v14, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v14, v14, Landroid/graphics/Rect;->top:I

    add-int/2addr v13, v14

    .line 841
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getViewportHeight()I

    move-result v14

    iget-object v15, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v15, v15, Landroid/graphics/Rect;->top:I

    sub-int/2addr v14, v15

    iget-object v15, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v15, v15, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v14, v15

    sub-int/2addr v14, v8

    invoke-virtual {v11}, Landroid/view/View;->getMeasuredHeight()I

    move-result v15

    sub-int/2addr v14, v15

    div-int/lit8 v14, v14, 0x2

    add-int/2addr v13, v14

    .line 844
    :goto_5
    invoke-virtual {v11}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    .line 845
    invoke-virtual {v11}, Landroid/view/View;->getMeasuredHeight()I

    move-result v15

    .line 849
    invoke-virtual {v11}, Landroid/view/View;->getMeasuredWidth()I

    move-result v16

    add-int v9, v10, v16

    add-int/2addr v15, v13

    .line 848
    invoke-virtual {v11, v10, v13, v9, v15}, Landroid/view/View;->layout(IIII)V

    .line 851
    iget-boolean v9, v12, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    if-eqz v9, :cond_8

    const/4 v9, 0x0

    goto :goto_6

    :cond_8
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingLeft()I

    move-result v9

    .line 852
    :goto_6
    iget-object v11, v0, Lcom/android/launcher3/PagedView;->Gd:[I

    sub-int v9, v10, v9

    sub-int/2addr v9, v2

    aput v9, v11, v4

    .line 854
    iget v9, v0, Lcom/android/launcher3/PagedView;->FT:I

    add-int v11, v4, v7

    if-eq v11, v6, :cond_9

    .line 857
    invoke-virtual {v0, v11}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Lcom/android/launcher3/PagedView$LayoutParams;

    goto :goto_7

    :cond_9
    const/4 v11, 0x0

    .line 864
    :goto_7
    iget-boolean v13, v12, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    if-eqz v13, :cond_a

    iget-boolean v12, v12, Lcom/android/launcher3/PagedView$LayoutParams;->GW:Z

    if-nez v12, :cond_a

    .line 865
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingLeft()I

    move-result v9

    goto :goto_8

    :cond_a
    if-eqz v11, :cond_b

    .line 866
    iget-boolean v11, v11, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    if-eqz v11, :cond_b

    .line 867
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingRight()I

    move-result v9

    :cond_b
    :goto_8
    add-int/2addr v14, v9

    .line 872
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getChildGap()I

    move-result v9

    add-int/2addr v14, v9

    add-int/2addr v10, v14

    :cond_c
    add-int/2addr v4, v7

    goto/16 :goto_4

    .line 876
    :cond_d
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v2

    if-eqz v2, :cond_e

    .line 879
    invoke-virtual {v2}, Landroid/animation/LayoutTransition;->isRunning()Z

    move-result v3

    if-eqz v3, :cond_e

    .line 880
    new-instance v3, Lcom/android/launcher3/PagedView$1;

    invoke-direct {v3, v0}, Lcom/android/launcher3/PagedView$1;-><init>(Lcom/android/launcher3/PagedView;)V

    invoke-virtual {v2, v3}, Landroid/animation/LayoutTransition;->addTransitionListener(Landroid/animation/LayoutTransition$TransitionListener;)V

    goto :goto_9

    .line 897
    :cond_e
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->lH()V

    .line 900
    :goto_9
    iget-boolean v2, v0, Lcom/android/launcher3/PagedView;->mFirstLayout:Z

    if-eqz v2, :cond_f

    iget v2, v0, Lcom/android/launcher3/PagedView;->FN:I

    if-ltz v2, :cond_f

    iget v2, v0, Lcom/android/launcher3/PagedView;->FN:I

    if-ge v2, v1, :cond_f

    .line 901
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->lx()V

    .line 902
    iput-boolean v5, v0, Lcom/android/launcher3/PagedView;->mFirstLayout:Z

    .line 905
    :cond_f
    iget-object v2, v0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v2}, Lcom/android/launcher3/ak;->isFinished()Z

    move-result v2

    if-eqz v2, :cond_10

    iget v2, v0, Lcom/android/launcher3/PagedView;->FO:I

    if-eq v2, v1, :cond_10

    .line 906
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getNextPage()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/launcher3/PagedView;->setCurrentPage(I)V

    .line 908
    :cond_10
    iput v1, v0, Lcom/android/launcher3/PagedView;->FO:I

    const/4 v1, 0x1

    .line 910
    invoke-virtual {v0, v1}, Lcom/android/launcher3/PagedView;->aq(Z)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 911
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->lw()V

    :cond_11
    return-void
.end method

.method protected onMeasure(II)V
    .locals 16

    move-object/from16 v0, p0

    .line 685
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v1

    if-nez v1, :cond_0

    .line 686
    invoke-super/range {p0 .. p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    return-void

    .line 692
    :cond_0
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 693
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    .line 694
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v3

    .line 695
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v4

    .line 698
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    .line 699
    iget v6, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v7, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->left:I

    add-int/2addr v6, v7

    iget-object v7, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->right:I

    add-int/2addr v6, v7

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object v7, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v7

    iget-object v7, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v5, v7

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    int-to-float v5, v5

    mul-float v5, v5, v6

    float-to-int v5, v5

    .line 705
    iget-boolean v6, v0, Lcom/android/launcher3/PagedView;->Gx:Z

    if-eqz v6, :cond_1

    int-to-float v5, v5

    .line 706
    iget v6, v0, Lcom/android/launcher3/PagedView;->Gw:F

    div-float v6, v5, v6

    float-to-int v6, v6

    .line 707
    iget v7, v0, Lcom/android/launcher3/PagedView;->Gw:F

    div-float/2addr v5, v7

    float-to-int v5, v5

    goto :goto_0

    :cond_1
    move v6, v2

    move v5, v4

    .line 712
    :goto_0
    iget-object v7, v0, Lcom/android/launcher3/PagedView;->Gs:Landroid/graphics/Rect;

    const/4 v8, 0x0

    invoke-virtual {v7, v8, v8, v2, v4}, Landroid/graphics/Rect;->set(IIII)V

    if-eqz v1, :cond_c

    if-nez v3, :cond_2

    goto/16 :goto_6

    :cond_2
    if-lez v2, :cond_b

    if-gtz v4, :cond_3

    goto/16 :goto_5

    .line 730
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingTop()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingBottom()I

    move-result v2

    add-int/2addr v1, v2

    .line 731
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingLeft()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingRight()I

    move-result v3

    add-int/2addr v2, v3

    .line 741
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v3

    const/4 v4, 0x0

    :goto_1
    if-ge v8, v3, :cond_a

    .line 744
    invoke-virtual {v0, v8}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v7

    .line 745
    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v9

    const/16 v10, 0x8

    if-eq v9, v10, :cond_9

    .line 746
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Lcom/android/launcher3/PagedView$LayoutParams;

    .line 753
    iget-boolean v10, v9, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    if-nez v10, :cond_6

    .line 754
    iget v10, v9, Lcom/android/launcher3/PagedView$LayoutParams;->width:I

    const/high16 v12, -0x80000000

    const/4 v13, -0x2

    if-ne v10, v13, :cond_4

    const/high16 v10, -0x80000000

    goto :goto_2

    :cond_4
    const/high16 v10, 0x40000000    # 2.0f

    .line 760
    :goto_2
    iget v9, v9, Lcom/android/launcher3/PagedView$LayoutParams;->height:I

    if-ne v9, v13, :cond_5

    const/high16 v11, -0x80000000

    goto :goto_3

    :cond_5
    const/high16 v11, 0x40000000    # 2.0f

    .line 766
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getViewportWidth()I

    move-result v9

    sub-int/2addr v9, v2

    iget-object v12, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v12, v12, Landroid/graphics/Rect;->left:I

    sub-int/2addr v9, v12

    iget-object v12, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v12, v12, Landroid/graphics/Rect;->right:I

    sub-int/2addr v9, v12

    .line 768
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getViewportHeight()I

    move-result v12

    sub-int/2addr v12, v1

    iget-object v13, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v13, v13, Landroid/graphics/Rect;->top:I

    sub-int/2addr v12, v13

    iget-object v13, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v13, v13, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v12, v13

    .line 770
    iput v12, v0, Lcom/android/launcher3/PagedView;->FM:I

    goto :goto_4

    .line 775
    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getViewportWidth()I

    move-result v10

    .line 776
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getViewportHeight()I

    move-result v12

    .line 778
    instance-of v13, v7, Lcom/android/launcher3/CellLayout;

    if-eqz v13, :cond_7

    iget-boolean v9, v9, Lcom/android/launcher3/PagedView$LayoutParams;->GW:Z

    if-eqz v9, :cond_7

    .line 779
    move-object v9, v7

    check-cast v9, Lcom/android/launcher3/CellLayout;

    .line 780
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getViewportWidth()I

    move-result v13

    sub-int/2addr v13, v2

    iget-object v14, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v14, v14, Landroid/graphics/Rect;->left:I

    sub-int/2addr v13, v14

    iget-object v14, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v14, v14, Landroid/graphics/Rect;->right:I

    sub-int/2addr v13, v14

    .line 782
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getViewportHeight()I

    move-result v14

    sub-int/2addr v14, v1

    iget-object v15, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v15, v15, Landroid/graphics/Rect;->top:I

    sub-int/2addr v14, v15

    iget-object v15, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v15, v15, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v14, v15

    .line 785
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingTop()I

    move-result v15

    iget-object v11, v0, Lcom/android/launcher3/PagedView;->wg:Landroid/graphics/Rect;

    iget v11, v11, Landroid/graphics/Rect;->top:I

    add-int/2addr v15, v11

    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/PagedView;->getPaddingLeft()I

    move-result v11

    .line 784
    invoke-virtual {v9, v13, v14, v15, v11}, Lcom/android/launcher3/CellLayout;->setNormalFixedSize(IIII)V

    :cond_7
    move v9, v10

    const/high16 v10, 0x40000000    # 2.0f

    const/high16 v11, 0x40000000    # 2.0f

    :goto_4
    if-nez v4, :cond_8

    move v4, v9

    .line 793
    :cond_8
    invoke-static {v9, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    .line 795
    invoke-static {v12, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v10

    .line 796
    invoke-virtual {v7, v9, v10}, Landroid/view/View;->measure(II)V

    :cond_9
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    .line 799
    :cond_a
    invoke-virtual {v0, v6, v5}, Lcom/android/launcher3/PagedView;->setMeasuredDimension(II)V

    return-void

    .line 721
    :cond_b
    :goto_5
    invoke-super/range {p0 .. p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    return-void

    .line 715
    :cond_c
    :goto_6
    invoke-super/range {p0 .. p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    return-void
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .locals 2

    .line 1026
    iget v0, p0, Lcom/android/launcher3/PagedView;->FP:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1027
    iget v0, p0, Lcom/android/launcher3/PagedView;->FP:I

    goto :goto_0

    .line 1029
    :cond_0
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    .line 1031
    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1033
    invoke-virtual {v0, p1, p2}, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 1449
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1452
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v0

    if-gtz v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 1454
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/launcher3/PagedView;->i(Landroid/view/MotionEvent;)V

    .line 1456
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x6

    const/4 v2, 0x1

    if-eq v0, v1, :cond_21

    const/4 v1, 0x4

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_b

    .line 1706
    :pswitch_0
    iget p1, p0, Lcom/android/launcher3/PagedView;->Gj:I

    if-ne p1, v2, :cond_1

    .line 1707
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lP()V

    .line 1708
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->kr()V

    .line 1710
    :cond_1
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lO()V

    goto/16 :goto_b

    .line 1487
    :pswitch_1
    iget v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    const/4 v4, -0x1

    if-ne v0, v2, :cond_4

    .line 1490
    iget v0, p0, Lcom/android/launcher3/PagedView;->mActivePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-ne v0, v4, :cond_2

    return v2

    .line 1494
    :cond_2
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    .line 1495
    iget v0, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    iget v1, p0, Lcom/android/launcher3/PagedView;->Ga:F

    add-float/2addr v0, v1

    sub-float/2addr v0, p1

    .line 1497
    iget v1, p0, Lcom/android/launcher3/PagedView;->Gb:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    add-float/2addr v1, v4

    iput v1, p0, Lcom/android/launcher3/PagedView;->Gb:F

    .line 1501
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v4

    if-ltz v1, :cond_3

    float-to-int v1, v0

    .line 1502
    invoke-virtual {p0, v1, v3}, Lcom/android/launcher3/PagedView;->scrollBy(II)V

    .line 1503
    iput p1, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    int-to-float p1, v1

    sub-float/2addr v0, p1

    .line 1504
    iput v0, p0, Lcom/android/launcher3/PagedView;->Ga:F

    goto/16 :goto_b

    .line 1506
    :cond_3
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->awakenScrollBars()Z

    goto/16 :goto_b

    .line 1508
    :cond_4
    iget v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    if-ne v0, v1, :cond_6

    .line 1511
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    .line 1512
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/PagedView;->mLastMotionY:F

    .line 1516
    iget p1, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    iget v0, p0, Lcom/android/launcher3/PagedView;->mLastMotionY:F

    invoke-direct {p0, p0, p1, v0}, Lcom/android/launcher3/PagedView;->a(Landroid/view/View;FF)[F

    move-result-object p1

    .line 1517
    aget v0, p1, v3

    iput v0, p0, Lcom/android/launcher3/PagedView;->FU:F

    .line 1518
    aget p1, p1, v2

    iput p1, p0, Lcom/android/launcher3/PagedView;->FV:F

    .line 1519
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lw()V

    .line 1522
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->indexOfChild(Landroid/view/View;)I

    move-result p1

    .line 1529
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->getNearestHoverOverPageIndex()I

    move-result v0

    if-lez v0, :cond_5

    .line 1531
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {p0, v1}, Lcom/android/launcher3/PagedView;->indexOfChild(Landroid/view/View;)I

    move-result v1

    if-eq v0, v1, :cond_5

    .line 1532
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aput v3, v1, v3

    .line 1533
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result v4

    sub-int/2addr v4, v2

    aput v4, v1, v2

    .line 1534
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/PagedView;->a([I)V

    .line 1535
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v1, v1, v3

    if-gt v1, v0, :cond_22

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v1, v1, v2

    if-gt v0, v1, :cond_22

    iget v1, p0, Lcom/android/launcher3/PagedView;->GA:I

    if-eq v0, v1, :cond_22

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    .line 1537
    invoke-virtual {v1}, Lcom/android/launcher3/ak;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 1538
    iput v0, p0, Lcom/android/launcher3/PagedView;->GA:I

    .line 1539
    new-instance v1, Lcom/android/launcher3/PagedView$2;

    invoke-direct {v1, p0, v0, p1}, Lcom/android/launcher3/PagedView$2;-><init>(Lcom/android/launcher3/PagedView;II)V

    iput-object v1, p0, Lcom/android/launcher3/PagedView;->Gz:Ljava/lang/Runnable;

    .line 1583
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gz:Ljava/lang/Runnable;

    sget v0, Lcom/android/launcher3/PagedView;->Gv:I

    int-to-long v0, v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/launcher3/PagedView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_b

    .line 1586
    :cond_5
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gz:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1587
    iput v4, p0, Lcom/android/launcher3/PagedView;->GA:I

    goto/16 :goto_b

    .line 1590
    :cond_6
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->g(Landroid/view/MotionEvent;)V

    goto/16 :goto_b

    .line 1595
    :pswitch_2
    iget v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    if-ne v0, v2, :cond_19

    .line 1596
    iget v0, p0, Lcom/android/launcher3/PagedView;->mActivePointerId:I

    .line 1597
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    .line 1598
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    .line 1599
    iget-object v1, p0, Lcom/android/launcher3/PagedView;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v4, 0x3e8

    .line 1600
    iget v5, p0, Lcom/android/launcher3/PagedView;->mMaximumVelocity:I

    int-to-float v5, v5

    invoke-virtual {v1, v4, v5}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 1601
    invoke-virtual {v1, v0}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v0

    float-to-int v0, v0

    .line 1602
    iget v1, p0, Lcom/android/launcher3/PagedView;->FW:F

    sub-float v1, p1, v1

    float-to-int v1, v1

    .line 1605
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v4

    .line 1606
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v5

    int-to-float v5, v5

    int-to-float v4, v4

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v6, v6, v4

    cmpl-float v5, v5, v6

    if-lez v5, :cond_7

    const/4 v5, 0x1

    goto :goto_0

    :cond_7
    const/4 v5, 0x0

    .line 1609
    :goto_0
    iget v6, p0, Lcom/android/launcher3/PagedView;->Gb:F

    iget v7, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    iget v8, p0, Lcom/android/launcher3/PagedView;->Ga:F

    add-float/2addr v7, v8

    sub-float/2addr v7, p1

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result p1

    add-float/2addr v6, p1

    iput v6, p0, Lcom/android/launcher3/PagedView;->Gb:F

    .line 1611
    iget p1, p0, Lcom/android/launcher3/PagedView;->Gb:F

    const/high16 v6, 0x41c80000    # 25.0f

    cmpl-float p1, p1, v6

    if-lez p1, :cond_8

    .line 1612
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ap(I)Z

    move-result p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    goto :goto_1

    :cond_8
    const/4 p1, 0x0

    .line 1614
    :goto_1
    iget-boolean v6, p0, Lcom/android/launcher3/PagedView;->FH:Z

    if-nez v6, :cond_17

    .line 1619
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v6

    int-to-float v6, v6

    const v7, 0x3ea8f5c3    # 0.33f

    mul-float v4, v4, v7

    cmpl-float v4, v6, v4

    if-lez v4, :cond_9

    int-to-float v4, v0

    .line 1620
    invoke-static {v4}, Ljava/lang/Math;->signum(F)F

    move-result v4

    int-to-float v6, v1

    invoke-static {v6}, Ljava/lang/Math;->signum(F)F

    move-result v6

    cmpl-float v4, v4, v6

    if-eqz v4, :cond_9

    if-eqz p1, :cond_9

    const/4 v4, 0x1

    goto :goto_2

    :cond_9
    const/4 v4, 0x0

    .line 1629
    :goto_2
    iget-boolean v6, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz v6, :cond_b

    if-lez v1, :cond_a

    :goto_3
    const/4 v1, 0x1

    goto :goto_4

    :cond_a
    const/4 v1, 0x0

    goto :goto_4

    :cond_b
    if-gez v1, :cond_a

    goto :goto_3

    .line 1630
    :goto_4
    iget-boolean v6, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz v6, :cond_c

    if-lez v0, :cond_d

    :goto_5
    const/4 v3, 0x1

    goto :goto_6

    :cond_c
    if-gez v0, :cond_d

    goto :goto_5

    :cond_d
    :goto_6
    if-eqz v5, :cond_e

    if-nez v1, :cond_e

    if-eqz p1, :cond_f

    :cond_e
    if-eqz p1, :cond_12

    if-nez v3, :cond_12

    .line 1631
    :cond_f
    iget v6, p0, Lcom/android/launcher3/PagedView;->FN:I

    if-lez v6, :cond_12

    if-eqz v4, :cond_10

    .line 1633
    iget p1, p0, Lcom/android/launcher3/PagedView;->FN:I

    goto :goto_7

    :cond_10
    iget p1, p0, Lcom/android/launcher3/PagedView;->FN:I

    sub-int/2addr p1, v2

    .line 1634
    :goto_7
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ao(I)Z

    move-result v1

    if-nez v1, :cond_11

    .line 1635
    iget p1, p0, Lcom/android/launcher3/PagedView;->FN:I

    .line 1637
    :cond_11
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/PagedView;->t(II)V

    goto :goto_9

    :cond_12
    if-eqz v5, :cond_13

    if-eqz v1, :cond_13

    if-eqz p1, :cond_14

    :cond_13
    if-eqz p1, :cond_16

    if-eqz v3, :cond_16

    .line 1638
    :cond_14
    iget p1, p0, Lcom/android/launcher3/PagedView;->FN:I

    .line 1640
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v1

    sub-int/2addr v1, v2

    if-ge p1, v1, :cond_16

    if-eqz v4, :cond_15

    .line 1641
    iget p1, p0, Lcom/android/launcher3/PagedView;->FN:I

    goto :goto_8

    :cond_15
    iget p1, p0, Lcom/android/launcher3/PagedView;->FN:I

    add-int/2addr p1, v2

    .line 1642
    :goto_8
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/PagedView;->t(II)V

    goto :goto_9

    .line 1644
    :cond_16
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lP()V

    goto :goto_9

    .line 1647
    :cond_17
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {p1}, Lcom/android/launcher3/ak;->isFinished()Z

    move-result p1

    if-nez p1, :cond_18

    .line 1648
    invoke-direct {p0, v2}, Lcom/android/launcher3/PagedView;->an(Z)V

    .line 1651
    :cond_18
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScaleX()F

    move-result p1

    neg-int v0, v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    float-to-int v6, v0

    .line 1653
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    float-to-int v4, v0

    .line 1655
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    iget-object v1, p0, Lcom/android/launcher3/PagedView;->FS:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ak;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1656
    iget-object v3, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    .line 1657
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollY()I

    move-result v5

    const/4 v7, 0x0

    const/high16 v8, -0x80000000

    const v9, 0x7fffffff

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 1656
    invoke-virtual/range {v3 .. v11}, Lcom/android/launcher3/ak;->fling(IIIIIIII)V

    .line 1658
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v0}, Lcom/android/launcher3/ak;->getFinalX()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, p1

    float-to-int p1, v0

    invoke-direct {p0, p1}, Lcom/android/launcher3/PagedView;->aq(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/PagedView;->FP:I

    .line 1659
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->invalidate()V

    .line 1661
    :goto_9
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->kr()V

    goto :goto_a

    .line 1662
    :cond_19
    iget v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_1b

    .line 1666
    iget p1, p0, Lcom/android/launcher3/PagedView;->FN:I

    sub-int/2addr p1, v2

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1667
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    if-eq p1, v0, :cond_1a

    .line 1668
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ar(I)V

    goto :goto_a

    .line 1670
    :cond_1a
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lP()V

    goto :goto_a

    .line 1672
    :cond_1b
    iget v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    const/4 v4, 0x3

    if-ne v0, v4, :cond_1d

    .line 1676
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result p1

    sub-int/2addr p1, v2

    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    add-int/2addr v0, v2

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1677
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    if-eq p1, v0, :cond_1c

    .line 1678
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ar(I)V

    goto :goto_a

    .line 1680
    :cond_1c
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lP()V

    goto :goto_a

    .line 1682
    :cond_1d
    iget v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    if-ne v0, v1, :cond_1e

    .line 1684
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    .line 1685
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/PagedView;->mLastMotionY:F

    .line 1689
    iget p1, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    iget v0, p0, Lcom/android/launcher3/PagedView;->mLastMotionY:F

    invoke-direct {p0, p0, p1, v0}, Lcom/android/launcher3/PagedView;->a(Landroid/view/View;FF)[F

    move-result-object p1

    .line 1690
    aget v0, p1, v3

    iput v0, p0, Lcom/android/launcher3/PagedView;->FU:F

    .line 1691
    aget p1, p1, v2

    iput p1, p0, Lcom/android/launcher3/PagedView;->FV:F

    .line 1692
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lw()V

    goto :goto_a

    .line 1694
    :cond_1e
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gc:Z

    if-nez v0, :cond_1f

    .line 1695
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->h(Landroid/view/MotionEvent;)V

    .line 1700
    :cond_1f
    :goto_a
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gz:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1702
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lO()V

    goto :goto_b

    .line 1464
    :pswitch_3
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v0}, Lcom/android/launcher3/ak;->isFinished()Z

    move-result v0

    if-nez v0, :cond_20

    .line 1465
    invoke-direct {p0, v3}, Lcom/android/launcher3/PagedView;->an(Z)V

    .line 1469
    :cond_20
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    iput v0, p0, Lcom/android/launcher3/PagedView;->FW:F

    .line 1470
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/PagedView;->mLastMotionY:F

    iput v0, p0, Lcom/android/launcher3/PagedView;->FX:F

    .line 1471
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/android/launcher3/PagedView;->FY:F

    .line 1472
    iget v0, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    iget v1, p0, Lcom/android/launcher3/PagedView;->mLastMotionY:F

    invoke-direct {p0, p0, v0, v1}, Lcom/android/launcher3/PagedView;->a(Landroid/view/View;FF)[F

    move-result-object v0

    .line 1473
    aget v1, v0, v3

    iput v1, p0, Lcom/android/launcher3/PagedView;->FU:F

    .line 1474
    aget v0, v0, v2

    iput v0, p0, Lcom/android/launcher3/PagedView;->FV:F

    const/4 v0, 0x0

    .line 1475
    iput v0, p0, Lcom/android/launcher3/PagedView;->Ga:F

    .line 1476
    iput v0, p0, Lcom/android/launcher3/PagedView;->Gb:F

    .line 1477
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/PagedView;->mActivePointerId:I

    .line 1479
    iget p1, p0, Lcom/android/launcher3/PagedView;->Gj:I

    if-ne p1, v2, :cond_22

    .line 1480
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->kq()V

    .line 1481
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lz()V

    goto :goto_b

    .line 1714
    :cond_21
    invoke-direct {p0, p1}, Lcom/android/launcher3/PagedView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    .line 1715
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->releaseVelocityTracker()V

    :cond_22
    :goto_b
    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .locals 1

    .line 2216
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    return v0

    :cond_0
    const/16 p2, 0x1000

    if-eq p1, p2, :cond_2

    const/16 p2, 0x2000

    if-eq p1, p2, :cond_1

    goto :goto_0

    .line 2227
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPage()I

    move-result p1

    if-lez p1, :cond_3

    .line 2228
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lR()V

    return v0

    .line 2221
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPage()I

    move-result p1

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result p2

    sub-int/2addr p2, v0

    if-ge p1, p2, :cond_3

    .line 2222
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lS()V

    return v0

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public performLongClick()Z
    .locals 1

    const/4 v0, 0x1

    .line 2023
    iput-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gc:Z

    .line 2024
    invoke-super {p0}, Landroid/view/ViewGroup;->performLongClick()Z

    move-result v0

    return v0
.end method

.method public removeAllViewsInLayout()V
    .locals 2

    .line 993
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    if-eqz v0, :cond_0

    .line 994
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/pageindicators/PageIndicator;->setMarkersCount(I)V

    .line 997
    :cond_0
    invoke-super {p0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    return-void
.end method

.method public removeView(Landroid/view/View;)V
    .locals 0

    .line 972
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lJ()V

    .line 973
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public removeViewAt(I)V
    .locals 0

    .line 986
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lJ()V

    .line 987
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    return-void
.end method

.method public removeViewInLayout(Landroid/view/View;)V
    .locals 0

    .line 979
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lJ()V

    .line 980
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    return-void
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 1821
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V

    .line 1822
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->indexOfChild(Landroid/view/View;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ai(I)I

    move-result p1

    if-ltz p1, :cond_0

    .line 1823
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getCurrentPage()I

    move-result p2

    if-eq p1, p2, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->isInTouchMode()Z

    move-result p2

    if-nez p2, :cond_0

    .line 1824
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ar(I)V

    :cond_0
    return-void
.end method

.method public requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z
    .locals 0

    .line 1015
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->indexOfChild(Landroid/view/View;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ai(I)I

    move-result p1

    .line 1016
    iget p2, p0, Lcom/android/launcher3/PagedView;->FN:I

    if-ne p1, p2, :cond_1

    iget-object p2, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {p2}, Lcom/android/launcher3/ak;->isFinished()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 1017
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ar(I)V

    const/4 p1, 0x1

    return p1
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1124
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1126
    invoke-virtual {v0}, Landroid/view/View;->cancelLongPress()V

    .line 1129
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->requestDisallowInterceptTouchEvent(Z)V

    return-void
.end method

.method public scrollBy(II)V
    .locals 1

    .line 501
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getUnboundedScrollX()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollY()I

    move-result p1

    add-int/2addr p1, p2

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/PagedView;->scrollTo(II)V

    return-void
.end method

.method public scrollTo(II)V
    .locals 4

    .line 507
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->FH:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 510
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v0}, Lcom/android/launcher3/ak;->isFinished()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/android/launcher3/PagedView;->FJ:I

    if-gt p1, v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/PagedView;->FI:I

    if-ge p1, v0, :cond_1

    .line 512
    :cond_0
    invoke-direct {p0, v1}, Lcom/android/launcher3/PagedView;->ao(Z)V

    .line 515
    :cond_1
    iget v0, p0, Lcom/android/launcher3/PagedView;->FJ:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 516
    iget v0, p0, Lcom/android/launcher3/PagedView;->FI:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 519
    :cond_2
    iput p1, p0, Lcom/android/launcher3/PagedView;->Gp:I

    .line 521
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/android/launcher3/PagedView;->FQ:I

    if-le p1, v0, :cond_3

    :goto_0
    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    :cond_4
    if-gez p1, :cond_3

    goto :goto_0

    .line 522
    :goto_1
    iget-boolean v3, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz v3, :cond_6

    if-gez p1, :cond_5

    :goto_2
    const/4 v3, 0x1

    goto :goto_3

    :cond_5
    const/4 v3, 0x0

    goto :goto_3

    :cond_6
    iget v3, p0, Lcom/android/launcher3/PagedView;->FQ:I

    if-le p1, v3, :cond_5

    goto :goto_2

    :goto_3
    if-eqz v0, :cond_9

    .line 524
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/android/launcher3/PagedView;->FQ:I

    goto :goto_4

    :cond_7
    const/4 v0, 0x0

    :goto_4
    invoke-super {p0, v0, p2}, Landroid/view/ViewGroup;->scrollTo(II)V

    .line 525
    iget-boolean p2, p0, Lcom/android/launcher3/PagedView;->Gk:Z

    if-eqz p2, :cond_e

    .line 526
    iput-boolean v2, p0, Lcom/android/launcher3/PagedView;->Gn:Z

    .line 527
    iget-boolean p2, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz p2, :cond_8

    .line 528
    iget p2, p0, Lcom/android/launcher3/PagedView;->FQ:I

    sub-int/2addr p1, p2

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->A(F)V

    goto :goto_6

    :cond_8
    int-to-float p1, p1

    .line 530
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->A(F)V

    goto :goto_6

    :cond_9
    if-eqz v3, :cond_c

    .line 534
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    goto :goto_5

    :cond_a
    iget v0, p0, Lcom/android/launcher3/PagedView;->FQ:I

    :goto_5
    invoke-super {p0, v0, p2}, Landroid/view/ViewGroup;->scrollTo(II)V

    .line 535
    iget-boolean p2, p0, Lcom/android/launcher3/PagedView;->Gk:Z

    if-eqz p2, :cond_e

    .line 536
    iput-boolean v2, p0, Lcom/android/launcher3/PagedView;->Gn:Z

    .line 537
    iget-boolean p2, p0, Lcom/android/launcher3/PagedView;->mIsRtl:Z

    if-eqz p2, :cond_b

    int-to-float p1, p1

    .line 538
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->A(F)V

    goto :goto_6

    .line 540
    :cond_b
    iget p2, p0, Lcom/android/launcher3/PagedView;->FQ:I

    sub-int/2addr p1, p2

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->A(F)V

    goto :goto_6

    .line 544
    :cond_c
    iget-boolean v0, p0, Lcom/android/launcher3/PagedView;->Gn:Z

    if-eqz v0, :cond_d

    const/4 v0, 0x0

    .line 545
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->A(F)V

    .line 546
    iput-boolean v1, p0, Lcom/android/launcher3/PagedView;->Gn:Z

    .line 548
    :cond_d
    iput p1, p0, Lcom/android/launcher3/PagedView;->Go:I

    .line 549
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->scrollTo(II)V

    .line 553
    :cond_e
    :goto_6
    invoke-virtual {p0, v2}, Lcom/android/launcher3/PagedView;->aq(Z)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 554
    iget p1, p0, Lcom/android/launcher3/PagedView;->FU:F

    iget p2, p0, Lcom/android/launcher3/PagedView;->FV:F

    invoke-direct {p0, p0, p1, p2}, Lcom/android/launcher3/PagedView;->b(Landroid/view/View;FF)[F

    move-result-object p1

    .line 555
    aget p2, p1, v1

    iput p2, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    .line 556
    aget p1, p1, v2

    iput p1, p0, Lcom/android/launcher3/PagedView;->mLastMotionY:F

    .line 557
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lw()V

    :cond_f
    return-void
.end method

.method public sendAccessibilityEvent(I)V
    .locals 1

    const/16 v0, 0x1000

    if-eq p1, v0, :cond_0

    .line 2204
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->sendAccessibilityEvent(I)V

    :cond_0
    return-void
.end method

.method public setCurrentPage(I)V
    .locals 1

    .line 415
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {v0}, Lcom/android/launcher3/ak;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 416
    invoke-direct {p0, v0}, Lcom/android/launcher3/PagedView;->an(Z)V

    .line 420
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 423
    :cond_1
    iget v0, p0, Lcom/android/launcher3/PagedView;->FN:I

    .line 424
    invoke-direct {p0, p1}, Lcom/android/launcher3/PagedView;->aj(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/PagedView;->FN:I

    .line 425
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lx()V

    .line 426
    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->ak(I)V

    .line 427
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->invalidate()V

    return-void
.end method

.method protected setDefaultInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 1

    .line 252
    iput-object p1, p0, Lcom/android/launcher3/PagedView;->FS:Landroid/view/animation/Interpolator;

    .line 253
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->FR:Lcom/android/launcher3/ak;

    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FS:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/ak;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method

.method protected setEnableOverscroll(Z)V
    .locals 0

    .line 1419
    iput-boolean p1, p0, Lcom/android/launcher3/PagedView;->Gk:Z

    return-void
.end method

.method public setIsDragToRemove(Z)V
    .locals 0

    .line 2430
    iput-boolean p1, p0, Lcom/android/launcher3/PagedView;->GQ:Z

    return-void
.end method

.method public setMinScale(F)V
    .locals 0

    .line 296
    iput p1, p0, Lcom/android/launcher3/PagedView;->Gw:F

    const/4 p1, 0x1

    .line 297
    iput-boolean p1, p0, Lcom/android/launcher3/PagedView;->Gx:Z

    .line 298
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->requestLayout()V

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 3

    .line 487
    iput-object p1, p0, Lcom/android/launcher3/PagedView;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    .line 488
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 490
    invoke-virtual {p0, v1}, Lcom/android/launcher3/PagedView;->ah(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 492
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public setOvershootTension(F)V
    .locals 1

    .line 2340
    iput p1, p0, Lcom/android/launcher3/PagedView;->GL:F

    .line 2341
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FS:Landroid/view/animation/Interpolator;

    instance-of v0, v0, Lcom/android/launcher3/PagedView$a;

    if-eqz v0, :cond_0

    .line 2342
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->FS:Landroid/view/animation/Interpolator;

    check-cast v0, Lcom/android/launcher3/PagedView$a;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/PagedView$a;->setTension(F)V

    :cond_0
    return-void
.end method

.method public setPageSpacing(I)V
    .locals 0

    .line 934
    iput p1, p0, Lcom/android/launcher3/PagedView;->FT:I

    .line 935
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->requestLayout()V

    return-void
.end method

.method public setScaleX(F)V
    .locals 2

    .line 303
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setScaleX(F)V

    const/4 p1, 0x1

    .line 304
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->aq(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 305
    iget v0, p0, Lcom/android/launcher3/PagedView;->FU:F

    iget v1, p0, Lcom/android/launcher3/PagedView;->FV:F

    invoke-direct {p0, p0, v0, v1}, Lcom/android/launcher3/PagedView;->b(Landroid/view/View;FF)[F

    move-result-object v0

    const/4 v1, 0x0

    .line 306
    aget v1, v0, v1

    iput v1, p0, Lcom/android/launcher3/PagedView;->mLastMotionX:F

    .line 307
    aget p1, v0, p1

    iput p1, p0, Lcom/android/launcher3/PagedView;->mLastMotionY:F

    .line 308
    invoke-direct {p0}, Lcom/android/launcher3/PagedView;->lw()V

    :cond_0
    return-void
.end method

.method public setScreenSnapDuration(I)V
    .locals 0

    .line 2348
    iput p1, p0, Lcom/android/launcher3/PagedView;->GM:I

    return-void
.end method

.method protected t(II)V
    .locals 5

    .line 1898
    invoke-direct {p0, p1}, Lcom/android/launcher3/PagedView;->aj(I)I

    move-result p1

    .line 1899
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 1901
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->am(I)I

    move-result v1

    .line 1902
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getUnboundedScrollX()I

    move-result v2

    sub-int/2addr v1, v2

    .line 1905
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    iget v3, p0, Lcom/android/launcher3/PagedView;->mMinFlingVelocity:I

    if-ge v2, v3, :cond_0

    const/16 p2, 0x2ee

    .line 1908
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/PagedView;->u(II)V

    return-void

    .line 1916
    :cond_0
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float v2, v2, v3

    mul-int/lit8 v4, v0, 0x2

    int-to-float v4, v4

    div-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    int-to-float v0, v0

    .line 1918
    invoke-direct {p0, v2}, Lcom/android/launcher3/PagedView;->distanceInfluenceForSnapDuration(F)F

    move-result v2

    mul-float v2, v2, v0

    add-float/2addr v0, v2

    .line 1920
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    .line 1921
    iget v2, p0, Lcom/android/launcher3/PagedView;->FL:I

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/high16 v2, 0x447a0000    # 1000.0f

    int-to-float p2, p2

    div-float/2addr v0, p2

    .line 1926
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p2

    mul-float p2, p2, v2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    mul-int/lit8 p2, p2, 0x4

    .line 1928
    invoke-virtual {p0, p1, v1, p2}, Lcom/android/launcher3/PagedView;->b(III)V

    return-void
.end method

.method protected u(II)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1940
    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/android/launcher3/PagedView;->a(IIZLandroid/animation/TimeInterpolator;)V

    return-void
.end method

.method public u(Landroid/view/View;)V
    .locals 2

    .line 257
    iget v0, p0, Lcom/android/launcher3/PagedView;->Gq:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    .line 258
    iget v0, p0, Lcom/android/launcher3/PagedView;->Gq:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/pageindicators/PageIndicator;

    iput-object p1, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    .line 259
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getChildCount()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/pageindicators/PageIndicator;->setMarkersCount(I)V

    .line 260
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageIndicatorDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/pageindicators/PageIndicator;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public v(Landroid/view/View;)V
    .locals 2

    .line 674
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lG()Lcom/android/launcher3/PagedView$LayoutParams;

    move-result-object v0

    const/4 v1, 0x1

    .line 675
    iput-boolean v1, v0, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    const/4 v1, 0x0

    .line 676
    invoke-super {p0, p1, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method protected w(F)V
    .locals 2

    const/4 v0, 0x0

    .line 1359
    invoke-static {p1, v0}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 1361
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getViewportWidth()I

    move-result v1

    invoke-static {p1, v1}, Lcom/android/launcher3/touch/a;->i(FI)I

    move-result v1

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    .line 1363
    iput v1, p0, Lcom/android/launcher3/PagedView;->Go:I

    .line 1364
    iget p1, p0, Lcom/android/launcher3/PagedView;->Go:I

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollY()I

    move-result v0

    invoke-super {p0, p1, v0}, Landroid/view/ViewGroup;->scrollTo(II)V

    goto :goto_0

    .line 1366
    :cond_1
    iget p1, p0, Lcom/android/launcher3/PagedView;->FQ:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/android/launcher3/PagedView;->Go:I

    .line 1367
    iget p1, p0, Lcom/android/launcher3/PagedView;->Go:I

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScrollY()I

    move-result v0

    invoke-super {p0, p1, v0}, Landroid/view/ViewGroup;->scrollTo(II)V

    .line 1369
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->invalidate()V

    return-void
.end method

.method protected w(Landroid/view/View;)Z
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x1

    return p1
.end method

.method public x(Landroid/view/View;)Z
    .locals 4

    .line 2109
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->indexOfChild(Landroid/view/View;)I

    move-result p1

    .line 2112
    iget v0, p0, Lcom/android/launcher3/PagedView;->Gj:I

    const/4 v1, 0x0

    if-nez v0, :cond_2

    if-gtz p1, :cond_0

    goto/16 :goto_0

    .line 2114
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aput v1, v0, v1

    .line 2115
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aput v2, v0, v3

    .line 2116
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/PagedView;->a([I)V

    .line 2117
    iput-boolean v3, p0, Lcom/android/launcher3/PagedView;->GB:Z

    .line 2120
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v0, v0, v1

    if-gt v0, p1, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gl:[I

    aget v0, v0, v3

    if-gt p1, v0, :cond_1

    .line 2123
    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    .line 2124
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScaleX()F

    move-result v2

    mul-float v0, v0, v2

    invoke-virtual {p1, v0}, Landroid/view/View;->setPivotX(F)V

    .line 2125
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    iget-object v0, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getScaleY()F

    move-result v1

    mul-float v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/view/View;->setPivotY(F)V

    .line 2126
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const v0, 0x3f866666    # 1.05f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x64

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2127
    iget-object p1, p0, Lcom/android/launcher3/PagedView;->Gy:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/android/launcher3/PagedView;->FZ:F

    .line 2128
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->getPageNearestToCenterOfScreen()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/PagedView;->ar(I)V

    .line 2129
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lM()V

    .line 2130
    invoke-virtual {p0}, Lcom/android/launcher3/PagedView;->lU()V

    return v3

    :cond_1
    return v1

    :cond_2
    :goto_0
    return v1
.end method

.method protected y(Landroid/view/View;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 2252
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected z(Landroid/view/View;)Lcom/android/launcher3/as$b;
    .locals 3

    .line 2400
    iget-object v0, p0, Lcom/android/launcher3/PagedView;->GO:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/as$b;

    .line 2401
    invoke-interface {v1, p1}, Lcom/android/launcher3/as$b;->t(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
