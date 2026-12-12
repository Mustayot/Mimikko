.class public Lcom/android/launcher3/allapps/AllAppsRecyclerView;
.super Lcom/android/launcher3/BaseRecyclerView;
.source "AllAppsRecyclerView.java"

# interfaces
.implements Ldef/he$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;,
        Lcom/android/launcher3/allapps/AllAppsRecyclerView$b;
    }
.end annotation


# static fields
.field public static final Pk:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/allapps/AllAppsRecyclerView;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private NW:Lcom/android/launcher3/allapps/e;

.field private Od:I

.field private Of:Ldef/gr;

.field private Pc:Lcom/android/launcher3/allapps/c;

.field private Pd:Landroid/util/SparseIntArray;

.field private Pe:Landroid/util/SparseIntArray;

.field private Pf:Lcom/android/launcher3/allapps/a;

.field private Pg:I

.field private Ph:Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;

.field private Pi:Lcom/android/launcher3/touch/SwipeDetector;

.field private Pj:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 73
    new-instance v0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$1;

    const-class v1, Ljava/lang/Float;

    const-string v2, "appsRecyclerViewContentTransY"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pk:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 87
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 91
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 95
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 100
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/BaseRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 61
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pd:Landroid/util/SparseIntArray;

    .line 62
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pe:Landroid/util/SparseIntArray;

    const/4 p1, 0x0

    .line 72
    iput p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pj:F

    .line 101
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 102
    invoke-virtual {p0, p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->addOnItemTouchListener(Landroid/support/v7/widget/RecyclerView$OnItemTouchListener;)V

    .line 103
    sget p2, Lcom/android/launcher3/ba$g;->all_apps_empty_search_bg_top_offset:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pg:I

    .line 106
    new-instance p1, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;-><init>(Lcom/android/launcher3/allapps/AllAppsRecyclerView;Lcom/android/launcher3/allapps/AllAppsRecyclerView$1;)V

    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Ph:Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;

    .line 107
    new-instance p1, Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object p3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Ph:Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;

    sget-object p4, Lcom/android/launcher3/touch/SwipeDetector;->ako:Lcom/android/launcher3/touch/SwipeDetector$a;

    invoke-direct {p1, p2, p3, p4}, Lcom/android/launcher3/touch/SwipeDetector;-><init>(Landroid/content/Context;Lcom/android/launcher3/touch/SwipeDetector$b;Lcom/android/launcher3/touch/SwipeDetector$a;)V

    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pi:Lcom/android/launcher3/touch/SwipeDetector;

    .line 108
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pi:Lcom/android/launcher3/touch/SwipeDetector;

    const/4 p2, 0x3

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Lcom/android/launcher3/touch/SwipeDetector;->d(IZ)V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)Landroid/util/SparseIntArray;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pe:Landroid/util/SparseIntArray;

    return-object p0
.end method

