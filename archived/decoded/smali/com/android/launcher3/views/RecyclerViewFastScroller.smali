.class public Lcom/android/launcher3/views/RecyclerViewFastScroller;
.super Landroid/view/View;
.source "RecyclerViewFastScroller.java"


# static fields
.field private static final aoe:I = 0x4

.field private static final aof:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/views/RecyclerViewFastScroller;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final aog:I = 0x1e

.field private static final aoh:I = 0x96

.field private static final aoi:F = 0.75f


# instance fields
.field protected aoA:Lcom/android/launcher3/BaseRecyclerView;

.field private final aoj:I

.field private final aok:F

.field private final aol:Landroid/view/ViewConfiguration;

.field private aom:Landroid/animation/ObjectAnimator;

.field private final aon:Landroid/graphics/Paint;

.field protected final aoo:I

.field private final aop:Landroid/graphics/Paint;

.field private aoq:F

.field private aor:Z

.field private aos:Z

.field private final aot:Z

.field private aou:Z

.field protected aov:I

.field protected aow:I

.field private aox:Landroid/widget/TextView;

.field private aoy:Z

.field private aoz:Ljava/lang/String;

.field private mDownX:I

.field private mDownY:I

.field private mDy:I

.field private mLastY:I

.field private final mMaxWidth:I

.field private final mMinWidth:I

