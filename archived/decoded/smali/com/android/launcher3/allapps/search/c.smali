.class public Lcom/android/launcher3/allapps/search/c;
.super Landroid/support/v7/widget/RecyclerView$OnScrollListener;
.source "HeaderElevationController.java"


# instance fields
.field private final QT:Landroid/view/View;

.field private final QU:Landroid/view/View;

.field private final QV:F

.field private final QW:F

.field private QX:I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    .line 25
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/android/launcher3/allapps/search/c;->QX:I

    .line 26
    iput-object p1, p0, Lcom/android/launcher3/allapps/search/c;->QT:Landroid/view/View;

    .line 27
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/c;->QT:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 28
    sget v1, Lcom/android/launcher3/ba$g;->all_apps_header_max_elevation:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lcom/android/launcher3/allapps/search/c;->QV:F

    .line 29
    sget v1, Lcom/android/launcher3/ba$g;->all_apps_header_scroll_to_elevation:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/allapps/search/c;->QW:F

    .line 34
    new-instance p1, Lcom/android/launcher3/allapps/search/c$1;

    invoke-direct {p1, p0}, Lcom/android/launcher3/allapps/search/c$1;-><init>(Lcom/android/launcher3/allapps/search/c;)V

    .line 51
    iget-object v1, p0, Lcom/android/launcher3/allapps/search/c;->QT:Landroid/view/View;

    invoke-virtual {v1, p1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 52
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/c;->QT:Landroid/view/View;

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/search/c;->QU:Landroid/view/View;

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/allapps/search/c;)F
    .locals 0

    .line 16
    iget p0, p0, Lcom/android/launcher3/allapps/search/c;->QV:F

    return p0
.end method

.method private aS(I)V
    .locals 2

    int-to-float v0, p1

    .line 67
    iget v1, p0, Lcom/android/launcher3/allapps/search/c;->QW:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/android/launcher3/allapps/search/c;->QW:F

    div-float/2addr v0, v1

    .line 68
    iget v1, p0, Lcom/android/launcher3/allapps/search/c;->QV:F

    mul-float v1, v1, v0

    .line 69
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/c;->QT:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getElevation()F

    move-result v0

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/c;->QT:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setElevation(F)V

    .line 75
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/c;->QT:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 76
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/c;->QT:Landroid/view/View;

    neg-int v1, p1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 77
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/c;->QU:Landroid/view/View;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final onScrolled(Landroid/support/v7/widget/RecyclerView;II)V
    .locals 0

    .line 62
    check-cast p1, Lcom/android/launcher3/BaseRecyclerView;

    invoke-virtual {p1}, Lcom/android/launcher3/BaseRecyclerView;->getCurrentScrollY()I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/allapps/search/c;->QX:I

    .line 63
    iget p1, p0, Lcom/android/launcher3/allapps/search/c;->QX:I

    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/search/c;->aS(I)V

    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 56
    iput v0, p0, Lcom/android/launcher3/allapps/search/c;->QX:I

    .line 57
    iget v0, p0, Lcom/android/launcher3/allapps/search/c;->QX:I

    invoke-direct {p0, v0}, Lcom/android/launcher3/allapps/search/c;->aS(I)V

    return-void
.end method