.method private varargs a(Lcom/android/launcher3/allapps/AllAppsGridAdapter;II[I)V
    .locals 3

    const/4 v0, 0x0

    .line 187
    aget v1, p4, v0

    invoke-virtual {p1, p0, v1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->b(Landroid/view/ViewGroup;I)Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    move-result-object p1

    iget-object p1, p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->itemView:Landroid/view/View;

    .line 188
    invoke-virtual {p1, p2, p3}, Landroid/view/View;->measure(II)V

    .line 189
    array-length p2, p4

    :goto_0
    if-ge v0, p2, :cond_0

    aget p3, p4, v0

    .line 190
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pd:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    invoke-virtual {v1, p3, v2}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Ph:Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;

    return-object p0
.end method

.method static synthetic c(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)Ldef/gr;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Of:Ldef/gr;

    return-object p0
.end method

.method static synthetic d(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)Lcom/android/launcher3/views/RecyclerViewFastScroller;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    return-object p0
.end method

.method private nT()V
    .locals 5

    .line 511
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    if-nez v0, :cond_0

    return-void

    .line 516
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getMeasuredWidth()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    invoke-virtual {v1}, Lcom/android/launcher3/allapps/a;->getIntrinsicWidth()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 517
    iget v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pg:I

    .line 518
    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    iget-object v3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    .line 519
    invoke-virtual {v3}, Lcom/android/launcher3/allapps/a;->getIntrinsicWidth()I

    move-result v3

    add-int/2addr v3, v0

    iget-object v4, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    .line 520
    invoke-virtual {v4}, Lcom/android/launcher3/allapps/a;->getIntrinsicHeight()I

    move-result v4

    add-int/2addr v4, v1

    .line 518
    invoke-virtual {v2, v0, v1, v3, v4}, Lcom/android/launcher3/allapps/a;->setBounds(IIII)V

    return-void
.end method


# virtual methods
.method public M(I)V
    .locals 6

    .line 378
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object v0

    .line 381
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_7

    iget v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Od:I

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 387
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getCurrentScrollY()I

    move-result v0

    if-gez v0, :cond_1

    .line 389
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {p1, v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->setThumbOffsetY(I)V

    return-void

    .line 394
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getAvailableScrollBarHeight()I

    move-result v2

    .line 395
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getAvailableScrollHeight()I

    move-result v3

    if-gtz v3, :cond_2

    .line 397
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {p1, v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->setThumbOffsetY(I)V

    return-void

    .line 401
    :cond_2
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->tw()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 402
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->tv()Z

    move-result v1

    if-nez v1, :cond_6

    int-to-float v0, v0

    int-to-float v1, v3

    div-float/2addr v0, v1

    int-to-float v1, v2

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 409
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->getThumbOffsetY()I

    move-result v1

    sub-int v3, v0, v1

    mul-int v4, v3, p1

    int-to-float v4, v4

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_4

    if-gez p1, :cond_3

    mul-int p1, p1, v1

    int-to-float p1, p1

    int-to-float v4, v0

    div-float/2addr p1, v4

    float-to-int p1, p1

    .line 419
    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/2addr v1, p1

    goto :goto_0

    :cond_3
    sub-int v4, v2, v1

    mul-int p1, p1, v4

    int-to-float p1, p1

    sub-int v4, v2, v0

    int-to-float v4, v4

    div-float/2addr p1, v4

    float-to-int p1, p1

    .line 423
    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    add-int/2addr v1, p1

    :goto_0
    const/4 p1, 0x0

    .line 425
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 426
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->setThumbOffsetY(I)V

    if-ne v0, p1, :cond_6

    .line 428
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {p1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->tu()V

    goto :goto_1

    .line 434
    :cond_4
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {p1, v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->setThumbOffsetY(I)V

    goto :goto_1

    .line 438
    :cond_5
    invoke-virtual {p0, v0, v3}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->h(II)V

    :cond_6
    :goto_1
    return-void

    .line 382
    :cond_7
    :goto_2
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {p1, v1}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->setThumbOffsetY(I)V

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 1

    .line 247
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {p2}, Lcom/android/launcher3/allapps/e;->oi()Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p1, 0x8

    .line 248
    iput p1, p4, Ldef/hl$f;->containerType:I

    goto :goto_0

    .line 250
    :cond_0
    instance-of p2, p1, Lcom/android/launcher3/BubbleTextView;

    const/4 v0, 0x4

    if-eqz p2, :cond_1

    .line 251
    check-cast p1, Lcom/android/launcher3/BubbleTextView;

    .line 252
    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getChildPosition(Landroid/view/View;)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_1

    .line 254
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {p2}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object p2

    .line 255
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/allapps/e$a;

    .line 256
    iget p2, p1, Lcom/android/launcher3/allapps/e$a;->Qq:I

    if-ne p2, v0, :cond_1

    const/4 p2, 0x7

    .line 257
    iput p2, p4, Ldef/hl$f;->containerType:I

    .line 258
    iget p1, p1, Lcom/android/launcher3/allapps/e$a;->Qt:I

    iput p1, p3, Ldef/hl$f;->alL:I

    return-void

    .line 263
    :cond_1
    iput v0, p4, Ldef/hl$f;->containerType:I

    :goto_0
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 217
    iget v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pj:F

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 218
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseRecyclerView;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 219
    iget v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pj:F

    neg-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    return-void
.end method

.method public f(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)V
    .locals 6

    const/4 v0, 0x2

    .line 160
    invoke-virtual {p1, p0, v0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->b(Landroid/view/ViewGroup;I)Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    move-result-object v1

    iget-object v1, v1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->itemView:Landroid/view/View;

    .line 161
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 162
    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pd:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v0, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 163
    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pd:Landroid/util/SparseIntArray;

    const/4 v3, 0x4

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 166
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v2, -0x80000000

    .line 165
    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 168
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 167
    invoke-static {v3, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 170
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->a(Lcom/android/launcher3/allapps/AllAppsGridAdapter;II[I)V

    const/4 v0, 0x1

    .line 173
    new-array v3, v0, [I

    const/4 v4, 0x0

    const/16 v5, 0x10

    aput v5, v3, v4

    invoke-direct {p0, p1, v1, v2, v3}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->a(Lcom/android/launcher3/allapps/AllAppsGridAdapter;II[I)V

    .line 175
    new-array v0, v0, [I

    const/16 v3, 0x8

    aput v3, v0, v4

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->a(Lcom/android/launcher3/allapps/AllAppsGridAdapter;II[I)V

    return-void

    nop

    :array_0
    .array-data 4
        0x40
        0x20
    .end array-data
.end method

.method public getApps()Lcom/android/launcher3/allapps/e;
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    return-object v0
.end method

.method protected getAvailableScrollHeight()I
    .locals 3

    .line 503
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getPaddingTop()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v1}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->z(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 504
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method protected getBottomFadingEdgeStrength()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getContentTranslationY()F
    .locals 1

    .line 223
    iget v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pj:F

    return v0
.end method

.method public getCurrentScrollY()I
    .locals 4

    .line 452
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object v0

    .line 453
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_2

    iget v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Od:I

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 458
    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 459
    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getChildPosition(Landroid/view/View;)I

    move-result v2

    if-ne v2, v1, :cond_1

    return v1

    .line 463
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getPaddingTop()I

    move-result v1

    .line 464
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v0

    invoke-virtual {p0, v2, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->z(II)I

    move-result v0

    add-int/2addr v1, v0

    return v1

    :cond_2
    :goto_0
    return v1
.end method

.method protected getTopPaddingOffset()I
    .locals 1

    .line 370
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getPaddingTop()I

    move-result v0

    neg-int v0, v0

    return v0
.end method

.method public ha()Z
    .locals 1

    .line 446
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->oi()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public hb()V
    .locals 1

    .line 342
    invoke-super {p0}, Lcom/android/launcher3/BaseRecyclerView;->hb()V

    .line 343
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pc:Lcom/android/launcher3/allapps/c;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/c;->hb()V

    return-void
.end method

.method protected isPaddingOffsetRequired()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public m(F)Ljava/lang/String;
    .locals 6

    .line 304
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->og()I

    move-result v0

    if-nez v0, :cond_0

    const-string p1, ""

    return-object p1

    .line 308
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/LinearLayoutManager;

    .line 310
    invoke-virtual {v0}, Landroid/support/v7/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v1

    :goto_0
    invoke-virtual {v0}, Landroid/support/v7/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 311
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v2

    .line 312
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    const-string v3, "AllAppsRecyclerView"

    .line 313
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "v.text = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 319
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->stopScroll()V

    .line 322
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    .line 323
    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->oe()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 324
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/allapps/e$b;

    const/4 v2, 0x1

    .line 325
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 326
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/allapps/e$b;

    .line 327
    iget v4, v3, Lcom/android/launcher3/allapps/e$b;->Qx:F

    cmpl-float v4, v4, p1

    if-lez v4, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    move-object v1, v3

    goto :goto_1

    .line 334
    :cond_4
    :goto_2
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getCurrentScrollY()I

    move-result p1

    .line 335
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getAvailableScrollHeight()I

    move-result v0

    .line 336
    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pc:Lcom/android/launcher3/allapps/c;

    invoke-virtual {v2, p1, v0, v1}, Lcom/android/launcher3/allapps/c;->a(IILcom/android/launcher3/allapps/e$b;)Z

    .line 337
    iget-object p1, v1, Lcom/android/launcher3/allapps/e$b;->Qr:Ljava/lang/String;

    return-object p1
.end method

.method public nR()V
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->rq:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-virtual {v0}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->tu()V

    :cond_0
    const/4 v0, 0x0

    .line 202
    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->scrollToPosition(I)V

    return-void
.end method

.method public nS()V
    .locals 3

    .line 269
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->nR()V

    .line 271
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->ok()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 272
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    if-nez v0, :cond_0

    .line 273
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/graphics/DrawableFactory;->get(Landroid/content/Context;)Lcom/android/launcher3/graphics/DrawableFactory;

    move-result-object v0

    .line 274
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/graphics/DrawableFactory;->getAllAppsBackground(Landroid/content/Context;)Lcom/android/launcher3/allapps/a;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    .line 275
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/a;->setAlpha(I)V

    .line 276
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/allapps/a;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 277
    invoke-direct {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->nT()V

    .line 279
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    const/high16 v1, 0x3f800000    # 1.0f

    const/16 v2, 0x96

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/allapps/a;->g(FI)V

    goto :goto_0

    .line 280
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    if-eqz v0, :cond_2

    .line 283
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/a;->G(F)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/a;->getAlpha()I

    move-result v0

    if-lez v0, :cond_0

    .line 209
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/allapps/a;->draw(Landroid/graphics/Canvas;)V

    .line 212
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseRecyclerView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 289
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pi:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/touch/SwipeDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 290
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseRecyclerView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Ph:Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->lQ()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-nez v0, :cond_2

    .line 291
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    .line 292
    invoke-virtual {v1}, Lcom/android/launcher3/allapps/a;->getAlpha()I

    move-result v1

    if-lez v1, :cond_2

    sget-boolean v1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v1, :cond_2

    .line 294
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v1, v2, p1}, Lcom/android/launcher3/allapps/a;->setHotspot(FF)V

    :cond_2
    return v0
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 242
    invoke-direct {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->nT()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pi:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/touch/SwipeDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 121
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Of:Ldef/gr;

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Of:Ldef/gr;

    invoke-virtual {v0, p1}, Ldef/gr;->addMovement(Landroid/view/MotionEvent;)V

    .line 124
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseRecyclerView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V
    .locals 1

    .line 348
    invoke-super {p0, p1}, Lcom/android/launcher3/BaseRecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 349
    new-instance v0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$2;

    invoke-direct {v0, p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$2;-><init>(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroid/support/v7/widget/RecyclerView$AdapterDataObserver;)V

    .line 354
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pc:Lcom/android/launcher3/allapps/c;

    check-cast p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/allapps/c;->a(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)V

    return-void
.end method

.method public setApps(Lcom/android/launcher3/allapps/e;)V
    .locals 1

    .line 131
    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    .line 132
    new-instance v0, Lcom/android/launcher3/allapps/c;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/allapps/c;-><init>(Lcom/android/launcher3/allapps/AllAppsRecyclerView;Lcom/android/launcher3/allapps/e;)V

    iput-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pc:Lcom/android/launcher3/allapps/c;

    return-void
.end method

.method public setContentTranslationY(F)V
    .locals 0

    .line 231
    iput p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pj:F

    .line 232
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->invalidate()V

    return-void
.end method

.method public setNumAppsPerRow(Lcom/android/launcher3/k;I)V
    .locals 2

    .line 143
    iput p2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Od:I

    .line 145
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getRecycledViewPool()Landroid/support/v7/widget/RecyclerView$RecycledViewPool;

    move-result-object p2

    .line 146
    iget v0, p1, Lcom/android/launcher3/k;->vc:I

    iget p1, p1, Lcom/android/launcher3/k;->wa:I

    div-int/2addr v0, p1

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    const/4 v0, 0x1

    const/16 v1, 0x8

    .line 147
    invoke-virtual {p2, v1, v0}, Landroid/support/v7/widget/RecyclerView$RecycledViewPool;->setMaxRecycledViews(II)V

    const/16 v1, 0x20

    .line 148
    invoke-virtual {p2, v1, v0}, Landroid/support/v7/widget/RecyclerView$RecycledViewPool;->setMaxRecycledViews(II)V

    const/16 v1, 0x10

    .line 149
    invoke-virtual {p2, v1, v0}, Landroid/support/v7/widget/RecyclerView$RecycledViewPool;->setMaxRecycledViews(II)V

    .line 150
    iget v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Od:I

    mul-int p1, p1, v1

    const/4 v1, 0x2

    invoke-virtual {p2, v1, p1}, Landroid/support/v7/widget/RecyclerView$RecycledViewPool;->setMaxRecycledViews(II)V

    .line 151
    iget p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Od:I

    const/4 v1, 0x4

    invoke-virtual {p2, v1, p1}, Landroid/support/v7/widget/RecyclerView$RecycledViewPool;->setMaxRecycledViews(II)V

    const/16 p1, 0x40

    .line 152
    invoke-virtual {p2, p1, v0}, Landroid/support/v7/widget/RecyclerView$RecycledViewPool;->setMaxRecycledViews(II)V

    return-void
.end method

.method public setSpringAnimationHandler(Ldef/gr;)V
    .locals 1

    .line 113
    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Of:Ldef/gr;

    .line 114
    new-instance p1, Lcom/android/launcher3/allapps/AllAppsRecyclerView$b;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$b;-><init>(Lcom/android/launcher3/allapps/AllAppsRecyclerView;Lcom/android/launcher3/allapps/AllAppsRecyclerView$1;)V

    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->addOnScrollListener(Landroid/support/v7/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pf:Lcom/android/launcher3/allapps/a;

    if-eq p1, v0, :cond_1

    invoke-super {p0, p1}, Lcom/android/launcher3/BaseRecyclerView;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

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

.method public z(II)I
    .locals 8

    .line 468
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->NW:Lcom/android/launcher3/allapps/e;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object v0

    .line 469
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 470
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/allapps/e$a;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 471
    :goto_0
    iget-object v2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pe:Landroid/util/SparseIntArray;

    const/4 v3, -0x1

    invoke-virtual {v2, p1, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    if-gez v2, :cond_5

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    if-ge v3, p1, :cond_4

    .line 475
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/allapps/e$a;

    .line 476
    iget v6, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-static {v6}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->aJ(I)Z

    move-result v6

    if-eqz v6, :cond_2

    if-eqz v1, :cond_1

    .line 478
    iget v6, v1, Lcom/android/launcher3/allapps/e$a;->Qq:I

    iget v7, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    if-ne v6, v7, :cond_1

    iget v6, v1, Lcom/android/launcher3/allapps/e$a;->Qs:I

    iget v7, v5, Lcom/android/launcher3/allapps/e$a;->Qs:I

    if-ne v6, v7, :cond_1

    goto :goto_3

    .line 484
    :cond_1
    iget v6, v5, Lcom/android/launcher3/allapps/e$a;->Qt:I

    if-nez v6, :cond_3

    .line 485
    iget-object v6, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pd:Landroid/util/SparseIntArray;

    iget v5, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-virtual {v6, v5, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v5

    add-int/2addr v4, v5

    goto :goto_2

    .line 489
    :cond_2
    iget-object v6, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pd:Landroid/util/SparseIntArray;

    iget v5, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-virtual {v6, v5, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v5

    add-int/2addr v4, v5

    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 492
    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pe:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1, v4}, Landroid/util/SparseIntArray;->put(II)V

    move v2, v4

    :cond_5
    sub-int/2addr v2, p2

    return v2
.end method