.field private mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 49
    new-instance v0, Lcom/android/launcher3/views/RecyclerViewFastScroller$1;

    const-class v1, Ljava/lang/Integer;

    const-string v2, "width"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/views/RecyclerViewFastScroller$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aof:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 109
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 113
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 117
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 72
    iput v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDy:I

    .line 121
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aop:Landroid/graphics/Paint;

    .line 122
    iget-object v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aop:Landroid/graphics/Paint;

    const v2, 0x1010036

    invoke-static {p1, v2}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 123
    iget-object v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aop:Landroid/graphics/Paint;

    const/16 v2, 0x1e

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 126
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aon:Landroid/graphics/Paint;

    .line 127
    iget-object v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aon:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 129
    iget-object v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aon:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 130
    iget-object v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aon:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 133
    invoke-virtual {p0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 134
    sget v2, Lcom/android/launcher3/ba$g;->fastscroll_track_min_width:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mMinWidth:I

    iput v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    .line 135
    sget v2, Lcom/android/launcher3/ba$g;->fastscroll_track_max_width:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mMaxWidth:I

    .line 137
    sget v2, Lcom/android/launcher3/ba$g;->fastscroll_thumb_padding:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoj:I

    .line 138
    sget v2, Lcom/android/launcher3/ba$g;->fastscroll_thumb_height:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoo:I

    .line 140
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    iput-object v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aol:Landroid/view/ViewConfiguration;

    .line 141
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x40800000    # 4.0f

    mul-float v1, v1, v2

    iput v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aok:F

    .line 143
    sget-object v1, Lcom/android/launcher3/ba$s;->RecyclerViewFastScroller:[I

    .line 144
    invoke-virtual {p1, p2, v1, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 145
    sget p2, Lcom/android/launcher3/ba$s;->RecyclerViewFastScroller_canThumbDetach:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aot:Z

    .line 146
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private Y(II)V
    .locals 2

    .line 268
    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    invoke-virtual {v0}, Lcom/android/launcher3/BaseRecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 269
    iput-boolean v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aor:Z

    .line 270
    iget-boolean v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aot:Z

    if-eqz v0, :cond_0

    .line 271
    iput-boolean v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aos:Z

    .line 273
    :cond_0
    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aov:I

    sub-int/2addr p2, p1

    add-int/2addr v0, p2

    iput v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aov:I

    .line 274
    invoke-direct {p0, v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aU(Z)V

    .line 275
    invoke-direct {p0, v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aT(Z)V

    return-void
.end method

.method private Z(II)V
    .locals 2

    .line 280
    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    invoke-virtual {v0}, Lcom/android/launcher3/BaseRecyclerView;->getScrollbarTrackHeight()I

    move-result v0

    iget v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoo:I

    sub-int/2addr v0, v1

    .line 281
    iget v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aov:I

    sub-int/2addr p2, v1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v1, 0x0

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    .line 282
    iget-object v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    int-to-float v0, v0

    div-float v0, p2, v0

    invoke-virtual {v1, v0}, Lcom/android/launcher3/BaseRecyclerView;->m(F)Ljava/lang/String;

    move-result-object v0

    .line 283
    iget-object v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoz:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 284
    iput-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoz:Ljava/lang/String;

    .line 285
    iget-object v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aox:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aU(Z)V

    .line 288
    invoke-direct {p0, p1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->bL(I)V

    .line 289
    iput p2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoq:F

    .line 290
    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoq:F

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->setThumbOffsetY(I)V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/views/RecyclerViewFastScroller;)I
    .locals 0

    .line 45
    iget p0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    return p0
.end method

.method static synthetic a(Lcom/android/launcher3/views/RecyclerViewFastScroller;I)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->setTrackWidth(I)V

    return-void
.end method

.method private aT(Z)V
    .locals 3

    .line 334
    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aom:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_0

    .line 335
    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aom:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 338
    :cond_0
    sget-object v0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aof:Landroid/util/Property;

    const/4 v1, 0x1

    new-array v1, v1, [I

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mMaxWidth:I

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mMinWidth:I

    :goto_0
    aput p1, v1, v2

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aom:Landroid/animation/ObjectAnimator;

    .line 340
    iget-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aom:Landroid/animation/ObjectAnimator;

    const-wide/16 v0, 0x96

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 341
    iget-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aom:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method private aU(Z)V
    .locals 3

    .line 369
    iget-boolean v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoy:Z

    if-eq v0, p1, :cond_2

    .line 370
    iput-boolean p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoy:Z

    .line 371
    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aox:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 372
    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aox:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_1

    const-wide/16 v1, 0xc8

    goto :goto_1

    :cond_1
    const-wide/16 v1, 0x96

    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_2
    return-void
.end method

.method private aa(II)Z
    .locals 1

    .line 348
    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    invoke-virtual {v0}, Lcom/android/launcher3/BaseRecyclerView;->getPaddingTop()I

    move-result v0

    sub-int/2addr p2, v0

    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aow:I

    sub-int/2addr p2, v0

    if-ltz p1, :cond_0

    .line 350
    invoke-virtual {p0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->getWidth()I

    move-result v0

    if-ge p1, v0, :cond_0

    if-ltz p2, :cond_0

    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoo:I

    if-gt p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method static synthetic b(Lcom/android/launcher3/views/RecyclerViewFastScroller;I)I
    .locals 0

    .line 45
    iput p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDy:I

    return p1
.end method

.method private bL(I)V
    .locals 4

    .line 377
    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aox:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getHeight()I

    move-result v0

    int-to-float p1, p1

    int-to-float v1, v0

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float v1, v1, v2

    sub-float/2addr p1, v1

    .line 378
    iget-object v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    .line 379
    invoke-virtual {v1}, Lcom/android/launcher3/BaseRecyclerView;->getPaddingTop()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr p1, v1

    .line 380
    iget v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mMaxWidth:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    .line 381
    invoke-virtual {v2}, Lcom/android/launcher3/BaseRecyclerView;->getScrollbarTrackHeight()I

    move-result v2

    iget v3, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mMaxWidth:I

    sub-int/2addr v2, v3

    sub-int/2addr v2, v0

    int-to-float v0, v2

    .line 380
    invoke-static {p1, v1, v0}, Lcom/android/launcher3/bf;->b(FFF)F

    move-result p1

    .line 382
    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aox:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTranslationY(F)V

    return-void
.end method

.method private setTrackWidth(I)V
    .locals 1

    .line 186
    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    if-ne v0, p1, :cond_0

    return-void

    .line 189
    :cond_0
    iput p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    .line 190
    invoke-virtual {p0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->invalidate()V

    return-void
.end method


# virtual methods
.method public C(II)Z
    .locals 0

    .line 358
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aa(II)Z

    move-result p1

    return p1
.end method

.method public bK(I)Z
    .locals 2

    .line 365
    invoke-virtual {p0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mMaxWidth:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    if-lt p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mMaxWidth:I

    add-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public f(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 210
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 211
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    .line 212
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 237
    :pswitch_0
    iput v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mLastY:I

    .line 241
    iget-boolean p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aou:Z

    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDownY:I

    sub-int v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget-object v3, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aol:Landroid/view/ViewConfiguration;

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I

    move-result v3

    if-le v0, v3, :cond_0

    const/4 v2, 0x1

    :cond_0
    or-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aou:Z

    .line 242
    iget-boolean p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aor:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aou:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    invoke-virtual {p1}, Lcom/android/launcher3/BaseRecyclerView;->ha()Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDownX:I

    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mLastY:I

    .line 243
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aa(II)Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDownY:I

    sub-int p1, v1, p1

    .line 244
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aol:Landroid/view/ViewConfiguration;

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    if-le p1, v0, :cond_1

    .line 245
    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDownY:I

    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mLastY:I

    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->Y(II)V

    .line 247
    :cond_1
    iget-boolean p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aor:Z

    if-eqz p1, :cond_4

    .line 248
    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mLastY:I

    invoke-direct {p0, p1, v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->Z(II)V

    goto :goto_0

    .line 253
    :pswitch_1
    iget-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    invoke-virtual {p1}, Lcom/android/launcher3/BaseRecyclerView;->hb()V

    .line 254
    iput v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aov:I

    const/4 p1, 0x0

    .line 255
    iput p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoq:F

    .line 256
    iput-boolean v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aou:Z

    .line 257
    iget-boolean p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aor:Z

    if-eqz p1, :cond_4

    .line 258
    iput-boolean v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aor:Z

    .line 259
    invoke-direct {p0, v2}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aU(Z)V

    .line 260
    invoke-direct {p0, v2}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aT(Z)V

    goto :goto_0

    .line 216
    :pswitch_2
    iput-boolean v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aor:Z

    .line 218
    iput v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDownX:I

    .line 219
    iput v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mLastY:I

    iput v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDownY:I

    .line 221
    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDy:I

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    int-to-float p1, p1

    iget v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aok:F

    cmpg-float p1, p1, v2

    if-gez p1, :cond_2

    iget-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    .line 222
    invoke-virtual {p1}, Lcom/android/launcher3/BaseRecyclerView;->getScrollState()I

    move-result p1

    if-eqz p1, :cond_2

    .line 225
    iget-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    invoke-virtual {p1}, Lcom/android/launcher3/BaseRecyclerView;->stopScroll()V

    .line 227
    :cond_2
    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aa(II)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 228
    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDownY:I

    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aow:I

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aov:I

    goto :goto_0

    .line 229
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    .line 230
    invoke-virtual {p1}, Lcom/android/launcher3/BaseRecyclerView;->ha()Z

    move-result p1

    if-eqz p1, :cond_4

    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDownX:I

    .line 231
    invoke-virtual {p0, p1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->bK(I)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 232
    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mDownY:I

    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mLastY:I

    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->Y(II)V

    .line 233
    iget p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mLastY:I

    invoke-direct {p0, p1, v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->Z(II)V

    .line 264
    :cond_4
    :goto_0
    iget-boolean p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aor:Z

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

.method public getThumbHeight()I
    .locals 1

    .line 194
    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoo:I

    return v0
.end method

.method public getThumbOffsetY()I
    .locals 1

    .line 182
    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aow:I

    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 295
    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aow:I

    if-gez v0, :cond_0

    return-void

    .line 298
    :cond_0
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 300
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 301
    invoke-virtual {p0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    invoke-virtual {v3}, Lcom/android/launcher3/BaseRecyclerView;->getPaddingTop()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 303
    iget v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    neg-float v4, v2

    const/4 v5, 0x0

    .line 304
    iget-object v3, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    invoke-virtual {v3}, Lcom/android/launcher3/BaseRecyclerView;->getScrollbarTrackHeight()I

    move-result v3

    int-to-float v7, v3

    iget v3, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    int-to-float v8, v3

    iget v3, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    int-to-float v9, v3

    iget-object v10, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aop:Landroid/graphics/Paint;

    move-object v3, p1

    move v6, v2

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 307
    iget v3, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aow:I

    int-to-float v3, v3

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 308
    iget v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoj:I

    int-to-float v1, v1

    add-float v6, v2, v1

    .line 309
    iget v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    iget v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoj:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoj:I

    add-int/2addr v1, v2

    int-to-float v9, v1

    neg-float v4, v6

    .line 310
    iget v1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoo:I

    int-to-float v7, v1

    iget-object v10, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aon:Landroid/graphics/Paint;

    move-object v3, p1

    move v8, v9

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 311
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_0

    .line 313
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 314
    invoke-virtual {p0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget-object v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    invoke-virtual {v2}, Lcom/android/launcher3/BaseRecyclerView;->getPaddingTop()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 316
    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    .line 317
    new-instance v2, Landroid/graphics/RectF;

    neg-float v3, v0

    iget-object v4, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    .line 318
    invoke-virtual {v4}, Lcom/android/launcher3/BaseRecyclerView;->getScrollbarTrackHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v2, v3, v1, v0, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v3, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    int-to-float v3, v3

    iget v4, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aop:Landroid/graphics/Paint;

    .line 317
    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 320
    iget v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aow:I

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 321
    iget v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoj:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    .line 322
    iget v2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->mWidth:I

    iget v3, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoj:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoj:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    .line 323
    new-instance v3, Landroid/graphics/RectF;

    neg-float v4, v0

    iget v5, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoo:I

    int-to-float v5, v5

    invoke-direct {v3, v4, v1, v0, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aon:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 325
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :goto_0
    return-void
.end method

.method public setRecyclerView(Lcom/android/launcher3/BaseRecyclerView;Landroid/widget/TextView;)V
    .locals 2

    .line 150
    iput-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    .line 151
    iget-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    new-instance v0, Lcom/android/launcher3/views/RecyclerViewFastScroller$2;

    invoke-direct {v0, p0}, Lcom/android/launcher3/views/RecyclerViewFastScroller$2;-><init>(Lcom/android/launcher3/views/RecyclerViewFastScroller;)V

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BaseRecyclerView;->addOnScrollListener(Landroid/support/v7/widget/RecyclerView$OnScrollListener;)V

    .line 164
    iput-object p2, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aox:Landroid/widget/TextView;

    .line 165
    iget-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aox:Landroid/widget/TextView;

    new-instance p2, Lcom/android/launcher3/graphics/FastScrollThumbDrawable;

    iget-object v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aon:Landroid/graphics/Paint;

    .line 166
    invoke-virtual {p0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v1

    invoke-direct {p2, v0, v1}, Lcom/android/launcher3/graphics/FastScrollThumbDrawable;-><init>(Landroid/graphics/Paint;Z)V

    .line 165
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setThumbOffsetY(I)V
    .locals 1

    .line 174
    iget v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aow:I

    if-ne v0, p1, :cond_0

    return-void

    .line 177
    :cond_0
    iput p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aow:I

    .line 178
    invoke-virtual {p0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->invalidate()V

    return-void
.end method

.method public tu()V
    .locals 1

    const/4 v0, 0x0

    .line 170
    iput-boolean v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aos:Z

    return-void
.end method

.method public tv()Z
    .locals 1

    .line 198
    iget-boolean v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aor:Z

    return v0
.end method

.method public tw()Z
    .locals 1

    .line 202
    iget-boolean v0, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aos:Z

    return v0
.end method
