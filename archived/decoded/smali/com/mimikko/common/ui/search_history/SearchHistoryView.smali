.class public Lcom/mimikko/common/ui/search_history/SearchHistoryView;
.super Landroid/widget/FrameLayout;
.source "SearchHistoryView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SearchHistoryView"


# instance fields
.field bLB:Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;

.field bLC:Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;

.field mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, p1, v0}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 38
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 42
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 44
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget p3, Lcom/mimikko/common/c$l;->layout_common_list:I

    invoke-virtual {p2, p3, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 45
    sget p2, Lcom/mimikko/common/c$i;->recycler_view:I

    invoke-virtual {p0, p2}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v7/widget/RecyclerView;

    iput-object p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 46
    iget-object p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance p3, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {p3, p1}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 47
    iget-object p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p3, p3, p3}, Landroid/support/v7/widget/RecyclerView;->setPadding(IIII)V

    .line 48
    new-instance p2, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;

    invoke-direct {p2, p1}, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLB:Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;

    .line 49
    iget-object p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v0, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLB:Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;

    invoke-virtual {p2, v0}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 50
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/mimikko/common/c$l;->item_search_history_clear_all:I

    invoke-virtual {p1, p2, p0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 52
    sget p2, Lcom/mimikko/common/c$i;->text:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 53
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p3

    invoke-virtual {p3}, Ldef/bja;->getSkinThemeColor()I

    move-result p3

    invoke-static {p2, p3}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 54
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p3

    invoke-virtual {p3}, Ldef/bja;->getSkinThemeColor()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 55
    new-instance p2, Lcom/mimikko/common/ui/search_history/-$$Lambda$SearchHistoryView$WtUOrbD1oHWMYfcZUnEh37iV7CA;

    invoke-direct {p2, p0}, Lcom/mimikko/common/ui/search_history/-$$Lambda$SearchHistoryView$WtUOrbD1oHWMYfcZUnEh37iV7CA;-><init>(Lcom/mimikko/common/ui/search_history/SearchHistoryView;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 60
    iget-object p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLB:Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;

    invoke-virtual {p2, p1}, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->setFooterView(Landroid/view/View;)I

    .line 61
    iget-object p1, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLB:Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;

    new-instance p2, Lcom/mimikko/common/ui/search_history/-$$Lambda$SearchHistoryView$n0KiViH2CeEMDcD5dwD2vwkfdiE;

    invoke-direct {p2, p0}, Lcom/mimikko/common/ui/search_history/-$$Lambda$SearchHistoryView$n0KiViH2CeEMDcD5dwD2vwkfdiE;-><init>(Lcom/mimikko/common/ui/search_history/SearchHistoryView;)V

    invoke-virtual {p1, p2}, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 67
    iget-object p1, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLB:Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;

    new-instance p2, Lcom/mimikko/common/ui/search_history/-$$Lambda$SearchHistoryView$Vt-ihtZ5MEJLgw0lwi2UoVOEWfU;

    invoke-direct {p2, p0}, Lcom/mimikko/common/ui/search_history/-$$Lambda$SearchHistoryView$Vt-ihtZ5MEJLgw0lwi2UoVOEWfU;-><init>(Lcom/mimikko/common/ui/search_history/SearchHistoryView;)V

    invoke-virtual {p1, p2}, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    return-void
.end method

.method private synthetic a(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 68
    iget-object p1, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLB:Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 69
    iget-object p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLC:Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;

    if-eqz p2, :cond_0

    .line 70
    iget-object p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLC:Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;

    invoke-interface {p2, p1}, Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;->eC(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private synthetic aC(Landroid/view/View;)V
    .locals 0

    .line 56
    iget-object p1, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLC:Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;

    if-eqz p1, :cond_0

    .line 57
    iget-object p1, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLC:Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;

    invoke-interface {p1}, Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;->XO()V

    :cond_0
    return-void
.end method

.method private synthetic b(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 62
    iget-object p1, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLB:Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 63
    iget-object p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLC:Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;

    if-eqz p2, :cond_0

    .line 64
    iget-object p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLC:Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;

    invoke-interface {p2, p1}, Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;->eB(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$Vt-ihtZ5MEJLgw0lwi2UoVOEWfU(Lcom/mimikko/common/ui/search_history/SearchHistoryView;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->a(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$WtUOrbD1oHWMYfcZUnEh37iV7CA(Lcom/mimikko/common/ui/search_history/SearchHistoryView;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->aC(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$n0KiViH2CeEMDcD5dwD2vwkfdiE(Lcom/mimikko/common/ui/search_history/SearchHistoryView;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->b(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method


# virtual methods
.method public setHistory(Ljava/util/List;)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLB:Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;

    invoke-virtual {v0}, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->clearAll()V

    .line 82
    iget-object v0, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLB:Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->addAll(Ljava/util/Collection;)V

    return-void
.end method

.method public setOnItemClickListener(Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->bLC:Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;

    return-void
.end method
