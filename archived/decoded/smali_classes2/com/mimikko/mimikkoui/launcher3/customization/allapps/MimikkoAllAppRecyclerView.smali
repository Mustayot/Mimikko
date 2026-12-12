.class public Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;
.super Lcom/aleaf/eleastictyview/ElasticityRecyclerView;
.source "MimikkoAllAppRecyclerView.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;
.implements Ldef/he$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;
    }
.end annotation


# instance fields
.field private Od:I

.field private Pd:Landroid/util/SparseIntArray;

.field private Pe:Landroid/util/SparseIntArray;

.field private final cle:[I

.field private clf:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private clg:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

.field private clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

.field private cli:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

.field private clj:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;

.field private clk:Landroid/support/v7/widget/RecyclerView$OnScrollListener;

.field private cll:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 76
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 80
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 84
    invoke-direct {p0, p1, p2, p3}, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x2

    .line 31
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->cle:[I

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clf:Ljava/util/List;

    .line 38
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Pd:Landroid/util/SparseIntArray;

    .line 39
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Pe:Landroid/util/SparseIntArray;

    .line 44
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clk:Landroid/support/v7/widget/RecyclerView$OnScrollListener;

    .line 67
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$2;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->cll:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;

    .line 85
    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->b(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clg:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clj:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Landroid/util/SparseIntArray;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Pe:Landroid/util/SparseIntArray;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 0

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;)V
    .locals 2

    .line 211
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p1

    iget p1, p1, Lcom/android/launcher3/k;->vW:I

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Pd:Landroid/util/SparseIntArray;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseIntArray;->put(II)V

    .line 213
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Pd:Landroid/util/SparseIntArray;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public a(ZF)V
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clj:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;

    if-eqz v0, :cond_0

    .line 124
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clj:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;

    invoke-interface {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;->b(ZF)V

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 130
    :cond_1
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->ba(F)V

    return-void
.end method

.method protected b(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 95
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clk:Landroid/support/v7/widget/RecyclerView$OnScrollListener;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->addOnScrollListener(Landroid/support/v7/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method public ba(F)V
    .locals 5

    .line 179
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->og()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 185
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->stopScroll()V

    .line 188
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    .line 189
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->oe()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 190
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/allapps/e$b;

    const/4 v2, 0x1

    .line 191
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 192
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/allapps/e$b;

    .line 193
    iget v4, v3, Lcom/android/launcher3/allapps/e$b;->Qx:F

    cmpl-float v4, v4, p1

    if-lez v4, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    move-object v1, v3

    goto :goto_0

    .line 200
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getCurrentScrollY()I

    move-result p1

    .line 201
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getAvailableScrollHeight()I

    move-result v0

    .line 202
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->cli:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    invoke-virtual {v2, p1, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->a(IILcom/android/launcher3/allapps/e$b;)Z

    return-void
.end method

.method protected getAvailableScrollHeight()I
    .locals 3

    .line 269
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getPaddingTop()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->of()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->z(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 270
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getCurrentScrollY()I
    .locals 4

    .line 218
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->of()Ljava/util/List;

    move-result-object v0

    .line 219
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_2

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Od:I

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 224
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 225
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v2

    check-cast v2, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {v2, v0}, Landroid/support/v7/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I

    move-result v2

    if-ne v2, v1, :cond_1

    return v1

    .line 229
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->lg(I)Lcom/android/launcher3/allapps/e$b;

    move-result-object v1

    iget-object v1, v1, Lcom/android/launcher3/allapps/e$b;->Qw:Lcom/android/launcher3/allapps/e$a;

    iget v1, v1, Lcom/android/launcher3/allapps/e$a;->position:I

    .line 230
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getPaddingTop()I

    move-result v2

    .line 231
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->z(II)I

    move-result v0

    add-int/2addr v2, v0

    return v2

    :cond_2
    :goto_0
    return v1
.end method

.method public getSlideBar()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clg:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    return-object v0
.end method

.method protected getVisibleSectionNames()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clf:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 145
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getVisibleSectionRegion()[I

    move-result-object v0

    const/4 v1, 0x0

    .line 146
    aget v1, v0, v1

    :goto_0
    const/4 v2, 0x1

    aget v2, v0, v2

    if-gt v1, v2, :cond_0

    .line 147
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->lf(I)Ljava/lang/String;

    move-result-object v2

    .line 148
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clf:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 150
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clf:Ljava/util/List;

    return-object v0
.end method

.method protected getVisibleSectionRegion()[I
    .locals 4

    .line 154
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/LinearLayoutManager;

    .line 155
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->cle:[I

    invoke-virtual {v0}, Landroid/support/v7/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 156
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->cle:[I

    invoke-virtual {v0}, Landroid/support/v7/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v0

    const/4 v2, 0x1

    aput v0, v1, v2

    .line 157
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->cle:[I

    return-object v0
.end method

.method public gr(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method protected gs(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public nR()V
    .locals 1

    const/4 v0, 0x0

    .line 284
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->scrollToPosition(I)V

    return-void
.end method

.method public nS()V
    .locals 0

    .line 289
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->nR()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 100
    invoke-super {p0}, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->onAttachedToWindow()V

    .line 101
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->cll:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 106
    invoke-super {p0}, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->onDetachedFromWindow()V

    .line 107
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;)V

    return-void
.end method

.method public setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V
    .locals 1

    .line 112
    invoke-super {p0, p1}, Lcom/aleaf/eleastictyview/ElasticityRecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 113
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$3;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$3;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroid/support/v7/widget/RecyclerView$AdapterDataObserver;)V

    return-void
.end method

.method public setApps(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;)V
    .locals 1

    .line 170
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    .line 171
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->cli:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    return-void
.end method

.method public setNumAppsPerRow(Lcom/android/launcher3/k;I)V
    .locals 0

    .line 274
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Od:I

    if-ne p1, p2, :cond_0

    return-void

    .line 277
    :cond_0
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Od:I

    return-void
.end method

.method public setOnScrollEventListener(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;)V
    .locals 0

    .line 323
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clj:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;

    return-void
.end method

.method public setSlideBar(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clg:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    .line 166
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->setOnTouchLetterChangeListenner(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar$a;)V

    return-void
.end method

.method public z(II)I
    .locals 8

    .line 235
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->clh:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->of()Ljava/util/List;

    move-result-object v0

    .line 236
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 237
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/allapps/e$a;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 238
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Pe:Landroid/util/SparseIntArray;

    const/4 v3, -0x1

    invoke-virtual {v2, p1, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    if-gez v2, :cond_5

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    if-ge v3, p1, :cond_4

    .line 242
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/allapps/e$a;

    .line 243
    iget v6, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-static {v6}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->aJ(I)Z

    move-result v6

    if-eqz v6, :cond_2

    if-eqz v1, :cond_1

    .line 245
    iget v6, v1, Lcom/android/launcher3/allapps/e$a;->Qq:I

    iget v7, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    if-ne v6, v7, :cond_1

    iget v6, v1, Lcom/android/launcher3/allapps/e$a;->Qs:I

    iget v7, v5, Lcom/android/launcher3/allapps/e$a;->Qs:I

    if-ne v6, v7, :cond_1

    goto :goto_3

    .line 251
    :cond_1
    iget v6, v5, Lcom/android/launcher3/allapps/e$a;->Qt:I

    if-nez v6, :cond_3

    .line 252
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Pd:Landroid/util/SparseIntArray;

    iget v5, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-virtual {v6, v5, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v5

    add-int/2addr v4, v5

    goto :goto_2

    .line 256
    :cond_2
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Pd:Landroid/util/SparseIntArray;

    iget v5, v5, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-virtual {v6, v5, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v5

    add-int/2addr v4, v5

    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 259
    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->Pe:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1, v4}, Landroid/util/SparseIntArray;->put(II)V

    move v2, v4

    :cond_5
    sub-int/2addr v2, p2

    return v2
.end method
